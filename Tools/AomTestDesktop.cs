using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics;
using System.Runtime.InteropServices;
using System.Text;

public static class AomTestDesktop
{
    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)]
    private struct StartupInfo
    {
        public int Size;
        public string Reserved, Desktop, Title;
        public int X, Y, Width, Height, Columns, Rows, FillAttribute, Flags;
        public short ShowWindow, ReservedSize;
        public IntPtr ReservedBuffer, StandardInput, StandardOutput, StandardError;
    }

    [StructLayout(LayoutKind.Sequential)]
    private struct ProcessInformation
    {
        public IntPtr Process, Thread;
        public int ProcessId, ThreadId;
    }

    [StructLayout(LayoutKind.Sequential)]
    private struct Rect
    {
        public int Left, Top, Right, Bottom;
    }

    public sealed class WindowInfo
    {
        public long Handle;
        public int Pid;
        public string Desktop, Title;
    }

    private delegate bool EnumWindow(IntPtr window, IntPtr param);

    [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    public static extern IntPtr CreateDesktopW(string name, IntPtr device, IntPtr mode, int flags, uint access, IntPtr security);

    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool CloseDesktop(IntPtr desktop);

    [DllImport("user32.dll", SetLastError = true)]
    private static extern IntPtr OpenInputDesktop(int flags, bool inherit, uint access);

    [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    private static extern bool GetUserObjectInformationW(IntPtr obj, int index, StringBuilder buffer, int size, out int needed);

    [DllImport("user32.dll")]
    private static extern uint GetWindowThreadProcessId(IntPtr window, out uint pid);

    [DllImport("user32.dll", SetLastError = true)]
    private static extern bool EnumDesktopWindows(IntPtr desktop, EnumWindow callback, IntPtr param);

    [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    private static extern int GetWindowTextW(IntPtr window, StringBuilder text, int count);

    [DllImport("user32.dll")]
    private static extern bool GetClientRect(IntPtr window, out Rect rect);

    [DllImport("user32.dll", SetLastError = true)]
    private static extern bool PostMessageW(IntPtr window, uint message, IntPtr wParam, IntPtr lParam);

    [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    private static extern bool CreateProcessW(string app, StringBuilder command, IntPtr processAttributes,
        IntPtr threadAttributes, bool inherit, uint flags, IntPtr environment, string directory,
        ref StartupInfo startup, out ProcessInformation info);

    [DllImport("kernel32.dll")]
    private static extern bool CloseHandle(IntPtr handle);

    private static string DesktopName(IntPtr desktop)
    {
        var text = new StringBuilder(512);
        const int UoiName = 2;
        if (!GetUserObjectInformationW(desktop, UoiName, text, text.Capacity * sizeof(char), out _))
            throw new Win32Exception();
        return text.ToString();
    }

    public static string InputDesktop()
    {
        IntPtr desktop = OpenInputDesktop(0, false, 1);
        if (desktop == IntPtr.Zero)
            throw new Win32Exception();
        try
        {
            return DesktopName(desktop);
        }
        finally
        {
            CloseDesktop(desktop);
        }
    }

    public static bool HasInputWindow(int processId)
    {
        IntPtr desktop = OpenInputDesktop(0, false, 1);
        if (desktop == IntPtr.Zero)
            throw new Win32Exception();
        try
        {
            foreach (WindowInfo window in Windows(desktop))
            {
                if (window.Pid == processId)
                    return true;
            }
            return false;
        }
        finally
        {
            CloseDesktop(desktop);
        }
    }

    public static WindowInfo[] Windows(IntPtr desktop)
    {
        string desktopName = DesktopName(desktop);
        var windows = new List<WindowInfo>();
        bool visited = false;
        EnumWindow callback = (window, _) =>
        {
            visited = true;
            uint thread = GetWindowThreadProcessId(window, out uint pid);
            if (thread == 0 || pid == 0)
                return true; // A startup window may disappear during enumeration.

            var title = new StringBuilder(512);
            GetWindowTextW(window, title, title.Capacity);
            windows.Add(new WindowInfo
            {
                Handle = window.ToInt64(),
                Pid = (int)pid,
                Desktop = desktopName,
                Title = title.ToString()
            });
            return true;
        };

        // A fresh desktop can have no windows. The call then returns false without visiting
        // any windows and may leave an unrelated last-error value.
        if (!EnumDesktopWindows(desktop, callback, IntPtr.Zero) && visited && Marshal.GetLastWin32Error() != 0)
            throw new Win32Exception();

        return windows.ToArray();
    }

    public static Process Start(string exe, string arguments, string directory, string desktop)
    {
        const uint CreateNoWindow = 0x08000000;
        var startup = new StartupInfo
        {
            Size = Marshal.SizeOf<StartupInfo>(),
            Desktop = "WinSta0\\" + desktop
        };
        var command = new StringBuilder("\"" + exe + "\" " + arguments);
        if (!CreateProcessW(exe, command, IntPtr.Zero, IntPtr.Zero, false,
            CreateNoWindow, IntPtr.Zero, directory, ref startup, out ProcessInformation info))
            throw new Win32Exception();

        try
        {
            Process process = Process.GetProcessById(info.ProcessId);
            _ = process.Handle;
            return process;
        }
        finally
        {
            CloseHandle(info.Thread);
            CloseHandle(info.Process);
        }
    }

    public static bool RequestClose(IntPtr window)
    {
        const uint WmClose = 0x0010;
        return PostMessageW(window, WmClose, IntPtr.Zero, IntPtr.Zero);
    }

    public static long ClientArea(IntPtr window)
    {
        if (!GetClientRect(window, out Rect rect))
            return 0;
        return (long)(rect.Right - rect.Left) * (rect.Bottom - rect.Top);
    }

    public static void StartBoundMatch(IntPtr window, int processId) =>
        PostBoundKey(window, processId, 0x78, 0x43); // F9

    public static void ResumeBoundMatch(IntPtr window, int processId) =>
        PostBoundKey(window, processId, 0x77, 0x42); // F8

    public static void ConfirmQuickLoad(IntPtr window, int processId) =>
        PostBoundKey(window, processId, 0x0D, 0x1C); // Enter

    public static void CaptureScreenshot(IntPtr window, int processId) =>
        PostBoundKey(window, processId, 0x68, 0x48); // Numpad 8

    public static void HoverClientPoint(IntPtr window, int processId, int x, int y)
    {
        VerifyWindowOwner(window, processId);
        if (!GetClientRect(window, out Rect rect))
            throw new Win32Exception();
        if (x < 0 || y < 0 || x >= rect.Right || y >= rect.Bottom ||
            x > short.MaxValue || y > short.MaxValue)
            throw new ArgumentOutOfRangeException(nameof(x), $"Point ({x}, {y}) is outside the test window.");

        const uint WmMouseMove = 0x0200;
        if (!PostMessageW(window, WmMouseMove, IntPtr.Zero, new IntPtr((y << 16) | x)))
            throw new Win32Exception();
    }

    private static void VerifyWindowOwner(IntPtr window, int processId)
    {
        if (GetWindowThreadProcessId(window, out uint owner) == 0 || owner != processId)
            throw new InvalidOperationException("The selected window does not belong to the test process.");
    }

    private static void PostBoundKey(IntPtr window, int processId, int virtualKey, int scanCode)
    {
        VerifyWindowOwner(window, processId);
        const uint WmActivateApp = 0x001C;
        const uint WmActivate = 0x0006;
        const uint WmSetFocus = 0x0007;
        const uint WmKeyDown = 0x0100;
        const uint WmKeyUp = 0x0101;
        var active = new IntPtr(1);
        var key = new IntPtr(virtualKey);
        int down = (scanCode << 16) | 1;
        int up = down | unchecked((int)0xC0000000);

        // Queue messages for this window only. The Windows input desktop stays active.
        if (!PostMessageW(window, WmActivateApp, active, IntPtr.Zero) ||
            !PostMessageW(window, WmActivate, active, IntPtr.Zero) ||
            !PostMessageW(window, WmSetFocus, IntPtr.Zero, IntPtr.Zero) ||
            !PostMessageW(window, WmKeyDown, key, new IntPtr(down)) ||
            !PostMessageW(window, WmKeyUp, key, new IntPtr(up)))
            throw new Win32Exception();
    }
}

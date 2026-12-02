#requires -Version 7.3
param([string]$XsOverride, [string]$XamlOverride, [switch]$WorldPrompts)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$profile = 'C:/Users/Serpens66/Games/Age of Mythology Retold/76561198102311542'
$local = Join-Path $profile 'mods/local'
$status = Join-Path $profile 'mods/myth-mod-status.json'
if (Get-Process -Name AoMRT_s,AoMRT -ErrorAction SilentlyContinue) { throw 'Retold is open.' }
$tag = 'SerpUI Refresh Probe ' + [guid]::NewGuid().ToString('N').Substring(0,8)
$package = Join-Path $local $tag
$run = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) "AoMSerpUITest/$tag"
$runnerDirectory = New-Item -ItemType Directory -Path (Join-Path $run 'tools')
$original = [IO.File]::ReadAllBytes($status)
$hash = (Get-FileHash -LiteralPath $status).Hash
[IO.File]::WriteAllBytes((Join-Path $run 'original-mod-status.json'), $original)
Write-Output "Run directory: $run"
$previousTools = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'AoMSerpUITest/serpui-keyless-id-probe-3df39473/tools'
Copy-Item -LiteralPath (Join-Path $previousTools 'AomTestDesktop.cs'), (Join-Path $PSScriptRoot 'Set-AomModState.ps1') -Destination $runnerDirectory
$runner = Join-Path $runnerDirectory 'Invoke-AomInGameTest.ps1'
$priorRunner = [IO.File]::ReadAllText((Join-Path $previousTools 'Invoke-AomInGameTest.ps1'))
$screenshot = [regex]::Match($priorRunner, '(?s)function Save-TestScreenshot.*?(?=\r?\n\$simulationStamp)').Value
if (!$screenshot.Contains('PrintWindow')) { throw 'The screenshot method is missing.' }
$runnerText = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'Invoke-AomInGameTest.ps1'))
$runnerText = [regex]::Replace($runnerText, '(?s)function Save-TestScreenshot.*?(?=\r?\n\$simulationStamp)', [System.Text.RegularExpressions.MatchEvaluator]{param($m) $screenshot})
$runnerText = $runnerText.Replace('if ((($loaded | Sort-Object) -join "`n") -cne (($expected | Sort-Object) -join "`n")) {', 'if ((((($loaded -replace ''^\d+ '','''') | Sort-Object) -join "|")) -cne (((($expected -replace ''^\d+ '','''') | Sort-Object) -join "|"))) {')
$runnerText = $runnerText.Replace('    Wait-TestObservation $ObserveSeconds', ('    Wait-TestObservation 8','    Save-TestScreenshot "a-baseline"','    Wait-TestObservation 7','    Save-TestScreenshot "b-mutation"','    Wait-TestObservation 6','    Save-TestScreenshot "c-refresh-calls"','    Wait-TestObservation $ObserveSeconds' -join [Environment]::NewLine))
[IO.File]::WriteAllText($runner, $runnerText)
$fixture = @'

int serpUIRefreshTestPhase = 0;
rule serpUIRefreshTest
active
highFrequency
{
    int now = xsGetTimeMS();
    if (serpUIRefreshTestPhase == 0 && now >= 4000)
    {
        trGodPowerGrantAtSlot(1, "Bolt", 2, 0, 0, true, true);
        trGodPowerGrantAtSlot(1, "Restoration", 2, 1, 0, true, true);
        trSetUniqueCounterDisplay("SerpUIRefreshProbe", "TEST BASELINE");
        serpUIRefreshTestPhase = 1;
    }
    if (serpUIRefreshTestPhase == 1 && now >= 11000)
    {
        trModifyProtounitAction(cSerpUILiveBoltStrike, "HandAttack", 1, cXSActionEffectDamageDivine, 4321.0, cXSRelativityAssign);
        trCounterSetManualString("SerpUIRefreshProbe", "TEST MUTATION");
        serpUIRefreshTestPhase = 2;
    }
    if (serpUIRefreshTestPhase == 2 && now >= 17200)
    {
        trLockGodPower(0, true, 1);
        trUIFlashGodPowerAtSlot(0, true);
        trCounterSetManualString("SerpUIRefreshProbe", "TEST LOCK/FLASH");
        serpUIRefreshTestPhase = 3;
    }
    if (serpUIRefreshTestPhase == 3 && now >= 17700)
    {
        trLockGodPower(0, false, 1);
        trUIFlashGodPowerAtSlot(0, false);
        serpUIRefreshTestPhase = 4;
    }
    if (serpUIRefreshTestPhase == 4 && now >= 24200)
    {
        trGodPowerGrantAtSlot(1, "Pestilence", 2, 0, 0, true, true);
        trCounterSetManualString("SerpUIRefreshProbe", "TEST IDENTITY TRANSITION");
        serpUIRefreshTestPhase = 5;
    }
    if (serpUIRefreshTestPhase == 5 && now >= 24800)
    {
        trGodPowerGrantAtSlot(1, "Bolt", 2, 0, 0, true, true);
        serpUIRefreshTestPhase = 6;
        xsDisableSelf();
    }
}
'@
if ($WorldPrompts) {
    $fixture = $fixture.Replace(
        'trSetUniqueCounterDisplay("SerpUIRefreshProbe", "TEST BASELINE");', @'
trWorldSpacePromptArea("ForeignRefreshPrompt", vector(130,0,130), "Foreign message", vector(0,0,0), false);
        trWorldSpacePromptArea("SerpUIRefresh1", vector(130,0,130), "Slot 1 markup 10000\nsecond row", vector(-19421,0,0), false);
        trWorldSpacePromptArea("SerpUIRefresh2", vector(130,0,130), "Slot 2 text", vector(-19422,0,0), false);
        trWorldSpacePromptArea("SerpUIRefresh3", vector(130,0,130), "Slot 3 text", vector(-19423,0,0), false);
        trWorldSpacePromptArea("SerpUIRefresh4", vector(130,0,130), "Slot 4 text", vector(-19424,0,0), false);
'@).Replace(
        'trCounterSetManualString("SerpUIRefreshProbe", "TEST MUTATION");',
        'trWorldSpacePromptArea("SerpUIRefresh1", vector(130,0,130), "Slot 1 SAME ID 4321", vector(-19421,0,0), false);').Replace(
        'trCounterSetManualString("SerpUIRefreshProbe", "TEST LOCK/FLASH");', @'
trWorldSpacePromptHide("SerpUIRefresh1");
        trWorldSpacePromptArea("SerpUIRefresh1", vector(130,0,130), "Slot 1 HIDE/ADD 6789", vector(-19421,0,0), false);
'@)
}
try {
    $null = New-Item -ItemType Directory -Path $package
    Copy-Item -LiteralPath (Join-Path $root 'SerpUI/game') -Destination $package -Recurse
    [IO.File]::WriteAllText((Join-Path $package 'info.txt'), "$tag`n`nTransient single-player fixture.")
    $script = Join-Path $package 'game/data/trigger/xsbridge/serpui_live.xs'
    if ($XsOverride) { Copy-Item -LiteralPath $XsOverride -Destination $script -Force }
    Add-Content -LiteralPath $script -Value $fixture -Encoding ascii
    foreach ($name in 'HUD_MouseResources.xaml','HUD_AlternativeMouseResources.xaml') {
        $path = Join-Path $package "game/ui_myth/Content/InGame/$name"
        $layout = [IO.File]::ReadAllText($path)
        $anchor = [regex]::Match($layout, '<Button\s+x:Name="GodPower1"').Index
        if ($anchor -le 0) { throw "Cannot find GodPower1 in $name." }
        $popovers = foreach($phase in 1..4) {
            $popup = @'
<Border x:Name="SerpRefreshProbePHASE" IsHitTestVisible="False"
        Width="1" Height="1" VerticalAlignment="Top">
    <Border.Style>
        <Style TargetType="Border">
            <Style.Triggers>
                <EventTrigger RoutedEvent="Loaded">
                    <BeginStoryboard>
                        <Storyboard>
                            <BooleanAnimationUsingKeyFrames Storyboard.TargetProperty="IsHitTestVisible">
                                <DiscreteBooleanKeyFrame KeyTime="0:0:START" Value="True"/>
                                <DiscreteBooleanKeyFrame KeyTime="0:0:END" Value="False"/>
                            </BooleanAnimationUsingKeyFrames>
                        </Storyboard>
                    </BeginStoryboard>
                </EventTrigger>
            </Style.Triggers>
        </Style>
    </Border.Style>
</Border>
<Popup x:Name="SerpRefreshPopupPHASE" Placement="Bottom" PlacementTarget="{Binding ElementName=GodPower1}"
       IsOpen="{Binding ElementName=SerpRefreshProbePHASE, Path=IsHitTestVisible}" Focusable="False" IsHitTestVisible="False">
    <Border Background="#FE17232B" Padding="10">
        <StackPanel Width="390">
            <TextBlock Text="Phase PHASE - model, button, root" Foreground="Yellow"/>
            MODEL_PROBE
            BUTTON_PROBE
            ROOT_PROBE
        </StackPanel>
    </Border>
</Popup>
'@
            $text = @'
<TextBlock TextWrapping="Wrap" Foreground="COLOR">
    <TextBlock.Style>
        <Style TargetType="TextBlock">
            <Style.Triggers>
                <DataTrigger Binding="{Binding ElementName=SerpRefreshProbePHASE, Path=IsHitTestVisible}" Value="True">
                    <Setter Property="Text" Value="{Binding SOURCE, Path=PROP, FallbackValue=MISSING}" />
                </DataTrigger>
            </Style.Triggers>
        </Style>
    </TextBlock.Style>
</TextBlock>
'@
            $popup.Replace('MODEL_PROBE',$text.Replace('COLOR','White').Replace('SOURCE','ElementName=GodPower1').Replace('PROP','DataContext.ToolTip.Description').Replace('MISSING','MODEL-MISSING')).Replace(
                'BUTTON_PROBE',$text.Replace('COLOR','LightGreen').Replace('SOURCE','ElementName=GodPower1').Replace('PROP','ToolTip.Description').Replace('MISSING','BUTTON-MISSING')).Replace(
                'ROOT_PROBE',$text.Replace('COLOR','LightBlue').Replace('SOURCE','Source={x:Static local:AthensMainGameScreenViewModel.CurrentInstance}').Replace('PROP','ProgressionAndGodAbilities.GodAbility0Button.ToolTip.Description').Replace('MISSING','ROOT-MISSING')).Replace(
                'PHASE',[string]$phase).Replace('START',('07','13','19','26')[$phase-1]).Replace('END',('11','17','24','48')[$phase-1])
        }
        $probe = if ($XamlOverride) { [IO.File]::ReadAllText($XamlOverride) } elseif ($WorldPrompts) { @'
<Border Width="450" Height="220" Background="#FE17232B" VerticalAlignment="Top"
        IsHitTestVisible="False">
    <StackPanel>
        <TextBlock Text="World prompt data" Foreground="Yellow"/>
        <ItemsControl ItemsSource="{Binding WorldSpacePrompts.Prompts}">
            <ItemsControl.ItemTemplate>
                <DataTemplate>
                    <StackPanel Orientation="Horizontal">
                        <TextBlock Foreground="LightBlue" Text="{Binding Id, FallbackValue=ID-UNKNOWN}" Margin="5,0" />
                        <TextBlock Foreground="LightBlue" Text="{Binding ScreenSpaceOffsetX, FallbackValue=OFFSET-UNKNOWN}" Margin="5,0" />
                        <TextBlock Foreground="White" Text="{Binding Text, FallbackValue=TEXT-UNKNOWN}" />
                    </StackPanel>
                </DataTemplate>
            </ItemsControl.ItemTemplate>
        </ItemsControl>
        <ListBox x:Name="SerpPromptSelect" ItemsSource="{Binding WorldSpacePrompts.Prompts}"
                 SelectedValuePath="ScreenSpaceOffsetX" SelectedValue="-19421" Visibility="Collapsed"/>
        <TextBlock Foreground="Yellow" Text="Selected:" />
        <TextBlock Foreground="Yellow" Text="{Binding ElementName=SerpPromptSelect, Path=SelectedItem.Text, FallbackValue=SELECTION-UNKNOWN}" />
    </StackPanel>
</Border>
'@ } else { $popovers -join "`n" }
        [IO.File]::WriteAllText($path, $layout.Insert($anchor, "$probe`n"))
    }
    $registry = [Text.Encoding]::UTF8.GetString($original).TrimStart([char]0xfeff) | ConvertFrom-Json
    $priority = 1 + ($registry.Mods.Priority | Measure-Object -Maximum).Maximum
    $registry.Mods += [pscustomobject]@{ Title=$tag; Author=''; Description=''; Path="local\$tag\"; WorkshopID=0; LastUpdate='0'; InstallTime='0'; Priority=$priority; Enabled=$false }
    $registry | ConvertTo-Json -Depth 40 | Set-Content -LiteralPath $status -Encoding utf8
    $game = 'E:/ProgrammeE/Steam/steamapps/common/Age of Mythology Retold'
    & $runner -GameDirectory $game -StatusPath $status -RunDirectory (Join-Path $run 'match') -Enable @('local/XSBridge','local/Fast Mythic Age','local/Choose Any GodPower',"local/$tag") -MapScript watering_hole.xs -Seed 29259 -CaptureScreenshot -CaptureQuickSave -ObserveSeconds 8 -TimeoutSeconds 75
} finally {
    [IO.File]::WriteAllBytes($status, $original)
    if ((Get-FileHash -LiteralPath $status).Hash -ne $hash) { throw 'Original registry restoration failed.' }
    if (Test-Path -LiteralPath $package) {
        $item = Get-Item -LiteralPath $package
        if ($item.Parent.FullName -ne (Get-Item -LiteralPath $local).FullName -or $item.LinkType -or $item.Name -cne $tag) { throw 'Unexpected probe directory.' }
        Remove-Item -LiteralPath $item.FullName -Recurse -Force
    }
}

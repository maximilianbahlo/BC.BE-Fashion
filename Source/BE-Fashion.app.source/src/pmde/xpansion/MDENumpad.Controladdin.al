controladdin "MDE Numpad"
{
    RequestedHeight = 300;
    MinimumHeight = 300;
    MaximumHeight = 300;
    RequestedWidth = 700;
    MinimumWidth = 700;
    MaximumWidth = 700;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/pmde/xpansion/Script/main.js';
    StyleSheets = 'src/pmde/xpansion/StyleSheet/main.css';
    StartupScript = 'src/pmde/xpansion/Script/startup.js';
    // RecreateScript = 'recreateScript.js';
    // RefreshScript = 'refreshScript.js';

    event OnReady()

    event OnChange(Value: Decimal)

    procedure Initialize()
}
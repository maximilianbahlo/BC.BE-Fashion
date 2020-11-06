controladdin "BET FN ToggleSwitch"
{
    RequestedHeight = 35;
    MinimumHeight = 35;
    MaximumHeight = 35;
    RequestedWidth = 50;
    MinimumWidth = 50;
    MaximumWidth = 50;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/global.js',
            'src/controladdin/toggleswitch/script/main.js',
            'src/controladdin/toggleswitch/script/interface.js';
    StyleSheets = 'src/controladdin/global.css',
            'src/controladdin/toggleswitch/stylesheet/main.css';
    StartupScript = 'src/controladdin/toggleswitch/script/startup.js';

    event OnReady()

    event OnClick(Value: Text)

    /// <summary>
    /// Creates the ToggleSwitch.
    /// </summary>
    procedure Create()
}
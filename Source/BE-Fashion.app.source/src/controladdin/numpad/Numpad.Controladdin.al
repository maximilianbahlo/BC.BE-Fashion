controladdin "BET FN Numpad"
{
    RequestedHeight = 470;
    MinimumHeight = 470;
    MaximumHeight = 800;
    RequestedWidth = 300;
    MinimumWidth = 300;
    MaximumWidth = 1400;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/Keycode.js',
            'src/controladdin/global.js',
            'src/controladdin/numpad/script/main.js',
            'src/controladdin/numpad/script/interface.js';
    StyleSheets = 'src/controladdin/global.css',
            'src/controladdin/numpad/stylesheet/main.css';
    StartupScript = 'src/controladdin/numpad/script/startup.js';

    event OnReady()

    event OnValidate(Value: Decimal)

    /// <summary>
    /// Creates the numpad.
    /// </summary>
    procedure Create()

    /// <summary>
    /// Sets the value of the Numpad.
    /// </summary>
    /// <param name="Value">The value of the Numpad.</param>
    procedure Value(Value: Decimal)
}
/// <summary>
/// Creates a toggle field.
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN ToggleSwitch"
{
    RequestedHeight = 30;
    MinimumHeight = 30;
    MaximumHeight = 30;
    RequestedWidth = 200;
    MinimumWidth = 200;
    MaximumWidth = 1400;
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

    event OnValidate(Value: Boolean)

    /// <summary>
    /// Creates the ToggleSwitch.
    /// </summary>
    procedure Create()

    /// <summary>
    /// Disables the ToggleSwitch.
    /// </summary>
    procedure Disable()

    /// <summary>
    /// Enables the ToggleSwitch.
    /// </summary>
    procedure Enable()

    /// <summary>
    /// Sets the state of the ToggleSwitch.
    /// </summary>
    /// <param name="State">The state of the ToggleSwitch.</param>
    procedure State(State: Boolean)

    /// <summary>
    /// Sets the text of the ToggleSwitch.
    /// </summary>
    /// <param name="Text">The text of the ToggleSwitch.</param>
    procedure Text(Text: Text)
}

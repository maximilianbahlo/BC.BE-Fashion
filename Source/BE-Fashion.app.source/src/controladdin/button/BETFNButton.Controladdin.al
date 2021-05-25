/// <summary>
/// Creates a clickable button.
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN Button"
{
    RequestedHeight = 38;
    MinimumHeight = 38;
    MaximumHeight = 50;
    RequestedWidth = 50;
    MinimumWidth = 50;
    MaximumWidth = 1400;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/ControladdinColor.js',
        'src/controladdin/button/script/main.js',
        'src/controladdin/button/script/interface.js';
    StyleSheets = 'src/controladdin/global.css',
        'src/controladdin/button/stylesheet/main.css';
    StartupScript = 'src/controladdin/button/script/startup.js';

    event OnReady()

    event OnValidate()

    /// <summary>
    /// Sets the color of the button.
    /// </summary>
    /// <param name="Color">The color of the button.</param>
    procedure Color(Color: Enum "BET FN Controladdin Color")

    /// <summary>
    /// Creates the button.
    /// </summary>
    procedure Create()

    /// <summary>
    /// Disables the button.
    /// </summary>
    procedure Disable()

    /// <summary>
    /// Enables the button.
    /// </summary>
    procedure Enable()

    /// <summary>
    /// Sets the text of the button.
    /// </summary>
    /// <param name="Text">The text of the button.</param>
    procedure Text(Text: Text)

    /// <summary>
    /// Sets the width of the button.
    /// </summary>
    /// <param name="Width">The width of the button.</param>
    procedure Width(Width: Text)
}

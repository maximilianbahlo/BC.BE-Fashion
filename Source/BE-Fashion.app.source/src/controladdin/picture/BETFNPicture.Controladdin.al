/// <summary>
/// Creates an area for displaying Pictures.
/// 
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN Picture"
{
    RequestedHeight = 300;
    MinimumHeight = 300;
    MaximumHeight = 2000;
    RequestedWidth = 700;
    MinimumWidth = 300;
    MaximumWidth = 2000;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/picture/script/interface.js';
    StyleSheets = 'src/controladdin/global.css';
    StartupScript = 'src/controladdin/picture/script/startup.js';

    event OnReady()

    event OnValidate()

    /// <summary>
    /// Sets the caption of the Picture.
    /// </summary>
    /// <param name="Caption">The caption of the Picture.</param>
    procedure Caption(Caption: Text)

    /// <summary>
    /// Creates the Picture.
    /// </summary>
    procedure Create()

    /// <summary>
    /// Sets the height of the Picture.
    /// </summary>
    /// <param name="Height">The height of the Picture.</param>
    procedure Height(Height: Text)

    /// <summary>
    /// Sets the source of the Picture.
    /// </summary>
    /// <param name="Base64String">The Base64 encoded source of the Picture.</param>
    procedure Source(Base64String: Text)

    /// <summary>
    /// Sets the width of the Picture.
    /// </summary>
    /// <param name="Width">The width of the Picture.</param>
    procedure Width(Width: Text)
}

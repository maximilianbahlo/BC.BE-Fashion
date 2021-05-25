/// <summary>
/// Creates a field for drawing a signature via gestures.
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN SignatureField"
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
    Scripts = 'src/controladdin/signaturefield/script/signature_pad.umd.min.js',
        'src/controladdin/signaturefield/script/main.js',
        'src/controladdin/signaturefield/script/interface.js';
    StyleSheets = 'src/controladdin/global.css',
        'src/controladdin/signaturefield/stylesheet/main.css';
    StartupScript = 'src/controladdin/signaturefield/script/startup.js';

    event OnReady()

    event OnValidate(Value: Text)

    /// <summary>
    /// Creates the SignatureField.
    /// </summary>
    procedure Create()

    /// <summary>
    /// Validates the content of the SignatureField.
    /// </summary>
    procedure Validate()

    /// <summary>
    /// Sets the width of the SignatureField.
    /// </summary>
    /// <param name="Width">The width of the SignatureField in pixel.</param>
    procedure Width(Width: Integer)
}

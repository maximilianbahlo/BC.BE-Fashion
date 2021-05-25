/// <summary>
/// Creates a field for entering 1D scan data.
/// 
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN ScanField"
{
    RequestedHeight = 300;
    MinimumHeight = 300;
    MaximumHeight = 300;
    RequestedWidth = 700;
    MinimumWidth = 700;
    MaximumWidth = 1400;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/scanfield/script/main.js',
            'src/controladdin/scanfield/script/interface.js';
    StyleSheets = 'src/controladdin/global.css',
            'src/controladdin/scanfield/stylesheet/main.css';
    StartupScript = 'src/controladdin/scanfield/script/startup.js';

    event OnReady()

    event OnValidate(Value: Text)

    /// <summary>
    /// Creates the ScanField.
    /// </summary>
    procedure Create()

    /// <summary>
    /// Disables the ScanField.
    /// </summary>
    procedure Disable()

    /// <summary>
    /// Enables the ScanField.
    /// </summary>
    procedure Enable()

    /// <summary>
    /// Sets the placeholder value.
    /// </summary>
    /// <param name="Placeholder">The placeholder value.</param>
    procedure Placeholder(Placeholder: Text)

    /// <summary>
    /// Sets the text of the ScanField.
    /// </summary>
    /// <param name="Text">The text of the ScanField.</param>
    procedure Text(Text: Text)

    /// <summary>
    /// Sets the title of the ScanField.
    /// </summary>
    /// <param name="Title">The title of the ScanField.</param>
    procedure Title(Title: Text)

    /// <summary>
    /// Sets the width of the ScanField.
    /// </summary>
    /// <param name="Width">The width of the ScanField.</param>
    procedure Width(Width: Text)
}

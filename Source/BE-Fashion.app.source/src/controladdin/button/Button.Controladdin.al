controladdin "BET FN Button"
{
    RequestedHeight = 35;
    MinimumHeight = 35;
    MaximumHeight = 50;
    RequestedWidth = 50;
    MinimumWidth = 50;
    MaximumWidth = 200;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/button/script/main.js',
            'src/controladdin/button/script/interface.js';
    StyleSheets = 'src/controladdin/global.css',
            'src/controladdin/button/stylesheet/main.css';
    StartupScript = 'src/controladdin/button/script/startup.js';
    // RecreateScript = 'recreateScript.js';
    // RefreshScript = 'refreshScript.js';

    event OnReady()

    event OnClick()

    /// <summary>
    /// Creates the button.
    /// </summary>
    procedure Create()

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
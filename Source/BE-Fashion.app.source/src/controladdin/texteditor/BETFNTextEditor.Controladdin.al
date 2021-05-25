/// <summary>
/// Creates a WYSIWYG editor.
/// 
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN TextEditor"
{
    RequestedHeight = 400;
    MinimumHeight = 300;
    MaximumHeight = 600;
    RequestedWidth = 800;
    MinimumWidth = 700;
    MaximumWidth = 1200;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts =
        'src\controladdin\texteditor\script\jquery\jquery-3.5.1.min.js',
        'src\controladdin\texteditor\script\trumbowyg\trumbowyg.min.js',
        'src\controladdin\texteditor\script\trumbowyg\langs\de.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\allowtagsfrompaste\trumbowyg.allowtagsfrompaste.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\base64\trumbowyg.base64.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\cleanpaste\trumbowyg.cleanpaste.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\colors\trumbowyg.colors.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\fontfamily\trumbowyg.fontfamily.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\fontsize\trumbowyg.fontsize.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\indent\trumbowyg.indent.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\lineheight\trumbowyg.lineheight.min.js',
        'src\controladdin\texteditor\script\trumbowyg\plugins\pasteimage\trumbowyg.pasteimage.min.js',
        'src\controladdin\texteditor\script\main.js',
        'src\controladdin\texteditor\script\interface.js';

    StartupScript = 'src\controladdin\texteditor\script\startup.js';

    StyleSheets =
                'src\controladdin\texteditor\stylesheet\trumbowyg\trumbowyg.min.css',
                'src\controladdin\texteditor\script\trumbowyg\plugins\colors\ui\trumbowyg.colors.min.css',
                'src\controladdin\texteditor\stylesheet\main.css';

    Images = 'src\controladdin\texteditor\script\trumbowyg\ui\icons.svg';

    event OnReady()

    event OnValidate(Text: Text)

    /// <summary>
    /// Creates the TextEditor.
    /// </summary>
    procedure Create(Configuration: JsonObject)

    /// <summary>
    /// Disables the TextEditor.
    /// </summary>
    procedure Disable()

    /// <summary>
    /// Enables the TextEditor.
    /// </summary>
    procedure Enable()

    /// <summary>
    /// Sets the text of the TextEditor.
    /// </summary>
    /// <param name="Text">The text of the TextEditor.</param>
    procedure Text(Text: Text)
}

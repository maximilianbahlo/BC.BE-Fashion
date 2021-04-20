/// <summary>
/// Defines a control add-in to create a drag and drop area for uploading files.
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN Drag Drop"
{
    RequestedHeight = 500;
    MinimumHeight = 500;
    MaximumHeight = 500;
    RequestedWidth = 700;
    MinimumWidth = 700;
    MaximumWidth = 700;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/global.js',
            'src/controladdin/dragdrop/script/main.js',
            'src/controladdin/dragdrop/script/interface.js';
    StyleSheets = 'src/controladdin/dragdrop/stylesheet/main.css';
    StartupScript = 'src/controladdin/dragdrop/script/startup.js';

    event OnReady()

    event OnFileDropBegin(Filename: Text)

    event OnFileDrop(Data: Text)

    event OnFileDropEnd()

    /// <summary>
    /// Creates the DragDrop area.
    /// </summary>
    procedure Create()

    procedure ReadyForData(Data: Text)
}
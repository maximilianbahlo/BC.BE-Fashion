/// <summary>
/// Defines a control add-in to create a drag and drop area for uploading files.
/// Modules: [controladdin]
/// </summary>
controladdin "BET FN Drag Drop"
{
    RequestedHeight = 200;
    MinimumHeight = 200;
    MaximumHeight = 500;
    RequestedWidth = 200;
    MinimumWidth = 200;
    MaximumWidth = 500;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts = 'src/controladdin/global.js',
            'src/controladdin/dragdrop/script/FileUpload.js',
            'src/controladdin/dragdrop/script/FileUploadQueue.js',
            'src/controladdin/dragdrop/script/main.js',
            'src/controladdin/dragdrop/script/interface.js';
    StyleSheets = 'src/controladdin/global.css',
                'src/controladdin/dragdrop/stylesheet/main.css';
    StartupScript = 'src/controladdin/dragdrop/script/startup.js';

    event OnReady()

    event OnInitializeTransfer(FileName: Text)

    event OnTransfer(Data: Text)

    event OnFinalizeTransfer()

    /// <summary>
    /// Creates the DragDrop area.
    /// </summary>
    procedure Create()

    /// <summary>
    /// Transfers the data to Business Central.
    /// </summary>
    /// <param name="Data">The data of the file to be transferred.</param>
    procedure Transfer(Data: Text)
}

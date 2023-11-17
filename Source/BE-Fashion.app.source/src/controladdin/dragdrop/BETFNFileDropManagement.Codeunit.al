/// <summary>
/// This codeunit offers an example implementation of the file DragDrop controladdin.
/// You need to finish storing the transferred file in procedure FinalizeTransfer().
/// </summary>
codeunit 5079255 "BET FN FileDropManagement"
{
    var
        FileDropInProgress: Boolean;
        CurrentFileName: Text;
        DataString: TextBuilder;

    /// <summary>
    /// Initializes the file drop progress.
    /// </summary>
    /// <param name="FileName">The name of the file.</param>
    procedure InitializeTransfer(FileName: Text)
    begin
        FileDropInProgress := true;
        CurrentFileName := FileName;
    end;

    /// <summary>
    /// Transfers the file to Business Central.
    /// </summary>
    /// <param name="Data">The data of the file.</param>
    procedure Transfer(Data: Text)
    begin
        if StrPos(Data, 'data:') <> 0 then
            Data := CopyStr(Data, StrPos(Data, ',') + 1);

        DataString.Append(Data);
    end;

    /// <summary>
    /// Converts and saves the data to file.
    /// </summary>
    procedure FinalizeTransfer()
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
        ToFile: Text;
    begin
        TempBlob.CreateOutStream(OutStream);
        Base64Convert.FromBase64(DataString.ToText(), OutStream);

        // Example storage (local download)
        // Needs to be adjusted to your table
        TempBlob.CreateInStream(InStream);
        ToFile := GetCurrentFileName();
        DownloadFromStream(InStream, 'Download', '', '', ToFile);
        FileDropInProgress := false;
    end;

    /// <summary>
    /// Gets the name of the current file to be transferred.
    /// </summary>
    /// <returns>The name of the file to be transferred.</returns>
    procedure GetCurrentFileName(): Text
    begin
        exit(CurrentFileName);
    end;
}

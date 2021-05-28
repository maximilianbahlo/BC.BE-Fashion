#if ONPREM
/// <summary>
/// Handles the EDI file transfer between Business Central and the control add-in.
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079259 "BET FN EDI DragDrop Management"
{
    Access = Internal;

    trigger OnRun()
    begin

    end;

    var
        DataString: TextBuilder;
        CurrentFileName: Text;
        FileDropInProgress: Boolean;

    /// <summary>
    /// Initializes the file drop progress.
    /// </summary>
    /// <param name="FileName">The name of the file.</param>
    procedure InitializeTransfer(FileName: Text)
    begin
        DataString.Clear();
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
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        FileManagement: Codeunit "File Management";
        OutStream: OutStream;
        ImportPath: Text;
    begin
        TempBlob.CreateOutStream(OutStream);
        Base64Convert.FromBase64(DataString.ToText(), OutStream);

        BETFNEDISetup.Get();
        BETFNFashionSetup.Get();

        if BETFNFashionSetup."Test Database" then begin
            BETFNEDISetup.TestField("EDI Test Import Path");
            ImportPath := BETFNEDISetup."EDI Test Import Path";
        end else begin
            BETFNEDISetup.TestField("EDI Import Path");
            ImportPath := BETFNEDISetup."EDI Import Path";
        end;

        ImportPath := FileManagement.CombinePath(ImportPath, GetCurrentFileName());

        FileManagement.BLOBExportToServerFile(TempBlob, ImportPath);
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
#endif
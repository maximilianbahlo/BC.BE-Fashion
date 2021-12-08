#if ONPREM
/// <summary>
/// Handles the EDI file transfer.
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079259 "BET FN EDI DragDrop Management" implements "BET ADD DragDrop"
{
    Access = Internal;

    [Scope('OnPrem')]
    procedure FinalizeTransfer(RecRef: RecordRef; Data: Text; FileName: Text);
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
        Base64Convert.FromBase64(Data, OutStream);

        BETFNEDISetup.Get();
        BETFNFashionSetup.Get();

        if BETFNFashionSetup."Test Database" then begin
            BETFNEDISetup.TestField("EDI Test Import Path");
            ImportPath := BETFNEDISetup."EDI Test Import Path";
        end else begin
            BETFNEDISetup.TestField("EDI Import Path");
            ImportPath := BETFNEDISetup."EDI Import Path";
        end;

        ImportPath := FileManagement.CombinePath(ImportPath, FileName);

        FileManagement.BLOBExportToServerFile(TempBlob, ImportPath);
    end;
}
#endif
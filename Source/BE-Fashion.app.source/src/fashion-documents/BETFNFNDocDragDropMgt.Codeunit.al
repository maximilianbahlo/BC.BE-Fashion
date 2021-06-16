/// <summary>
/// Handles the Fashion document file transfer.
/// 
/// </summary>
codeunit 5079267 "BET FN FNDoc DragDrop Mgt" implements "BET ADD DragDrop"
{
    trigger OnRun()
    begin

    end;

    procedure FinalizeTransfer(RecRef: RecordRef; Data: Text; FileName: Text);
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
        FashionDocumentsArray: array[4, 3] of Text;
        OptionValueCaption: array[4] of Text;
    begin
        BETFNFashionDocumentMgt.FillFashionDocumentsArray(RecRef, FashionDocumentsArray, OptionValueCaption);
        BETFNFashionDocumentMgt.CreateNewFashionDocFromRecRef(RecRef, BETFNFashionDocument);

        BETFNFashionDocument."File Name" := FileName;
        BETFNFashionDocument."Original File Name" := BETFNFashionDocument."File Name";
        if BETFNFashionDocument.Description = '' then
            BETFNFashionDocument.Description := BETFNFashionDocument."File Name";
        BETFNFashionDocument."Storage Pointer" := '';
        Clear(BETFNFashionDocument.Media);
        TempBlob.CreateOutStream(OutStream);
        Base64Convert.FromBase64(Data, OutStream);
        TempBlob.CreateInStream(InStream);
        BETFNFashionDocument.Media.ImportStream(InStream, BETFNFashionDocument.Description);
        BETFNFashionDocument.Modify(true);
    end;
}
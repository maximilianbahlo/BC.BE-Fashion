/// <summary>
/// Handles the Fashion document file transfer.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079267 "BET FN FNDoc DragDrop Mgt" implements "BET ADD DragDrop"
{
    trigger OnRun()
    begin

    end;

    procedure FinalizeTransfer(RecRef: RecordRef; Data: Text; FileName: Text);
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        BETFNFashionDocument: Record "BET FN Fashion Document";
        Base64Convert: Codeunit "Base64 Convert";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        TempBlob: Codeunit "Temp Blob";
        BETFNFashionDocTypAssgdPage: Page "BET FN Fashion Doc Typ Assgd";
        InStream: InStream;
        OutStream: OutStream;
        ChooseAttachmentCnfrm: Label 'Please choose an attachment type in the next window.';
    begin
        if RecRef.Number = 0 then
            exit;
        BETFNFashionDocTypAssgdPage.GetRecord(BETFNFashionDocTypAssgd);
        BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecRef);
        if Confirm(ChooseAttachmentCnfrm) then begin
            Commit();
            BETFNFashionDocTypAssgd.FilterGroup(2);
            BETFNFashionDocTypAssgd.SetRange("Source Table", BETFNFashionDocument."Source Table");
            BETFNFashionDocTypAssgd.FilterGroup(0);
            if page.RunModal(0, BETFNFashionDocTypAssgd) = Action::LookupOK then begin
                BETFNFashionDocument.Validate("Attachment Type", BETFNFashionDocTypAssgd."Attachment Type");
                BETFNFashionDocument.Modify();
            end;
        end;

        TempBlob.CreateOutStream(OutStream);
        Base64Convert.FromBase64(Data, OutStream);
        BETFNFashionDocumentMgt.UploadBase64(BETFNFashionDocument, Data, FileName);
        BETFNFashionDocument.Modify();

    end;

}
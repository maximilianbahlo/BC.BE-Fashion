/// <summary>
/// Handles the Fashion document file transfer.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079267 "BET FN FNDoc DragDrop Mgt" implements "BET ADD DragDrop"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Doc Typ Assgd" = r,
                      tabledata "BET FN Fashion Document" = r;

    procedure FinalizeTransfer(RecordRef: RecordRef; Data: Text; FileName: Text);
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNFashionDocTypAssgdPage: Page "BET FN Fashion Doc Typ Assgd";
        IsHandled: Boolean;
        ChooseAttachmentCnfrmLbl: Label 'Please choose an attachment type in the next window.';
        DocTypeAssgPageCaptionLbl: Label 'Please choose an attachment type for %1.', Comment = '%1 = File Name';
    begin
        OnBeforeFinalizeTransfer(BETFNFashionDocTypAssgd, IsHandled);
        if not IsHandled then begin
            if RecordRef.Number() = 0 then
                exit;

            if not ConfirmManagement.GetResponse(ChooseAttachmentCnfrmLbl, false) then
                exit;

            BETFNFashionDocTypAssgd.FilterGroup(2);
            BETFNFashionDocTypAssgd.SetRange("Source Table", RecordRef.Number());
            BETFNFashionDocTypAssgd.FilterGroup(0);
            BETFNFashionDocTypAssgdPage.Caption := StrSubstNo(DocTypeAssgPageCaptionLbl, FileName);
            BETFNFashionDocTypAssgdPage.Editable := false;
            BETFNFashionDocTypAssgdPage.SetTableView(BETFNFashionDocTypAssgd);
            BETFNFashionDocTypAssgdPage.LookupMode(true);
            if not (BETFNFashionDocTypAssgdPage.RunModal() = Action::LookupOK) then
                exit;

            BETFNFashionDocTypAssgdPage.GetRecord(BETFNFashionDocTypAssgd);
        end;

        BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(RecordRef);
        BETFNFashionDocument.Validate("Attachment Type", BETFNFashionDocTypAssgd."Attachment Type");

        BETFNFashionDocumentMgt.UploadBase64Ex(BETFNFashionDocument, Data, FileName);
        BETFNFashionDocumentMgt.CreateThumbnailEx(BETFNFashionDocument);

        OnAfterFinalizeTransfer(BETFNFashionDocument);
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeFinalizeTransfer(var FashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterFinalizeTransfer(var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
    end;
}
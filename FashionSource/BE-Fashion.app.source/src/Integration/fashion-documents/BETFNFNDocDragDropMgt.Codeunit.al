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

    procedure FinalizeTransfer(RecordRef: RecordRef; Data: Text; FileName: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        FileOutStream: OutStream;
    begin
        if StrPos(Data, 'data:') <> 0 then
            Data := CopyStr(Data, StrPos(Data, ',') + 1);

        TempBlob.CreateOutStream(FileOutStream);
        Base64Convert.FromBase64(Data, FileOutStream);
        TempBlob.CreateInStream(FileInStream);

        FinalizeTransferFromStream(RecordRef, FileInStream, FileName);
    end;

    local procedure FinalizeTransferFromStream(RecordRef: RecordRef; FileInStream: InStream; FileName: Text)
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
#pragma warning disable AL0432
        OnBeforeFinalizeTransfer(BETFNFashionDocTypAssgd, IsHandled);
#pragma warning restore AL0432
        OnBeforeFinalizeDocumentTransfer(BETFNFashionDocTypAssgd, IsHandled);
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

        BETFNFashionDocumentMgt.UploadFromStream(BETFNFashionDocument, FileInStream, FileName);
        BETFNFashionDocumentMgt.CreateThumbnailEx(BETFNFashionDocument);

#pragma warning disable AL0432
        OnAfterFinalizeTransfer(BETFNFashionDocument);
#pragma warning restore AL0432
        OnAfterFinalizeDocumentTransfer(BETFNFashionDocument);
    end;

    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeFinalizeTransfer(var FashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnAfterFinalizeTransfer(var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinalizeDocumentTransfer(var FashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFinalizeDocumentTransfer(var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
    end;

}
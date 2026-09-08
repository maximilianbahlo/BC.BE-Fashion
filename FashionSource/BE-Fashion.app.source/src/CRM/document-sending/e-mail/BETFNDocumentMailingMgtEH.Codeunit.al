codeunit 5232731 "BET FN Document Mailing Mgt EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document-Mailing", OnBeforeSendEmail, '', false, false)]
    local procedure DocumentMailing_OnBeforeSendEmail(var TempEmailItem: Record "Email Item" temporary; var IsFromPostedDoc: Boolean; var PostedDocNo: Code[20]; var HideDialog: Boolean; var ReportUsage: Integer)
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        BETFNEmailDocumentMgt.ChangeMailSendTo(TempEmailItem, IsFromPostedDoc, PostedDocNo, HideDialog, ReportUsage);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document-Mailing", OnAfterEmailSentSuccesfully, '', false, false)]
    local procedure DocumentMailing_OnAfterEmailSentSuccesfully(var TempEmailItem: Record "Email Item" temporary; PostedDocNo: Code[20]; ReportUsage: Integer)
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        BETFNEmailDocumentMgt.UpdateEmailDocumentEntryAfterSentMailSuccessfully(TempEmailItem, PostedDocNo, ReportUsage);
    end;
}
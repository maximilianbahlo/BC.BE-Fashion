codeunit 5232731 "BET FN Document Mailing Mgt EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document-Mailing", OnBeforeSendEmail, '', false, false)]
    local procedure OnBeforeSendEmail(var TempEmailItem: Record "Email Item" temporary; var IsFromPostedDoc: Boolean; var PostedDocNo: Code[20]; var HideDialog: Boolean; var ReportUsage: Integer; var EmailSentSuccesfully: Boolean; var IsHandled: Boolean; EmailDocName: Text[250]; SenderUserID: Code[50]; EmailScenario: Enum "Email Scenario")
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        BETFNEmailDocumentMgt.ChangeMailSendTo(TempEmailItem, IsFromPostedDoc, PostedDocNo, HideDialog, ReportUsage);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document-Mailing", OnAfterEmailSentSuccesfully, '', false, false)]
    local procedure OnAfterEmailSentSuccesfully(var TempEmailItem: Record "Email Item" temporary; PostedDocNo: Code[20]; ReportUsage: Integer)
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        BETFNEmailDocumentMgt.UpdateEmailDocumentEntryAfterSentMailSuccessfully(TempEmailItem, PostedDocNo, ReportUsage);
    end;
}
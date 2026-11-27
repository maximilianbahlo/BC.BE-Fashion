namespace BeTerna.Fashion.Commission.Settlement;

using Microsoft.Foundation.Reporting;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Customer;
using System.Email;
using System.Privacy;
using System.Reflection;
using System.Utilities;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;

codeunit 5595072 CommissionEmailMgt
{
    Access = Public;
    Permissions = tabledata CommissionCalculationHeader = r,
        tabledata "BET FN Agent" = r,
        tabledata Customer = r,
        tabledata Vendor = r;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        CommissionEmailNoticeIdTok: Label 'BE-TERNA-COMMISSION-EMAIL', Locked = true;
        PrivacyConsentRequiredErr: Label 'You must approve the commission email privacy notice before preparing an email.';
        AccountingTypeErr: Label 'The accounting type of agent %1 must be Sales Credit Memo or Purchase Invoice to email a commission calculation.', Comment = '%1 = Agent code';
        MissingAttachmentErr: Label 'No PDF attachment was generated for commission calculation %1. Check the Commission Settlement report selections.', Comment = '%1 = Commission calculation number';
        MissingBodyErr: Label 'No email body was generated for commission calculation %1. Configure an email body layout for Commission Settlement.', Comment = '%1 = Commission calculation number';

    /// <summary>
    /// Prepares the selected module calculation and opens the standard email editor after privacy approval.
    /// </summary>
    /// <param name="CommissionHeader">The saved commission calculation to email.</param>
    procedure SendCommissionCalculationByEmail(CommissionHeader: Record CommissionCalculationHeader)
    var
        TempReportSelections: Record "Report Selections" temporary;
        EmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        AttachmentBlob: Codeunit "Temp Blob";
        BodyBlob: Codeunit "Temp Blob";
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        TypeHelper: Codeunit "Type Helper";
        Recipient: Text;
        EmailSubject: Text[250];
        FileName: Text[250];
        BodyText: Text;
        AttachmentStream: InStream;
        BodyStream: InStream;
    begin
        ConfirmPrivacyNotice();
        CommissionHeader.TestField("No.");
        CommissionHeader.Reset();
        if not CommissionHeader.Get(CommissionHeader."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), CommissionHeader."No.");
        CommissionHeader.SetRecFilter();

        EmailDocumentMgt.PrepareEmailContent(
            CommissionHeader, Recipient, EmailSubject, FileName,
            TempReportSelections, AttachmentBlob, BodyBlob, BodyText);
        if not AttachmentBlob.HasValue() then
            Error(MissingAttachmentErr, CommissionHeader."No.");
        if not BodyBlob.HasValue() then
            Error(MissingBodyErr, CommissionHeader."No.");

        BodyBlob.CreateInStream(BodyStream, TextEncoding::UTF8);
        BodyText := TypeHelper.ReadAsTextWithSeparator(BodyStream, TypeHelper.CRLFSeparator());
        AttachmentBlob.CreateInStream(AttachmentStream);
        EmailMessage.Create(Recipient, EmailSubject, BodyText, true);
        EmailMessage.AddAttachment(FileName, 'application/pdf', false, '', AttachmentStream);
        Email.OpenInEditorModally(EmailMessage, Enum::"Email Scenario"::Default);
    end;

    local procedure ConfirmPrivacyNotice()
    var
        PrivacyNotice: Codeunit "Privacy Notice";
    begin
        if not PrivacyNotice.ConfirmPrivacyNoticeApproval(CommissionEmailNoticeIdTok) then
            Error(PrivacyConsentRequiredErr);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Email Document Mgt", OnAfterGetMailData, '', false, false)]
    local procedure "BET FN Email Document Mgt_OnAfterGetMailData"(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var DocumentName: Text; var EmailSubject: Text[250]; var EmailScenario: Enum "Email Scenario"; var EmailAddress: Text[250]; var SendToName: Text; var SendToAddress: Text; var ReportSelectionUsage: Enum "Report Selection Usage"; var SourceRecord: RecordRef; var DocumentNo: Code[20]; var CustomerNo: Code[20]; var FileName: Text[250]; var VendorNo: Code[20]; var IsVendor: Boolean; var EmailAddressForBody: Text[250]; var SourceRecordVariant: Variant)
    var
        CommissionHeader: Record CommissionCalculationHeader;
        DocumentMailing: Codeunit "Document-Mailing";
        MailManagement: Codeunit "Mail Management";
        PrivacyNotice: Codeunit "Privacy Notice";
    begin
        if BETFNEmailDocumentEntry."Source Type" <> Database::CommissionCalculationHeader then
            exit;

        if not BETFNEmailDocumentEntry.IsTemporary() then
            if PrivacyNotice.GetPrivacyNoticeApprovalState(CommissionEmailNoticeIdTok, false) <> Enum::"Privacy Notice Approval State"::Agreed then
                Error(PrivacyConsentRequiredErr);

        if not CommissionHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionHeader.TableCaption(), BETFNEmailDocumentEntry."Source SystemId");
        CommissionHeader.SetRecFilter();
        SourceRecord.GetTable(CommissionHeader);
        SourceRecord.SetRecFilter();
        SourceRecordVariant := CommissionHeader;
        EmailAddressForBody := GetRecipient(CommissionHeader, CustomerNo, VendorNo, IsVendor, SendToName);
        SendToAddress := EmailAddressForBody;
        ReportSelectionUsage := Enum::"Report Selection Usage"::"BETFN Commission Settlement";
        DocumentName := CommissionHeader.TableCaption();
        DocumentNo := CommissionHeader."No.";
        EmailSubject := DocumentMailing.GetEmailSubject(DocumentNo, CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
        EmailScenario := EmailScenario::Default;
        EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
        DocumentMailing.GetAttachmentFileName(FileName, DocumentNo, CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
    end;

    local procedure GetRecipient(CommissionHeader: Record CommissionCalculationHeader; var CustomerNo: Code[20]; var VendorNo: Code[20]; var IsVendor: Boolean; var SendToName: Text): Text[250]
    var
        Agent: Record "BET FN Agent";
        Customer: Record Customer;
        Vendor: Record Vendor;
    begin
        CommissionHeader.TestField("Agent No.");
        Agent.SetLoadFields("Accounting Type", "Assigned No.", Code);
        if not Agent.Get(CommissionHeader."Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Agent.TableCaption(), CommissionHeader."Agent No.");
        Agent.TestField("Assigned No.");
        case Agent."Accounting Type" of
            Agent."Accounting Type"::"Sales Credit Memo":
                begin
                    Customer.SetLoadFields("E-Mail", Name, "No.");
                    if not Customer.Get(Agent."Assigned No.") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(Customer.TableCaption(), Agent."Assigned No.");
                    Customer.TestField("E-Mail");
                    CustomerNo := Customer."No.";
                    SendToName := Customer.Name;
                    exit(Customer."E-Mail");
                end;
            Agent."Accounting Type"::"Purchase Invoice":
                begin
                    Vendor.SetLoadFields("E-Mail", Name, "No.");
                    if not Vendor.Get(Agent."Assigned No.") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(Vendor.TableCaption(), Agent."Assigned No.");
                    Vendor.TestField("E-Mail");
                    VendorNo := Vendor."No.";
                    IsVendor := true;
                    SendToName := Vendor.Name;
                    exit(Vendor."E-Mail");
                end;
            else
                Error(AccountingTypeErr, Agent.Code);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Privacy Notice", OnRegisterPrivacyNotices, '', false, false)]
    local procedure "Privacy Notice_OnRegisterPrivacyNotices"(var TempPrivacyNotice: Record "Privacy Notice" temporary)
    begin
        if TempPrivacyNotice.Get(CommissionEmailNoticeIdTok) then
            exit;
        TempPrivacyNotice.Init();
        TempPrivacyNotice.ID := CommissionEmailNoticeIdTok;
        TempPrivacyNotice."Integration Service Name" := 'BE-terna Commission Email';
        TempPrivacyNotice.Link := 'https://www.be-terna.com/legal';
        TempPrivacyNotice.Insert(false);
    end;
}
/// <summary>
/// Provides functionality for Email document management.
/// 
/// Modules: [email] [document-sending]
/// </summary>
codeunit 5079207 "BET FN Email Document Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Email Document Entry" = rmi,
        tabledata "BET FN Agent" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Package Header Archive" = r,
#pragma warning disable AL0432
tabledata "BET FN Commission Calcu Hdr" = r,
#pragma warning restore AL0432
        tabledata "Customer" = r,
        tabledata "Posted Whse. Shipment Header" = r,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Invoice Header" = r,
        tabledata "Vendor" = r;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEmailDocumentSI: Codeunit "BET FN EMail Document SI";
        GotFashionSetup: Boolean;
        CancelledByUserErr: Label 'Cancelled by user.';
        FileTypeHtmlTxt: Label 'html', Locked = true;
        NoPdfReportConfigurationFoundErr: Label 'No PDF report configuration found for email attachment. Please check the report selection setup for usage %1 and recipient %2.', Comment = '%1 = report selection usage, %2 = recipient no.';
        TypeIsNotDefinedErr: Label 'Type %1 is not defined.', Comment = '%1: type';

    trigger OnRun()
    var
    begin
        SendEmailDocumentEntryNAS();
    end;

    /// <summary>
    /// CreateAndSendEmailDocumentEntryFromDocument.
    /// </summary>
    /// <param name="SourceType">Integer.</param>
    /// <param name="SourceSystemId">Guid.</param>
    procedure CreateAndSendEmailDocumentEntryFromDocument(SourceType: Integer; SourceSystemId: Guid)
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        SourceNo: Code[20];
        EntryNo: Integer;
        EmailEntryExistsQst: Label 'For %1 %2 already exists an email entry.\Do you want to continue?', Comment = '%1 %2';
        EmailWasSentMsg: Label 'Email was sent.';
        SendEmailQst: Label 'Do you want to send an email for document %1 %2?\Continue?', Comment = '%1 %2';
        TableCaption: Text;
    begin
        Clear(IsHandled);
        OnBeforeCreateAndSendEmailDocumentEntryFromDocument(SourceType, SourceSystemId, IsHandled);
        if IsHandled then
            exit;
        //Aufruf aus Beleg (geb. Gutschrift / geb. Rechnung)
        //Posten Erzeugen
        //Posten vorhanden
        //Posten sofort senden
        case SourceType of
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader.GetBySystemId(SourceSystemId);
                    TableCaption := SalesInvoiceHeader.TableCaption();
                    SourceNo := SalesInvoiceHeader."No.";
                end;

            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader.GetBySystemId(SourceSystemId);
                    TableCaption := SalesCrMemoHeader.TableCaption();
                    SourceNo := SalesCrMemoHeader."No.";
                end;
            else begin
                IsHandled := false;
                OnElseGetSourceRecord(SourceType, SourceSystemId, TableCaption, SourceNo);
                if not IsHandled then
                    Error(TypeIsNotDefinedErr, SourceType);
            end;
        end;

        if not ConfirmManagement.GetResponse(StrSubstNo(SendEmailQst, TableCaption, SourceNo), true) then
            Error(CancelledByUserErr);

        if ExistsEmailDocumentEntry(SourceType, SourceSystemId, EntryNo) then
            if not ConfirmManagement.GetResponse(StrSubstNo(EmailEntryExistsQst, TableCaption, SourceNo), true) then
                Error(CancelledByUserErr);

        if EntryNo = 0 then
            EntryNo := CreateEmailDocumentEntryWithSourceNo(SourceNo, SourceType, SourceSystemId, true, "BET FN Email Doc. Entry Type"::Default);

        //E - Mail sofort senden
        BETFNEmailDocumentEntry.Get(EntryNo);
        SendEmailDocumentEntry(BETFNEmailDocumentEntry);

        Message(EmailWasSentMsg);
    end;

    /// <summary>
    /// Creates a new Email document entry.
    /// </summary>
    /// <param name="SourceNo"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceSystemId"></param>
    /// <param name="Manual"></param>
    /// <returns>The entry no. of the newly created email document entry.</returns>
    procedure CreateEmailDocumentEntryWithSourceNo(SourceNo: Code[20]; SourceType: Integer; SourceSystemId: Guid; Manual: Boolean): Integer
    begin
        exit(CreateEmailDocumentEntryWithSourceNo(SourceNo, SourceType, SourceSystemId, Manual, "BET FN Email Doc. Entry Type"::Default));
    end;

    /// <summary>
    /// Creates a new Email document entry.
    /// </summary>
    /// <param name="SourceNo"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceSystemId"></param>
    /// <param name="Manual"></param>
    /// <param name="EntryType"></param>
    /// <returns>The entry no. of the newly created email document entry.</returns>
    internal procedure CreateEmailDocumentEntryWithSourceNo(SourceNo: Code[20]; SourceType: Integer; SourceSystemId: Guid; Manual: Boolean; EntryType: Enum "BET FN Email Doc. Entry Type"): Integer
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        EntryNo: Integer;
        IsHandled: Boolean;
    begin
        Clear(IsHandled);
        OnBeforeCreateEmailDocumentEntryWithSourceNo(SourceNo, SourceType, SourceSystemId, Manual, EntryType, EntryNo, IsHandled);
        if IsHandled then
            exit(EntryNo);

        //direkter Aufruf C 80 mit manual = false
        if SourceType = 0 then
            exit;

        //Prüfung ob E-Mail Versand notwendig
        if not Manual then
            if not CheckSendEmailNecessary(SourceType, SourceSystemId) then
                exit;

        if ExistsEmailDocumentEntry(SourceType, SourceSystemId, EntryType, EntryNo) then
            exit(EntryNo);

        BETFNEmailDocumentEntry.Init();
        BETFNEmailDocumentEntry."Source Type" := SourceType;
        BETFNEmailDocumentEntry."Source SystemId" := SourceSystemId;
        BETFNEmailDocumentEntry."Created Entry Manual" := Manual;
        BETFNEmailDocumentEntry."Entry Type" := EntryType;
        BETFNEmailDocumentEntry."Source No." := SourceNo;
        BETFNEmailDocumentEntry.Insert(true);

        exit(BETFNEmailDocumentEntry."Entry No.");
    end;

    /// <summary>
    /// Opens the default lookup page of a email document entry
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry"></param>
    procedure OpenSourceDocuments(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry")
    var
#pragma warning disable AL0432
        CommissionHeader: Record "BET FN Commission Calcu Hdr";
#pragma warning restore AL0432
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PageManagement: Codeunit "Page Management";
    begin
        case BETFNEmailDocumentEntry."Source Type" of
#pragma warning disable AL0432
            Database::"BET FN Commission Calcu Hdr":
#pragma warning restore AL0432
                begin
                    CommissionHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    PageManagement.PageRun(CommissionHeader);
                end;
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    PageManagement.PageRun(SalesInvoiceHeader);
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    PageManagement.PageRun(SalesCrMemoHeader);
                end;
            else
                OnElseOpenSourceDocument(BETFNEmailDocumentEntry);
        end;
    end;

    /// <summary>
    /// ResetEmailDocumentEntryBatch.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry">VAR Record "BET FN Email Document Entry".</param>
    /// <param name="AskConfirm">Boolean.</param>
    procedure ResetEmailDocumentEntryBatch(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; AskConfirm: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        FilterMustBeSetErr: Label 'Filter must be set.';
        ResetStatusQst: Label 'Do you want to reset the status (No. of Records: %1).\Continue?', Comment = '%1';
    begin
        if BETFNEmailDocumentEntry.GetFilters() = '' then
            Error(FilterMustBeSetErr);

        if AskConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(ResetStatusQst, BETFNEmailDocumentEntry.Count()), true) then
                Error(CancelledByUserErr);

        BETFNEmailDocumentEntry.FindSet(true);
        repeat
            BETFNEmailDocumentEntry.TestField("Email Sent", false);
            ResetEmailDocumentEntry(BETFNEmailDocumentEntry);
        until BETFNEmailDocumentEntry.Next() = 0;
    end;

    /// <summary>
    /// Sends the Email document entries as batch.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry">The Email document entries</param>
    /// <param name="AskConfirm">True if should ask for confirmation, false otherwise.</param>
    procedure SendEmailDocumentEntryBatch(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; AskConfirm: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        SendMailsQst: Label 'Do you want to send the emails (no. of records: %1)?', Comment = '%1';
        WrongFunctionCallErr: Label 'Wrong function call.';
    begin
        //Gefiltert von Page
        if BETFNEmailDocumentEntry.GetFilters() = '' then
            Error(WrongFunctionCallErr);

        if AskConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(SendMailsQst, BETFNEmailDocumentEntry.Count()), true) then
                Error(CancelledByUserErr);

        BETFNEmailDocumentEntry.FindSet(true);
        repeat
            SendEmailDocumentEntry(BETFNEmailDocumentEntry);
        until BETFNEmailDocumentEntry.Next() = 0;
    end;

    /// <summary>
    /// Checks whether it is necessary to send an Email.
    /// </summary>
    /// <param name="SourceType">The source type.</param>
    /// <param name="SourceSystemId">The source SystemId.</param>
    /// <returns>True if sending is necessary, false otherwise.</returns>
    local procedure CheckSendEmailNecessary(SourceType: Integer; SourceSystemId: Guid): Boolean
    var
        Customer: Record Customer;
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        BETFNDocumentSendingMgt: Codeunit "BET FN Document Sending Mgt";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        //Prüfung ob e-Mail versand notwendig -->Stammdatentabelle am Kunden muss noch hinterlegt werden
        //Aktuell nur Customer
        case SourceType of
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader.GetBySystemId(SourceSystemId);
                    Customer.Get(SalesInvoiceHeader."Bill-to Customer No.");
                    if not BETFNDocumentSendingMgt.SendEmailToCustomer(Customer, Enum::"BET FN Document Delivery Types"::"Sales Invoice") then
                        exit(false);
                    exit(true);
                end;

            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader.GetBySystemId(SourceSystemId);
                    Customer.Get(SalesCrMemoHeader."Bill-to Customer No.");
                    if not BETFNDocumentSendingMgt.SendEmailToCustomer(Customer, Enum::"BET FN Document Delivery Types"::"Sales Cr.Memo") then
                        exit(false);
                    exit(true);
                end;
            else begin
                IsHandled := false;
                OnElseCheckSendEmailNecessary(SourceType, SourceSystemId, Result, IsHandled);
                if IsHandled then
                    exit(Result)
                else
                    exit(false);
            end;
        end;

        exit(false);
    end;

    local procedure CreateHTMLFileName(FileName: Text[250]): Text
    var
        FileManagement: Codeunit "File Management";
    begin
        exit(FileManagement.GetSafeFileName(StrSubstNo('%1.%2', FileManagement.GetFileNameWithoutExtension(FileName), FileTypeHtmlTxt)));
    end;

    /// <summary>
    /// Checks whether an Email document entry exists.
    /// </summary>
    /// <param name="SourceType">The source type.</param>
    /// <param name="SourceSystemId">The source SystemId.</param>
    /// <param name="EntryNo">The entry no.</param>
    /// <returns>True if Email document entry exists, false otherwise.</returns>
    local procedure ExistsEmailDocumentEntry(SourceType: Integer; SourceSystemId: Guid; var EntryNo: Integer): Boolean
    begin
        exit(ExistsEmailDocumentEntry(SourceType, SourceSystemId, "BET FN Email Doc. Entry Type"::Default, EntryNo));
    end;

    /// <summary>
    /// Checks whether an Email document entry exists.
    /// </summary>
    /// <param name="SourceType">The source type.</param>
    /// <param name="SourceSystemId">The source SystemId.</param>
    /// <param name="EntryType">The entry type.</param>
    /// <param name="EntryNo">The entry no.</param>
    /// <returns>True if Email document entry exists, false otherwise.</returns>
    local procedure ExistsEmailDocumentEntry(SourceType: Integer; SourceSystemId: Guid; EntryType: Enum "BET FN Email Doc. Entry Type"; var EntryNo: Integer): Boolean
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
    begin
        //bei manuellen erzeugen des Posten (vom Beleg aus)
        BETFNEmailDocumentEntry.Reset();
        BETFNEmailDocumentEntry.SetCurrentKey("Source Type", "Source SystemId");
        BETFNEmailDocumentEntry.SetRange("Source Type", SourceType);
        BETFNEmailDocumentEntry.SetRange("Source SystemId", SourceSystemId);
        BETFNEmailDocumentEntry.SetRange("Entry Type", EntryType);
        BETFNEmailDocumentEntry.SetRange("Email Sent", false);
        BETFNEmailDocumentEntry.SetRange("Reset Email Send", false);
        if BETFNEmailDocumentEntry.FindFirst() then begin
            EntryNo := BETFNEmailDocumentEntry."Entry No.";
            exit(true);
        end;

        EntryNo := 0;
        exit(false);
    end;

    local procedure GetEmailBodyTextForCust(var OStream: OutStream; ReportUsage: Enum "Report Selection Usage"; SourceRecord: RecordRef;
                                                                                               CustNo: Code[20]): Boolean
    var
        ReportSelections: Record "Report Selections";
        TempBodyReportSelections: Record "Report Selections" temporary;
    begin
        // analog table 77 report selection GetEmailBodyTextForCust()
        if not ReportSelections.FindEmailBodyUsageForCust(ReportUsage, CustNo, TempBodyReportSelections) then
            exit(false);

        case TempBodyReportSelections."Email Body Layout Type" of
            TempBodyReportSelections."Email Body Layout Type"::"Custom Report Layout":
                SaveReportAsHTML(TempBodyReportSelections."Report ID", SourceRecord, TempBodyReportSelections."Email Body Layout Code", OStream);
        // ReportSelections."Email Body Layout Type"::"HTML Layout":
        //     ServerEmailBodyFilePath :=
        //         O365HTMLTemplMgt.CreateEmailBodyFromReportSelections(ReportSelections, RecordVariant, CustEmailAddress, EmailBodyText);
        end;
        exit(true);
    end;

    local procedure GetFashionSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not GotFashionSetup then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            GotFashionSetup := true;
        end;
    end;

    /// <summary>
    /// Resets the Email document entry.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry">The Email document entry to reset.</param>
    local procedure ResetEmailDocumentEntry(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry")
    begin
        BETFNEmailDocumentEntry.TestField("Entry No.");
        BETFNEmailDocumentEntry.Validate("Reset Email Send", not BETFNEmailDocumentEntry."Reset Email Send");
        BETFNEmailDocumentEntry.Modify();
    end;

    local procedure SaveReportAsHTML(ReportID: Integer; SourceRecord: RecordRef; LayoutCode: Code[20]; OStream: OutStream)
    var
        ReportLayoutSelection: Record "Report Layout Selection";
    begin
        // analog table 77 report selection SaveReportAsHTML()
        ReportLayoutSelection.SetTempLayoutSelected(LayoutCode);
        Report.SaveAs(ReportID, '', ReportFormat::Html, OStream, SourceRecord);
        ReportLayoutSelection.SetTempLayoutSelected('');

        Commit(); // persist the report layout reset before continuing the email generation
    end;

    /// <summary>
    /// Sends the Email document entry.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry">The Email document entry to send.</param>
    local procedure SendEmailDocumentEntry(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry")
    var
        ReportSelections: Record "Report Selections";
        TempReportSelections: Record "Report Selections" temporary;
        DocumentMailing: Codeunit "Document-Mailing";
        AttachmentBlob: Codeunit "Temp Blob";
        BodyBlob: Codeunit "Temp Blob";
        SourceRecord: RecordRef;
        CustomerNo: Code[20];
        VendorNo: Code[20];
        DocumentNo: Code[20];
        DocumentName: Text;
        SendToAddress: Text;
        SendToName: Text;
        EmailAddressForBody: Text[250];
        EmailAddress: Text[250];
        EmailSubject: Text[250];
        FileName: Text[250];
        BodyText: Text;

        AttachmentStream: InStream;
        IsHandled: Boolean;
        IsVendor: Boolean;
        SourceRecordVariant: Variant;
        EmailScenario: Enum "Email Scenario";
        ReportSelectionUsage: Enum "Report Selection Usage";
    begin
        OnBeforeSendEmailDocumentEntry(BETFNEmailDocumentEntry, IsHandled);

        if IsHandled then
            exit;

        GetFashionSetup();

        BETFNEmailDocumentEntry.TestField("Email Sent", false);
        BETFNEmailDocumentEntry.TestField("Reset Email Send", false);
        BETFNEmailDocumentEntry."Error Email Sent" := true;
        BETFNEmailDocumentEntry.Modify();

        if NotHasStandardMethodForSendingEmailData(BETFNEmailDocumentEntry) then begin

            // Get Mail Data
            GetMailData(
                BETFNEmailDocumentEntry, ReportSelections, DocumentMailing, SourceRecord,
                CustomerNo, VendorNo, IsVendor, EmailAddressForBody, DocumentNo, EmailScenario,
                ReportSelectionUsage, DocumentName, SendToAddress, SendToName, EmailAddress, EmailSubject, FileName,
                SourceRecordVariant);

            OnAfterSetMailValues(BETFNEmailDocumentEntry, DocumentName, EmailSubject, EmailScenario, EmailAddress, SendToName, SendToAddress, ReportSelectionUsage, SourceRecord, DocumentNo, CustomerNo, FileName);

            SetAndCheckTestMailAddress(BETFNEmailDocumentEntry, SourceRecord, CustomerNo, DocumentNo, EmailScenario, ReportSelectionUsage, DocumentName, SendToAddress, SendToName, EmailAddress, EmailSubject, FileName);

            PrepareSourceEmailContent(
                SourceRecordVariant, SourceRecord, ReportSelectionUsage, CustomerNo, VendorNo, IsVendor,
                EmailAddressForBody, TempReportSelections, AttachmentBlob, BodyBlob, BodyText);

            AttachmentBlob.CreateInStream(AttachmentStream);

            // Create Standard Email Message
            SendEmailDocument(SendToAddress, EmailSubject, FileName, BodyText, AttachmentStream);

            // Update Email document entry
            BETFNEmailDocumentEntry.Validate("Error Email Sent", false);
            BETFNEmailDocumentEntry.Validate("Email Sent", true);
            BETFNEmailDocumentEntry.Modify();
        end;

        BETFNEmailDocumentEntry.Get(BETFNEmailDocumentEntry."Entry No.");

        Commit(); // persist the updated email entry before storing the generated body and attachment
        StoreHTMLBodyAndAttachment(BETFNEmailDocumentEntry, TempReportSelections, FileName, AttachmentBlob, BodyBlob);
    end;

    /// <summary>
    /// Sends the Email document entry via NAS.
    /// </summary>
    local procedure SendEmailDocumentEntryNAS()
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNEmailDocumentEntryMOD: Record "BET FN Email Document Entry";
    begin
        BETFNEmailDocumentEntry.Reset();
        BETFNEmailDocumentEntry.SetCurrentKey("Email Sent", "Reset Email Send", "Error Email Sent");
        BETFNEmailDocumentEntry.SetRange("Email Sent", false);
        BETFNEmailDocumentEntry.SetRange("Reset Email Send", false);
        BETFNEmailDocumentEntry.SetRange("Error Email Sent", false);
        if BETFNEmailDocumentEntry.IsEmpty() then
            exit;

        BETFNEmailDocumentEntry.FindSet(true);
        repeat
            BETFNEmailDocumentEntryMOD.Get(BETFNEmailDocumentEntry."Entry No.");
            SendEmailDocumentEntry(BETFNEmailDocumentEntryMOD);
        until BETFNEmailDocumentEntry.Next() = 0;
    end;

    /// <summary>
    /// Saves the Pdf via External Document Storage Interface.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry">The Email document entry.</param> 
    /// <param name="TempReportSelections">The report selections used for the email generation.</param>   
    /// <param name="TempBlob">The blob that contains the printed report.</param>
    /// <param name="FileName">The name of the file to be saved.</param>
    local procedure StreamBlobToExtendedDoc(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; TempReportSelections: Record "Report Selections" temporary; TempBlob: Codeunit "Temp Blob"; FileName: Text[250])
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        InStream: InStream;
    begin
        //TempReportSelections.TestField("BET FN Email Attachment Type"); moved to calling function when saving an actual attachment (?)

        // Upload report to FNDoc interface
        TempBlob.CreateInStream(InStream);
        BETFNFashionDocument := BETFNFashionDocumentMgt.CreateDocument(Database::"BET FN Email Document Entry", BETFNEmailDocumentEntry.SystemId);
        BETFNFashionDocument.Validate("Attachment Type", TempReportSelections."BET FN Email Attachment Type");

        BETFNFashionDocumentMgt.UploadFromStream(BETFNFashionDocument, InStream, FileName);
    end;

    /// <summary>
    /// Sets the test mail address if the setup is configured for a test database.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry"></param>
    /// <param name="SourceRecord"></param>
    /// <param name="CustomerNo"></param>
    /// <param name="DocumentNo"></param>
    /// <param name="EmailScenario"></param>
    /// <param name="ReportSelectionUsage"></param>
    /// <param name="DocumentName"></param>
    /// <param name="SendToAddress"></param>
    /// <param name="SendToName"></param>
    /// <param name="EmailAddress"></param>
    /// <param name="EmailSubject"></param>
    /// <param name="FileName"></param>

    local procedure SetAndCheckTestMailAddress(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var SourceRecord: RecordRef; var CustomerNo: Code[20]; var DocumentNo: Code[20]; var EmailScenario: Enum "Email Scenario"; var ReportSelectionUsage: Enum "Report Selection Usage"; var DocumentName: Text; var SendToAddress: Text; var SendToName: Text; var EmailAddress: Text[250]; var EmailSubject: Text[250]; var FileName: Text[250])
    var
        IsTestEmail: Boolean;
    begin
        IsTestEmail := BETFNFashionSetup."Test Database";
        if IsTestEmail then begin
            BETFNFashionSetup.TestField("Test E-Mail Address");
            SendToAddress := BETFNFashionSetup."Test E-Mail Address";
            OnAfterSetTestSendToAddress(BETFNEmailDocumentEntry, DocumentName, EmailSubject, EmailScenario, EmailAddress, SendToName, SendToAddress, ReportSelectionUsage, SourceRecord, DocumentNo, CustomerNo, FileName);
        end;
    end;

    /// <summary>
    /// Gets the mail data for the Email document entry.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry"></param>
    /// <param name="ReportSelections"></param>
    /// <param name="DocumentMailing"></param>
    /// <param name="SourceRecord"></param>
    /// <param name="CustomerNo"></param>
    /// <param name="VendorNo"></param>
    /// <param name="IsVendor"></param>
    /// <param name="EmailAddressForBody"></param>
    /// <param name="DocumentNo"></param>
    /// <param name="EmailScenario"></param>
    /// <param name="ReportSelectionUsage"></param>
    /// <param name="DocumentName"></param>
    /// <param name="SendToAddress"></param>
    /// <param name="SendToName"></param>
    /// <param name="EmailAddress"></param>
    /// <param name="EmailSubject"></param>
    /// <param name="FileName"></param>
    /// <param name="SourceRecordVariant"></param>
    local procedure GetMailData(
        var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        var ReportSelections: Record "Report Selections";
        var DocumentMailing: Codeunit "Document-Mailing";
        var SourceRecord: RecordRef;
        var CustomerNo: Code[20];
        var VendorNo: Code[20];
        var IsVendor: Boolean;
        var EmailAddressForBody: Text[250];
        var DocumentNo: Code[20];
        var EmailScenario: Enum "Email Scenario";
        var ReportSelectionUsage: Enum "Report Selection Usage";
        var DocumentName: Text;
        var SendToAddress: Text;
        var SendToName: Text;
        var EmailAddress: Text[250];
        var EmailSubject: Text[250];
        var FileName: Text[250];
        var SourceRecordVariant: Variant)
    var
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
#pragma warning disable AL0432
        CommissionHeader: Record "BET FN Commission Calcu Hdr";
#pragma warning restore AL0432
        Agent: Record "BET FN Agent";
        Customer: Record Customer;
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        Vendor: Record Vendor;
        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
        MailManagement: Codeunit "Mail Management";
        ReportDistributionMgt: Codeunit "Report Distribution Management";
        CommissionAccountingTypeErr: Label 'The accounting type must be set to Sales Credit Memo or Purchase Invoice for agent %1.', Comment = '%1 = agent no.';
        InhouseCollectionDocNameLbl: Label 'Order';
        ItemReqDocNameLbl: Label 'Order';
        RecPackageDocNameLbl: Label 'Received Package';
    begin
        case BETFNEmailDocumentEntry."Source Type" of
            Database::"Sales Header":
                begin
                    case BETFNEmailDocumentEntry."Entry Type" of
                        BETFNEmailDocumentEntry."Entry Type"::"Req.Start":
                            begin
                                ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Req.Start";

                                DocumentName := ItemReqDocNameLbl;
                                DocumentNo := CopyStr(SalesHeader."External Document No.", 1, MaxStrLen(DocumentNo));
                            end;
                        BETFNEmailDocumentEntry."Entry Type"::"Req.Fail":
                            begin
                                ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Req.Fail";

                                DocumentName := ItemReqDocNameLbl;
                                DocumentNo := CopyStr(SalesHeader."External Document No.", 1, MaxStrLen(DocumentNo));
                            end;
                        else begin
                            DocumentName := SalesHeader.TableCaption();
                            DocumentNo := SalesHeader."No.";
                        end;
                    end;

                    SalesHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(SalesHeader);
                    SourceRecord.SetRecFilter();
                    SourceRecordVariant := SalesHeader;

                    BETFNMultiChannelMgt.GetSendToAddressForSalesOrder(SalesHeader, CustomerNo, SendToAddress);

                    EmailSubject := DocumentMailing.GetEmailSubject(DocumentNo, CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::Default;
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := SalesHeader."Ship-to Name";

                    DocumentMailing.GetAttachmentFileName(FileName, DocumentNo, CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                end;
            Database::"Sales Invoice Header":
                begin
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"S.Invoice";
                    SalesInvoiceHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(SalesInvoiceHeader);
                    SourceRecord.SetRecFilter();
                    SourceRecordVariant := SalesInvoiceHeader;
                    DocumentName := SalesInvoiceHeader.GetDefaultEmailDocumentName();
                    DocumentNo := SalesInvoiceHeader."No.";
                    CustomerNo := SalesInvoiceHeader."Bill-to Customer No.";
                    EmailSubject := DocumentMailing.GetEmailSubject(SalesInvoiceHeader."No.", CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::"Sales Invoice";
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := SalesInvoiceHeader."Bill-to Name";
                    SendToAddress := ReportSelections.GetEmailAddressForCust(SalesInvoiceHeader."Bill-to Customer No.", ReportSelectionUsage);
                    DocumentMailing.GetAttachmentFileName(FileName, SalesInvoiceHeader."No.", CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"S.Cr.Memo";
                    SalesCrMemoHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(SalesCrMemoHeader);
                    SourceRecord.SetRecFilter();
                    SourceRecordVariant := SalesCrMemoHeader;
                    DocumentName := ReportDistributionMgt.GetFullDocumentTypeText(SalesCrMemoHeader);
                    DocumentNo := SalesCrMemoHeader."No.";
                    CustomerNo := SalesCrMemoHeader."Bill-to Customer No.";
                    EmailSubject := DocumentMailing.GetEmailSubject(SalesCrMemoHeader."No.", CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::"Sales Credit Memo";
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := SalesCrMemoHeader."Bill-to Name";
                    SendToAddress := ReportSelections.GetEmailAddressForCust(SalesCrMemoHeader."Bill-to Customer No.", ReportSelectionUsage);
                    DocumentMailing.GetAttachmentFileName(FileName, SalesCrMemoHeader."No.", CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                end;
            Database::"BET FN Package Header Archive":
                begin
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Pack.Rec.";
                    BETFNPackageHeaderArchive.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(BETFNPackageHeaderArchive);
                    SourceRecord.SetRecFilter();
                    SourceRecordVariant := BETFNPackageHeaderArchive;

                    case BETFNEmailDocumentEntry."Entry Type" of
                        BETFNEmailDocumentEntry."Entry Type"::"Rec.Package":
                            DocumentName := RecPackageDocNameLbl;
                        else
                            DocumentName := BETFNPackageHeaderArchive.TableCaption();
                    end;

                    DocumentNo := BETFNPackageHeaderArchive."No.";
                    BETFNPackageScanMgt.GetCustomerAndSendToAddress(BETFNPackageHeaderArchive, CustomerNo, SendToAddress);

                    EmailSubject := DocumentMailing.GetEmailSubject(BETFNPackageHeaderArchive."No.", CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::Default;
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := BETFNPackageHeaderArchive."Ship-to Name";

                    DocumentMailing.GetAttachmentFileName(FileName, BETFNPackageHeaderArchive."No.", CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                end;
            Database::"Posted Whse. Shipment Header":
                begin
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Inh.Coll.";
                    PostedWhseShipmentHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(PostedWhseShipmentHeader);
                    SourceRecord.SetRecFilter();
                    SourceRecordVariant := PostedWhseShipmentHeader;

                    case BETFNEmailDocumentEntry."Entry Type" of
                        BETFNEmailDocumentEntry."Entry Type"::"Inh.Coll.":
                            begin
                                DocumentName := InhouseCollectionDocNameLbl;
                                DocumentNo := CopyStr(PostedWhseShipmentHeader."External Document No.", 1, MaxStrLen(DocumentNo));
                            end;
                        else begin
                            DocumentName := PostedWhseShipmentHeader.TableCaption();
                            DocumentNo := PostedWhseShipmentHeader."No.";
                        end;
                    end;

                    BETFNMultiChannelMgt.GetCustomerAndSendToAddress(PostedWhseShipmentHeader, CustomerNo, SendToAddress);

                    EmailSubject := DocumentMailing.GetEmailSubject(DocumentNo, CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::Default;
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := PostedWhseShipmentHeader."BET FN Ship To Name";

                    DocumentMailing.GetAttachmentFileName(FileName, DocumentNo, CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                end;
#pragma warning disable AL0432
            Database::"BET FN Commission Calcu Hdr":
#pragma warning restore AL0432
                begin
#pragma warning disable AL0432
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Commission";
#pragma warning restore AL0432
                    CommissionHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    CommissionHeader.TestField("Agent No.");
                    Agent.Get(CommissionHeader."Agent No.");
                    Agent.TestField("Assigned No.");
                    SourceRecord.GetTable(CommissionHeader);
                    SourceRecord.SetRecFilter();
                    SourceRecordVariant := CommissionHeader;

                    DocumentName := CommissionHeader.TableCaption();
                    DocumentNo := CommissionHeader."No.";
                    EmailSubject := DocumentMailing.GetEmailSubject(DocumentNo, CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::Default;
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    DocumentMailing.GetAttachmentFileName(FileName, DocumentNo, CopyStr(DocumentName, 1, 250), ReportSelectionUsage.AsInteger());

                    case Agent."Accounting Type" of
                        Agent."Accounting Type"::"Sales Credit Memo":
                            begin
                                Customer.Get(Agent."Assigned No.");
                                Customer.TestField("E-Mail");
                                CustomerNo := Agent."Assigned No.";
                                EmailAddressForBody := Customer."E-Mail";
                                SendToAddress := Customer."E-Mail";
                                SendToName := Customer.Name;
                            end;
                        Agent."Accounting Type"::"Purchase Invoice":
                            begin
                                Vendor.Get(Agent."Assigned No.");
                                Vendor.TestField("E-Mail");
                                VendorNo := Agent."Assigned No.";
                                IsVendor := true;
                                EmailAddressForBody := Vendor."E-Mail";
                                SendToAddress := Vendor."E-Mail";
                                SendToName := Vendor.Name;
                            end;
                        else
                            Error(CommissionAccountingTypeErr, Agent.Code);
                    end;
                end;
            else
                OnElseSendEmailDocumentEntry(BETFNEmailDocumentEntry, DocumentName, EmailSubject, EmailScenario, EmailAddress, SendToName, SendToAddress, ReportSelectionUsage, SourceRecord, DocumentNo, CustomerNo, FileName);
        end;

        OnAfterGetMailData(BETFNEmailDocumentEntry, DocumentName, EmailSubject, EmailScenario, EmailAddress, SendToName, SendToAddress, ReportSelectionUsage, SourceRecord, DocumentNo, CustomerNo, FileName, VendorNo, IsVendor, EmailAddressForBody, SourceRecordVariant);
    end;

    /// <summary>
    /// Gets the mail data for a source record.
    /// </summary>
    /// <param name="SourceRecordVariant">The source record.</param>
    /// <param name="SourceRecord">The source record as a record reference.</param>
    /// <param name="CustomerNo">The customer recipient, if applicable.</param>
    /// <param name="VendorNo">The vendor recipient, if applicable.</param>
    /// <param name="IsVendor">Whether the recipient is a vendor.</param>
    /// <param name="EmailAddressForBody">The recipient email address for body selection.</param>
    /// <param name="ReportSelectionUsage">The report selection usage for the email.</param>
    /// <param name="SendToAddress">The recipient email address.</param>
    /// <param name="EmailSubject">The email subject.</param>
    /// <param name="FileName">The attachment file name.</param>
    [Obsolete('Legacy commission source only. Use Commission Email Mgt.SendCommissionCalculationByEmail in the BE-terna Fashion Commission app. Removed in 31.0.', '29.0')]
    internal procedure GetSourceMailData(
        SourceRecordVariant: Variant;
        var SourceRecord: RecordRef;
        var CustomerNo: Code[20];
        var VendorNo: Code[20];
        var IsVendor: Boolean;
        var EmailAddressForBody: Text[250];
        var ReportSelectionUsage: Enum "Report Selection Usage";
        var SendToAddress: Text;
        var EmailSubject: Text[250];
        var FileName: Text[250])
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        ReportSelections: Record "Report Selections";
        DocumentMailing: Codeunit "Document-Mailing";
        RecRef: RecordRef;
        MailDataSourceRecordVariant: Variant;
        SourceSystemId: Guid;
        DocumentNo: Code[20];
        DocumentName: Text;
        SendToName: Text;
        EmailAddress: Text[250];
        EmailScenario: Enum "Email Scenario";
    begin
        if not SourceRecordVariant.IsRecord() then
            exit;

        RecRef.GetTable(SourceRecordVariant);

        BETFNEmailDocumentEntry.Init();
        case RecRef.Number() of
            Database::"BET FN Commission Calcu Hdr":
                begin
                    BETFNEmailDocumentEntry."Source Type" := Database::"BET FN Commission Calcu Hdr";
                    SourceSystemId := RecRef.Field(RecRef.SystemIdNo()).Value();
                    BETFNEmailDocumentEntry."Source SystemId" := SourceSystemId;
                end;
            else
                exit;
        end;

        GetMailData(
            BETFNEmailDocumentEntry, ReportSelections, DocumentMailing, SourceRecord,
            CustomerNo, VendorNo, IsVendor, EmailAddressForBody, DocumentNo, EmailScenario,
            ReportSelectionUsage, DocumentName, SendToAddress, SendToName, EmailAddress, EmailSubject, FileName,
            MailDataSourceRecordVariant);
    end;

    /// <summary>
    /// Resolves the source email data and prepares its attachment and body without sending.
    /// </summary>
    /// <param name="SourceRecordVariant">The saved source record.</param>
    /// <param name="SendToAddress">The resolved recipient email address.</param>
    /// <param name="EmailSubject">The resolved email subject.</param>
    /// <param name="FileName">The resolved attachment file name.</param>
    /// <param name="TempReportSelections">The selected report attachment setup.</param>
    /// <param name="AttachmentBlob">The generated PDF attachment.</param>
    /// <param name="BodyBlob">The generated email body.</param>
    /// <param name="BodyText">The generated email body text.</param>
    procedure PrepareEmailContent(
        SourceRecordVariant: Variant;
        var SendToAddress: Text;
        var EmailSubject: Text[250];
        var FileName: Text[250];
        var TempReportSelections: Record "Report Selections" temporary;
        var AttachmentBlob: Codeunit "Temp Blob";
        var BodyBlob: Codeunit "Temp Blob";
        var BodyText: Text)
    var
        TempEmailDocumentEntry: Record "BET FN Email Document Entry" temporary;
        ReportSelections: Record "Report Selections";
        DocumentMailing: Codeunit "Document-Mailing";
        SourceRecord: RecordRef;
        MailDataSourceRecordVariant: Variant;
        CustomerNo: Code[20];
        VendorNo: Code[20];
        DocumentNo: Code[20];
        DocumentName: Text;
        SendToName: Text;
        EmailAddress: Text[250];
        EmailAddressForBody: Text[250];
        IsVendor: Boolean;
        EmailScenario: Enum "Email Scenario";
        ReportSelectionUsage: Enum "Report Selection Usage";
    begin
        SourceRecord.GetTable(SourceRecordVariant);
        TempEmailDocumentEntry."Source Type" := SourceRecord.Number();
        TempEmailDocumentEntry."Source SystemId" := SourceRecord.Field(SourceRecord.SystemIdNo()).Value();
        MailDataSourceRecordVariant := SourceRecordVariant;
        GetMailData(
            TempEmailDocumentEntry, ReportSelections, DocumentMailing, SourceRecord,
            CustomerNo, VendorNo, IsVendor, EmailAddressForBody, DocumentNo, EmailScenario,
            ReportSelectionUsage, DocumentName, SendToAddress, SendToName, EmailAddress, EmailSubject, FileName,
            MailDataSourceRecordVariant);
        PrepareSourceEmailContent(
            MailDataSourceRecordVariant, SourceRecord, ReportSelectionUsage, CustomerNo, VendorNo, IsVendor,
            EmailAddressForBody, TempReportSelections, AttachmentBlob, BodyBlob, BodyText);
    end;

    /// <summary>
    /// Prepares the report attachment and body for a source email.
    /// </summary>
    /// <param name="SourceRecordVariant">The source record.</param>
    /// <param name="SourceRecord">The source record as a record reference.</param>
    /// <param name="ReportSelectionUsage">The report selection usage for the email.</param>
    /// <param name="CustomerNo">The customer recipient, if applicable.</param>
    /// <param name="VendorNo">The vendor recipient, if applicable.</param>
    /// <param name="IsVendor">Whether the recipient is a vendor.</param>
    /// <param name="EmailAddressForBody">The recipient email address for body selection.</param>
    /// <param name="TempReportSelections">The selected report attachment setup.</param>
    /// <param name="AttachmentBlob">The generated PDF attachment.</param>
    /// <param name="BodyBlob">The generated email body.</param>
    /// <param name="BodyText">The generated email body text.</param>
    internal procedure PrepareSourceEmailContent(
        SourceRecordVariant: Variant;
        SourceRecord: RecordRef;
        ReportSelectionUsage: Enum "Report Selection Usage";
        CustomerNo: Code[20];
        VendorNo: Code[20];
        IsVendor: Boolean;
        EmailAddressForBody: Text[250];
        var TempReportSelections: Record "Report Selections" temporary;
        var AttachmentBlob: Codeunit "Temp Blob";
        var BodyBlob: Codeunit "Temp Blob";
        var BodyText: Text)
    var
        ReportSelections: Record "Report Selections";
    begin
        if IsVendor then begin
            if not ReportSelections.FindEmailAttachmentUsageForVend(ReportSelectionUsage, VendorNo, TempReportSelections) then
                Error(NoPdfReportConfigurationFoundErr, ReportSelectionUsage, VendorNo);
            TempReportSelections.GetPdfReportForVend(AttachmentBlob, ReportSelectionUsage, SourceRecord, VendorNo);
        end else begin
            if not ReportSelections.FindEmailAttachmentUsageForCust(ReportSelectionUsage, CustomerNo, TempReportSelections) then
                Error(NoPdfReportConfigurationFoundErr, ReportSelectionUsage, CustomerNo);
            TempReportSelections.GetPdfReportForCust(AttachmentBlob, ReportSelectionUsage, SourceRecord, CustomerNo);
        end;

        CreateAndSetHTMLBodyForMail(
            ReportSelectionUsage, BodyBlob, CustomerNo, VendorNo, IsVendor, EmailAddressForBody,
            SourceRecordVariant, BodyText, SourceRecord);
    end;

    /// <summary>
    /// Creates and sets the HTML body for an email.
    /// </summary>
    /// <param name="ReportSelectionUsage"></param>
    /// <param name="BodyBlob"></param>
    /// <param name="CustomerNo"></param>
    /// <param name="VendorNo"></param>
    /// <param name="IsVendor"></param>
    /// <param name="EmailAddressForBody"></param>
    /// <param name="SourceRecordVariant"></param>
    /// <param name="BodyText"></param>
    /// <param name="SourceRecord"></param>
    local procedure CreateAndSetHTMLBodyForMail(var ReportSelectionUsage: Enum "Report Selection Usage"; var BodyBlob: Codeunit "Temp Blob"; CustomerNo: Code[20]; VendorNo: Code[20]; IsVendor: Boolean; EmailAddressForBody: Text[250]; SourceRecordVariant: Variant; var BodyText: Text; var SourceRecord: RecordRef)
    var
        ReportSelections: Record "Report Selections";
        BodyInStream: InStream;
        BodyOutStream: OutStream;
        Success: Boolean;
    begin
        if IsVendor then begin
            ReportSelections.GetEmailBodyForVend(BodyBlob, ReportSelectionUsage, SourceRecordVariant, VendorNo, EmailAddressForBody);
            if BodyBlob.HasValue() then begin
                BodyBlob.CreateInStream(BodyInStream);
                BodyInStream.ReadText(BodyText);
            end;
            exit;
        end;

        if SourceRecordVariant.IsRecord() then begin
            ReportSelections.GetEmailBodyForCust(BodyBlob, ReportSelectionUsage, SourceRecordVariant, CustomerNo, EmailAddressForBody);
            if BodyBlob.HasValue() then begin
                BodyBlob.CreateInStream(BodyInStream);
                BodyInStream.ReadText(BodyText);
            end;
            exit;
        end;

        BodyBlob.CreateOutStream(BodyOutStream);
        Success := GetEmailBodyTextForCust(BodyOutStream, ReportSelectionUsage, SourceRecord, CustomerNo);
        if not Success then begin
            BodyText := 'No further data is added to the document.';
            exit;
        end;

        BodyBlob.CreateInStream(BodyInStream);
        BodyInStream.ReadText(BodyText);
    end;


    /// <summary>
    /// Sends an email document.
    /// </summary>
    /// <param name="SendToAddress"></param>
    /// <param name="EmailSubject"></param>
    /// <param name="FileName"></param>
    /// <param name="BodyText"></param>
    /// <param name="AttachmentStream"></param>
    local procedure SendEmailDocument(SendToAddress: Text; EmailSubject: Text[250]; FileName: Text[250]; BodyText: Text; AttachmentStream: InStream)
    var
        Email: Codeunit "Email";
        EmailMessage: Codeunit "Email Message";
    begin
        EmailMessage.Create(SendToAddress, EmailSubject, '', false);
        EmailMessage.SetBody(BodyText);
        EmailMessage.AddAttachment(FileName, '', false, '', AttachmentStream);
        Email.Send(EmailMessage);
    end;

    local procedure StoreHTMLBodyAndAttachment(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var TempReportSelections: Record "Report Selections" temporary; FileName: Text[250]; var AttachmentBlob: Codeunit "Temp Blob"; var BodyBlob: Codeunit "Temp Blob")
    begin
        // Store attachment if available
        if TempReportSelections."BET FN Email Attachment Type" <> '' then
            if AttachmentBlob.HasValue() then
                StreamBlobToExtendedDoc(BETFNEmailDocumentEntry, TempReportSelections, AttachmentBlob, FileName);

        // Store HTML Body independently
        if BodyBlob.HasValue() then
            StreamBlobToExtendedDoc(BETFNEmailDocumentEntry, TempReportSelections, BodyBlob, CopyStr(CreateHTMLFileName(FileName), 1, 250));
    end;

    local procedure NotHasStandardMethodForSendingEmailData(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"): Boolean
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        DocumentPrint: Codeunit "Document-Print";
        IsHandled: Boolean;
        NotHasStandardMailMethod: Boolean;
    begin
        IsHandled := false;
        OnBeforeNotHasStandardMethodForSendingEmailData(BETFNEmailDocumentEntry, NotHasStandardMailMethod, IsHandled);
        if IsHandled then
            exit(NotHasStandardMailMethod);

        case
            BETFNEmailDocumentEntry."Source Type" of
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader.Get(BETFNEmailDocumentEntry."Source No.");
                    SalesInvoiceHeader.SetRecFilter();
                    SalesInvoiceHeader.EmailRecords(false);
                    exit(false);
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader.Get(BETFNEmailDocumentEntry."Source No.");
                    SalesCrMemoHeader.SetRecFilter();
                    SalesCrMemoHeader.EmailRecords(false);
                    exit(false);
                end;
            Database::"Sales Header":
                begin
                    SalesHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    case SalesHeader."Document Type" of
                        SalesHeader."Document Type"::Order:
                            begin
                                SalesHeader.SetRecFilter();
                                DocumentPrint.EmailSalesHeader(SalesHeader);
                                exit(false);
                            end;
                        SalesHeader."Document Type"::Quote,
                        SalesHeader."Document Type"::Invoice:
                            begin
                                SalesHeader.SetRecFilter();
                                SalesHeader.EmailRecords(false);
                                exit(false);
                            end;
                    end;

                    exit(true);
                end;
        end;
        exit(true);
    end;

    local procedure UseTestEmailFromFashionSetup(var TestSendToMail: Text[250]): Boolean
    var
        BETFNFashionSetupLocal: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetupLocal.Get();

        if BETFNFashionSetupLocal."Test Database" then begin
            BETFNFashionSetupLocal.TestField("Test E-Mail Address");
            TestSendToMail := BETFNFashionSetupLocal."Test E-Mail Address";
            exit(true);
        end;

        exit(false);
    end;

    procedure ChangeMailSendTo(var TempEmailItem: Record "Email Item" temporary; var IsFromPostedDoc: Boolean; var PostedDocNo: Code[20]; var HideDialog: Boolean; var ReportUsage: Integer)
    var
        TestSendToMail: Text[250];
        IsHandled: Boolean;
    begin
        OnBeforeChangeMailSendTo(TempEmailItem, IsFromPostedDoc, PostedDocNo, HideDialog, ReportUsage, IsHandled);

        if IsHandled then
            exit;

        if UseTestEmailFromFashionSetup(TestSendToMail) then
            TempEmailItem."Send to" := TestSendToMail;

        OnAfterChangeMailSendTo(TempEmailItem, IsFromPostedDoc, PostedDocNo, HideDialog, ReportUsage);
    end;

    procedure UpdateEmailDocumentEntryAfterSentMailSuccessfully(TempEmailItem: Record "Email Item" temporary; PostedDocNo: Code[20]; ReportUsage: Integer)
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        ReportSelections: Record "Report Selections";
    begin
        BETFNEmailDocumentEntry.Reset();
        BETFNEmailDocumentEntry.SetCurrentKey("Source No.", "Source Type");
        case
            ReportUsage of
            ReportSelections.Usage::"S.Invoice".AsInteger():
                BETFNEmailDocumentEntry.SetRange("Source Type", Database::"Sales Invoice Header");
            ReportSelections.Usage::"S.Cr.Memo".AsInteger():
                BETFNEmailDocumentEntry.SetRange("Source Type", Database::"Sales Cr.Memo Header");
            ReportSelections.Usage::"S.Order".AsInteger():
                BETFNEmailDocumentEntry.SetRange("Source Type", Database::"Sales Header");
        end;
        BETFNEmailDocumentEntry.SetRange("Source No.", PostedDocNo);
        BETFNEmailDocumentEntry.SetRange("Email Sent", false);
        BETFNEmailDocumentEntry.SetRange("Reset Email Send", false);

        if BETFNEmailDocumentEntry.FindFirst() then begin
            // Update Email document entry if send successfully
            BETFNEmailDocumentEntry.Validate("Error Email Sent", false);
            BETFNEmailDocumentEntry.Validate("Email Sent", true);
            BETFNEmailDocumentEntry.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseCheckSendEmailNecessary(SourceType: Integer; SourceSystemId: Guid; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseGetSourceRecord(SourceType: Integer; SourceSystemId: Guid; var TableCaption: Text; var SourceNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseOpenSourceDocument(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry")
    begin
    end;

#pragma warning disable AA0228
    // BETFNEmailDocumentEntry, ReportID, DocumentNoAsText, SourceRecord
    [IntegrationEvent(false, false)]
    local procedure OnElsePrintDocument(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var ReportID: Integer; var DocumentNoAsText: Text; var SourceRecord: RecordRef)
    begin
    end;
#pragma warning restore AA0228

    [IntegrationEvent(false, false)]
    local procedure OnElseSendEmailDocumentEntry(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var DocumentName: Text; var EmailSubject: Text[250]; var EmailScenario: Enum "Email Scenario"; var EmailAddress: Text[250]; var SendToName: Text; var SendToAddress: Text; var ReportSelectionUsage: Enum "Report Selection Usage"; var SourceRecord: RecordRef; var DocumentNo: Code[20]; var CustomerNo: Code[20]; var FileName: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetMailData(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var DocumentName: Text; var EmailSubject: Text[250]; var EmailScenario: Enum "Email Scenario"; var EmailAddress: Text[250]; var SendToName: Text; var SendToAddress: Text; var ReportSelectionUsage: Enum "Report Selection Usage"; var SourceRecord: RecordRef; var DocumentNo: Code[20]; var CustomerNo: Code[20]; var FileName: Text[250]; var VendorNo: Code[20]; var IsVendor: Boolean; var EmailAddressForBody: Text[250]; var SourceRecordVariant: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetTestSendToAddress(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var DocumentName: Text; var EmailSubject: Text[250]; var EmailScenario: Enum System.Email."Email Scenario"; var EmailAddress: Text[250]; var SendToName: Text; var SendToAddress: Text; var ReportSelectionUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage"; var SourceRecord: RecordRef; var DocumentNo: Code[20]; var CustomerNo: Code[20]; var FileName: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetMailValues(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var DocumentName: Text; var EmailSubject: Text[250]; var EmailScenario: Enum System.Email."Email Scenario"; var EmailAddress: Text[250]; var SendToName: Text; var SendToAddress: Text; var ReportSelectionUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage"; var SourceRecord: RecordRef; var DocumentNo: Code[20]; var CustomerNo: Code[20]; var FileName: Text[250])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSendEmailDocumentEntry(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var IsHandled: Boolean)
    begin
    end;

    // Correct identifier syntax for event subscriber
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Mail Management", OnSetIsHandlingGetEmailBodyCustomer, '', false, false)]
    local procedure MailManagement_OnSetIsHandlingGetEmailBodyCustomer(var Result: Boolean)
    begin
        BETFNEmailDocumentSI.GetBodyMode(Result);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeChangeMailSendTo(var TempEmailItem: Record "Email Item" temporary; var IsFromPostedDoc: Boolean; var PostedDocNo: Code[20]; var HideDialog: Boolean; var ReportUsage: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterChangeMailSendTo(var TempEmailItem: Record "Email Item" temporary; var IsFromPostedDoc: Boolean; var PostedDocNo: Code[20]; var HideDialog: Boolean; var ReportUsage: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateAndSendEmailDocumentEntryFromDocument(SourceType: Integer; SourceSystemId: Guid; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateEmailDocumentEntryWithSourceNo(SourceNo: Code[20]; SourceType: Integer; SourceSystemId: Guid; Manual: Boolean; EntryType: Enum "BET FN Email Doc. Entry Type"; var EntryNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeNotHasStandardMethodForSendingEmailData(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var NotHasStandardMailMethod: Boolean; var IsHandled: Boolean)
    begin
    end;


}

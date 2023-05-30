/// <summary>
/// Provides functionality for Email document management.
/// 
/// Modules: [email] [document-sending]
/// </summary>
codeunit 5079207 "BET FN Email Document Mgt"
{
    // beterna SFI 06.07.18 Sortierung NAS, neue Variable MODIFY
    // beterna CLI 05.03.19 Code-Isolierung: Variable DocumentMailing_LC in Fkt. "SendEmailDocumentEntry" angepasst (COD260 -> COD5079424)
    // beterna KWE 11.07.19 - Fkt. CreateSourcePath SaaS-Switch hinzugefügt

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        GotFashionSetup: Boolean;
        CancelledByUserErr: Label 'Cancelled by user.';
        FilePathNotFoundErr: Label 'Could not find a file path.';
        EmailEmptyErr: Label 'Email address is empty.';
        EmailInvalidErr: Label 'Email address is not valid.';
        FileTypeHtmlTxt: Label 'html', Locked = true;
        TypeIsNotDefinedErr: Label 'Type %1 is not defined.', Comment = '%1: type';

    trigger OnRun()
    var
    begin
        SendEmailDocumentEntryNAS();
    end;

    procedure CreateAndSendEmailDocumentEntryFromDocument(SourceType: Integer; SourceSystemId: Guid)
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        TableCaption: Text;
        EntryNo: Integer;
        SourceNo: Code[20];
        EmailEntryExistsQst: Label 'For %1 %2 already exists an email entry.\Do you want to continue?', Comment = '%1 %2';
        SendEmailQst: Label 'Do you want to send an email for document %1 %2?\Continue?', Comment = '%1 %2';
        EmailWasSentMsg: Label 'Email was sent.';
        IsHandled: Boolean;
    begin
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

        if not Confirm(SendEmailQst, true, TableCaption, SourceNo) then
            Error(CancelledByUserErr);

        if ExistsEmailDocumentEntry(SourceType, SourceSystemId, EntryNo) then
            if not Confirm(EmailEntryExistsQst, true, TableCaption, SourceNo) then
                Error(CancelledByUserErr);

        if EntryNo = 0 then
            EntryNo := CreateEmailDocumentEntry(SourceType, SourceSystemId, true, "BET FN Email Doc. Entry Type"::Default);

        //E - Mail sofort senden
        BETFNEmailDocumentEntry.Get(EntryNo);
        SendEmailDocumentEntry(BETFNEmailDocumentEntry, false);

        Message(EmailWasSentMsg);
    end;

    /// <summary>
    /// Creates a new Email document entry.
    /// </summary>
    /// <param name="SourceType"></param>
    /// <param name="SourceSystemId"></param>
    /// <param name="Manual"></param>
    /// <returns>The entry no. of the newly created email document entry.</returns>
    procedure CreateEmailDocumentEntry(SourceType: Integer; SourceSystemId: Guid; Manual: Boolean): Integer
    begin
        exit(CreateEmailDocumentEntry(SourceType, SourceSystemId, Manual, "BET FN Email Doc. Entry Type"::Default));
    end;

    /// <summary>
    /// Creates a new Email document entry.
    /// </summary>
    /// <param name="SourceType"></param>
    /// <param name="SourceSystemId"></param>
    /// <param name="Manual"></param>
    /// <param name="EntryType"></param>
    /// <returns>The entry no. of the newly created email document entry.</returns>
    procedure CreateEmailDocumentEntry(SourceType: Integer; SourceSystemId: Guid; Manual: Boolean; EntryType: Enum "BET FN Email Doc. Entry Type"): Integer
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        EntryNo: Integer;
    begin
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
        BETFNEmailDocumentEntry.Insert(true);

        exit(BETFNEmailDocumentEntry."Entry No.");
    end;

    /// <summary>
    /// Opens the default lookup page of a email document entry
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry"></param>
    procedure OpenSourceDocuments(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    begin
        case BETFNEmailDocumentEntry."Source Type" of
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    Page.Run(0, SalesInvoiceHeader);
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    Page.Run(0, SalesCrMemoHeader);
                end;
            else
                OnElseOpenSourceDocument(BETFNEmailDocumentEntry);
        end;
    end;

    procedure ResetEmailDocumentEntryBatch(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; AskConfirm: Boolean)
    var
        FilterMustBeSetErr: Label 'Filter must be set.';
        ResetSTatusQst: Label 'Do you want to reset the status (No. of Records: %1).\Continue?', Comment = '%1';
    begin
        if BETFNEmailDocumentEntry.GetFilters() = '' then
            Error(FilterMustBeSetErr);

        if AskConfirm then
            if not Confirm(ResetSTatusQst, true, BETFNEmailDocumentEntry.Count()) then
                Error(CancelledByUserErr);

        BETFNEmailDocumentEntry.FindSet(true, false);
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
        WrongFunctionCallErr: Label 'Wrong function call.';
        SendMailsQst: Label 'Do you want to send the emails (no. of records: %1)?', Comment = '%1';
    begin
        //Gefiltert von Page
        if BETFNEmailDocumentEntry.GetFilters() = '' then
            Error(WrongFunctionCallErr);

        if AskConfirm then
            if not Confirm(SendMailsQst, true, BETFNEmailDocumentEntry.Count()) then
                Error(CancelledByUserErr);

        BETFNEmailDocumentEntry.FindSet(true, true);
        repeat
            SendEmailDocumentEntry(BETFNEmailDocumentEntry, true);
        until BETFNEmailDocumentEntry.Next() = 0;
    end;

    local procedure CheckBeforeSendEmailDocumentEntry(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; IsTestEmail: Boolean; CalledFromNAS: Boolean; var DocTypeCaption: Text; var SendToAddress: Text; var SendToName: Text; EmailSubject: Text; var ExtendedTextLine: Record "Extended Text Line"; var SourceRecord: RecordRef): Boolean
    var
        EmailAccount: Codeunit "Email Account";
    begin
        //E-Mail vorhanden
        if SendToAddress = '' then begin
            BETFNEmailDocumentEntry."Error Email Sent" := true;
            BETFNEmailDocumentEntry.Modify();
            if not CalledFromNAS then
                Error(EmailEmptyErr);
            exit(false);
        end;

        //E-Mail Valide
        if not EmailAccount.ValidateEmailAddresses(SendToAddress) then begin
            BETFNEmailDocumentEntry."Error Email Sent" := true;
            BETFNEmailDocumentEntry.Modify();
            if not CalledFromNAS then
                Error(EmailInvalidErr);
            exit(false);
        end;

        exit(true);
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
                                                                                               CustNo: Code[20]; var CustEmailAddress: Text[250]; EmailBodyText: Text) Result: Boolean
    var
        TempBodyReportSelections: Record "Report Selections" temporary;
        ReportSelections: Record "Report Selections";
        O365HTMLTemplMgt: Codeunit "O365 HTML Templ. Mgt.";
        IsHandled: Boolean;
    begin
        // analog table 77 report selection GetEmailBodyTextForCust()
        if not ReportSelections.FindEmailBodyUsageForCust(ReportUsage, CustNo, TempBodyReportSelections) then begin
            exit(false);
        end;

        case ReportSelections."Email Body Layout Type" of
            ReportSelections."Email Body Layout Type"::"Custom Report Layout":
                SaveReportAsHTML(TempBodyReportSelections."Report ID", SourceRecord, TempBodyReportSelections."Email Body Layout Code", ReportUsage, OStream);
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

    local procedure SaveReportAsHTML(ReportID: Integer; SourceRecord: RecordRef; LayoutCode: Code[20]; ReportUsage: Enum "Report Selection Usage"; OStream: OutStream)
    var
        ReportLayoutSelection: Record "Report Layout Selection";
    begin
        // analog table 77 report selection SaveReportAsHTML()
        ReportLayoutSelection.SetTempLayoutSelected(LayoutCode);
        Report.SaveAs(ReportID, '', ReportFormat::Html, OStream, SourceRecord);
        ReportLayoutSelection.SetTempLayoutSelected('');

        Commit();
    end;

    /// <summary>
    /// Sends the Email document entry.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry">The Email document entry to send.</param>
    /// <param name="CalledFromNAS">True if called from NAS, false otherwise.</param>
    local procedure SendEmailDocumentEntry(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; CalledFromNAS: Boolean)
    var
        TempEmailItem: Record "Email Item" temporary;
        ReportSelections: Record "Report Selections";
        TempReportSelections: Record "Report Selections" temporary;
        SalesHeader: Record "Sales Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        DocumentMailing: Codeunit "Document-Mailing";
        FileManagement: Codeunit "File Management";
        MailManagement: Codeunit "Mail Management";
        ReportDistributionMgt: Codeunit "Report Distribution Management";
        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
        AttachmentBlob: Codeunit "Temp Blob";
        BodyBlob: Codeunit "Temp Blob";
        SourceRecord: RecordRef;
        IsTestEmail: Boolean;
        HasAttachment: Boolean;
        CustomerNo: Code[20];
        DocumentNo: Code[20];
        EmailScenario: Enum "Email Scenario";
        ReportSelectionUsage: Enum "Report Selection Usage";
        AttachmentStream: InStream;
        BodyInStream: InStream;
        BodyOutStream: OutStream;
        OStream: OutStream;
        BodyText: Text;
        DocumentName: Text;
        SendToAddress: Text;
        SendToName: Text;
        EmailAddress: Text[250];
        EmailSubject: Text[250];
        FileName: Text[250];
        RecPackageDocNameLbl: Label 'Received Package';
        InhouseCollectionDocNameLbl: Label 'Order';
        ItemReqDocNameLbl: Label 'Order';
    begin
        BETFNEmailDocumentEntry.TestField("Email Sent", false);
        BETFNEmailDocumentEntry.TestField("Reset Email Send", false);

        GetFashionSetup();
        IsTestEmail := BETFNFashionSetup."Test Database";
        if IsTestEmail then begin
            BETFNFashionSetup.TestField("Test E-Mail Address");
            SendToAddress := BETFNFashionSetup."Test E-Mail Address";
        end;

        TempEmailItem.Init();

        case BETFNEmailDocumentEntry."Source Type" of
            Database::"Sales Header":
                begin
                    case BETFNEmailDocumentEntry."Entry Type" of
                        BETFNEmailDocumentEntry."Entry Type"::"Req.Start":
                            begin
                                ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Req.Start";

                                DocumentName := ItemReqDocNameLbl;
                                DocumentNo := SalesHeader."External Document No.";
                            end;
                        BETFNEmailDocumentEntry."Entry Type"::"Req.Fail":
                            begin
                                ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Req.Fail";

                                DocumentName := ItemReqDocNameLbl;
                                DocumentNo := SalesHeader."External Document No.";
                            end;
                        else begin
                            DocumentName := SalesHeader.TableCaption();
                            DocumentNo := SalesHeader."No.";
                        end;
                    end;

                    SalesHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(SalesHeader);

                    BETFNMultiChannelMgt.GetSendToAddressForSalesOrder(SalesHeader, CustomerNo, SendToAddress);

                    EmailSubject := DocumentMailing.GetEmailSubject(DocumentNo, DocumentName, ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::Default;
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := SalesHeader."Ship-to Name";

                    DocumentMailing.GetAttachmentFileName(FileName, DocumentNo, DocumentName, ReportSelectionUsage.AsInteger());
                end;
            Database::"Sales Invoice Header":
                begin
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"S.Invoice";
                    SalesInvoiceHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(SalesInvoiceHeader);
                    DocumentName := SalesInvoiceHeader.GetDefaultEmailDocumentName();
                    DocumentNo := SalesInvoiceHeader."No.";
                    CustomerNo := SalesInvoiceHeader."Bill-to Customer No.";
                    EmailSubject := DocumentMailing.GetEmailSubject(SalesInvoiceHeader."No.", DocumentName, ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::"Sales Invoice";
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := SalesInvoiceHeader."Bill-to Name";
                    SendToAddress := ReportSelections.GetEmailAddressForCust(SalesInvoiceHeader."Bill-to Customer No.", ReportSelectionUsage);
                    DocumentMailing.GetAttachmentFileName(FileName, SalesInvoiceHeader."No.", DocumentName, ReportSelectionUsage.AsInteger());
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"S.Cr.Memo";
                    SalesCrMemoHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(SalesCrMemoHeader);
                    DocumentName := ReportDistributionMgt.GetFullDocumentTypeText(SalesCrMemoHeader);
                    DocumentNo := SalesCrMemoHeader."No.";
                    CustomerNo := SalesCrMemoHeader."Bill-to Customer No.";
                    EmailSubject := DocumentMailing.GetEmailSubject(SalesCrMemoHeader."No.", DocumentName, ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::"Sales Credit Memo";
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := SalesCrMemoHeader."Bill-to Name";
                    SendToAddress := ReportSelections.GetEmailAddressForCust(SalesCrMemoHeader."Bill-to Customer No.", ReportSelectionUsage);
                    DocumentMailing.GetAttachmentFileName(FileName, SalesInvoiceHeader."No.", DocumentName, ReportSelectionUsage.AsInteger());
                end;
            Database::"BET FN Package Header Archive":
                begin
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Pack.Rec.";
                    BETFNPackageHeaderArchive.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(BETFNPackageHeaderArchive);

                    case BETFNEmailDocumentEntry."Entry Type" of
                        BETFNEmailDocumentEntry."Entry Type"::"Rec.Package":
                            begin
                                DocumentName := RecPackageDocNameLbl;
                            end;
                        else begin
                            DocumentName := BETFNPackageHeaderArchive.TableCaption();
                            end;
                    end;

                    DocumentNo := BETFNPackageHeaderArchive."No.";
                    BETFNPackageScanMgt.GetCustomerAndSendToAddress(BETFNPackageHeaderArchive, CustomerNo, SendToAddress);

                    EmailSubject := DocumentMailing.GetEmailSubject(BETFNPackageHeaderArchive."No.", DocumentName, ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::Default;
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := BETFNPackageHeaderArchive."Ship-to Name";

                    DocumentMailing.GetAttachmentFileName(FileName, BETFNPackageHeaderArchive."No.", DocumentName, ReportSelectionUsage.AsInteger());
                end;
            Database::"Posted Whse. Shipment Header":
                begin
                    ReportSelectionUsage := Enum::"Report Selection Usage"::"BET FN Inh.Coll.";
                    PostedWhseShipmentHeader.GetBySystemId(BETFNEmailDocumentEntry."Source SystemId");
                    SourceRecord.GetTable(PostedWhseShipmentHeader);

                    case BETFNEmailDocumentEntry."Entry Type" of
                        BETFNEmailDocumentEntry."Entry Type"::"Inh.Coll.":
                            begin
                                DocumentName := InhouseCollectionDocNameLbl;
                                DocumentNo := PostedWhseShipmentHeader."External Document No.";
                            end;
                        else begin
                            DocumentName := PostedWhseShipmentHeader.TableCaption();
                            DocumentNo := PostedWhseShipmentHeader."No.";
                        end;
                    end;

                    BETFNMultiChannelMgt.GetCustomerAndSendToAddress(PostedWhseShipmentHeader, CustomerNo, SendToAddress);

                    EmailSubject := DocumentMailing.GetEmailSubject(DocumentNo, DocumentName, ReportSelectionUsage.AsInteger());
                    EmailScenario := EmailScenario::Default;
                    EmailAddress := MailManagement.GetSenderEmailAddress(EmailScenario);
                    SendToName := PostedWhseShipmentHeader."BET FN Ship To Name";

                    DocumentMailing.GetAttachmentFileName(FileName, DocumentNo, DocumentName, ReportSelectionUsage.AsInteger());
                end;
            else
                OnElseSendEmailDocumentEntry(BETFNEmailDocumentEntry, DocumentName, EmailSubject, EmailScenario, EmailAddress, SendToName, SendToAddress, ReportSelectionUsage, SourceRecord, DocumentNo, CustomerNo, FileName);
        end;

        SourceRecord.SetRecFilter();
        case true of
            ReportSelections.IsSalesDocument(SourceRecord):
                begin
                    // Save body report as html in blob
                    TempEmailItem.Body.CreateOutStream(OStream);
                    GetEmailBodyTextForCust(OStream, ReportSelectionUsage, SourceRecord, CustomerNo, EmailAddress, BodyText);

                    // Save attachment report as pdf
                    if ReportSelections.FindEmailAttachmentUsageForCust(ReportSelectionUsage, CustomerNo, TempReportSelections) then begin
                        // Create attachment
                        TempReportSelections.GetPdfReportForCust(
                          AttachmentBlob, ReportSelectionUsage,
                          SourceRecord, CustomerNo);

                        DocumentMailing.GetAttachmentFileName(
                          FileName, DocumentNo, DocumentName, ReportSelectionUsage.AsInteger());
                        AttachmentBlob.CreateInStream(AttachmentStream);
                        TempEmailItem.AddAttachment(AttachmentStream, FileName);

                        HasAttachment := true;
                    end;
                end;
            SourceRecord.Number = Database::"BET FN Package Header Archive",
            SourceRecord.Number = Database::"Posted Whse. Shipment Header":
                begin
                    // Save body report as html in blob
                    TempEmailItem.Body.CreateOutStream(OStream);
                    GetEmailBodyTextForCust(OStream, ReportSelectionUsage, SourceRecord, CustomerNo, EmailAddress, BodyText);

                    // Save attachment report as pdf
                    if ReportSelections.FindEmailAttachmentUsageForCust(ReportSelectionUsage, CustomerNo, TempReportSelections) then begin
                        // Create attachment
                        TempReportSelections.GetPdfReportForCust(
                          AttachmentBlob, ReportSelectionUsage,
                          SourceRecord, CustomerNo);

                        DocumentMailing.GetAttachmentFileName(
                          FileName, DocumentNo, DocumentName, ReportSelectionUsage.AsInteger());
                        AttachmentBlob.CreateInStream(AttachmentStream);
                        TempEmailItem.AddAttachment(AttachmentStream, FileName);

                        HasAttachment := true;
                    end;
                end;
        end;

        // Create email
        TempEmailItem."Send to" := SendToAddress;
        TempEmailItem.Subject := EmailSubject;
        AttachmentBlob.CreateInStream(AttachmentStream);
        TempEmailItem.AddAttachment(AttachmentStream, FileName);
        TempEmailItem.Send(true, EmailScenario);

        BETFNEmailDocumentEntry.Validate("Error Email Sent", false);
        BETFNEmailDocumentEntry.Validate("Email Sent", true);
        BETFNEmailDocumentEntry.Modify();

        Commit();

        // save report
        if HasAttachment then begin
            TempReportSelections.TestField("BET FN Email Attachment Type");
            StreamBlobToExtendedDoc(BETFNEmailDocumentEntry, TempReportSelections, AttachmentBlob, FileName);
        end;

        // save body
        TempEmailItem.Body.CreateInStream(BodyInStream);
        BodyBlob.CreateOutStream(BodyOutStream);
        CopyStream(BodyOutStream, BodyInStream);
        StreamBlobToExtendedDoc(BETFNEmailDocumentEntry, TempReportSelections, BodyBlob, CreateHTMLFileName(FileName));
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

        BETFNEmailDocumentEntry.FindSet(true, true);
        repeat
            BETFNEmailDocumentEntryMOD.Get(BETFNEmailDocumentEntry."Entry No.");// Fashion beterna SFI 06.07.18 EmailDocumentEntryMOD_LT statt EmailDocumentEntry_LT darauffolgend
            SendEmailDocumentEntry(BETFNEmailDocumentEntryMOD, true);
        until BETFNEmailDocumentEntry.Next() = 0;
    end;

    /// <summary>
    /// Saves the Pdf via External Document Storage Interface.
    /// </summary>
    /// <param name="BETFNEmailDocumentEntry">The Email document entry.</param>
    /// <param name="ReportID">The id of the report to save.</param>
    /// <param name="TempBlob">The blob that contains the printed report.</param>
    local procedure StreamBlobToExtendedDoc(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; TempReportSelections: Record "Report Selections" temporary; TempBlob: Codeunit "Temp Blob"; FileName: Text[250])
    var
        ReportSelection: Record "Report Selections";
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

    [IntegrationEvent(false, false)]
    local procedure OnElseCheckSendEmailNecessary(SourceType: Integer; SourceSystemId: Guid; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseGetSourceRecord(SourceType: Integer; SourceSystemId: Guid; var TableCaption: Text; var SourceNo: Code[20]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseOpenSourceDocument(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry")
    begin
    end;

    // BETFNEmailDocumentEntry, ReportID, DocumentNoAsText, SourceRecord
    [IntegrationEvent(false, false)]
    local procedure OnElsePrintDocument(BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var ReportID: Integer; var DocumentNoAsText: Text; var SourceRecord: RecordRef)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseSendEmailDocumentEntry(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; var DocumentName: Text; var EmailSubject: Text[250]; var EmailScenario: Enum "Email Scenario"; var EmailAddress: Text[250]; var SendToName: Text; var SendToAddress: Text; var ReportSelectionUsage: Enum "Report Selection Usage"; var SourceRecord: RecordRef; var DocumentNo: Code[20]; var CustomerNo: Code[20]; var FileName: Text[250])
    begin
    end;
}
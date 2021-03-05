/// <summary>
/// [e-mail]
/// Modules: 
/// </summary>
codeunit 5079207 "BET FN Email Document Mgt"
{
    // beterna SFI 06.07.18 Sortierung NAS, neue Variable MODIFY
    // beterna CLI 05.03.19 Code-Isolierung: Variable DocumentMailing_LC in Fkt. "SendEMailDocumentEntry" angepasst (COD260 -> COD5079424)
    // beterna KWE 11.07.19 - Fkt. CreateSourcePath SaaS-Switch hinzugefügt


    trigger OnRun()
    begin
        SendEMailDocumentEntryNAS();
    end;

    [EventSubscriber(ObjectType::Table, 112, 'OnAfterInsertEvent', '', false, false)]
    local procedure InsertEMailDocumentFromSalesInvHeader(var Rec: Record "Sales Invoice Header"; RunTrigger: Boolean)
    begin
        //Trigger
        if Rec.IsTemporary() then
            exit;

        CreateEMailDocumentEntry(Database::"Sales Invoice Header", 0, Rec."No.", false);
    end;

    [EventSubscriber(ObjectType::Table, 114, 'OnAfterInsertEvent', '', false, false)]
    local procedure InsertEMailDocumentFromSalesCrMemoHeader(var Rec: Record "Sales Cr.Memo Header"; RunTrigger: Boolean)
    begin
        //Trigger
        if Rec.IsTemporary() then
            exit;

        CreateEMailDocumentEntry(Database::"Sales Cr.Memo Header", 0, Rec."No.", false);
    end;

    local procedure CreateEMailDocumentEntry(SourceType_P: Integer; SourceSubType_P: Integer; SourceNo_P: Code[20]; Manual_P: Boolean): Integer
    var
        EMailDocumentEntry_LT: Record "BET FN Email Document Entry";
    begin
        //direkter Aufruf C 80 mit manual = false
        if SourceType_P = 0 then
            exit;

        if SourceNo_P = '' then
            exit;

        //Prüfung ob E-Mail Versand notwendig
        if not Manual_P then begin
            if not CheckSendEMailNecessary(SourceType_P, SourceSubType_P, SourceNo_P) then
                exit;
        end;

        EMailDocumentEntry_LT.Init();
        EMailDocumentEntry_LT."Entry No." := 0;
        EMailDocumentEntry_LT.Insert(true);

        EMailDocumentEntry_LT."Source Type" := SourceType_P;
        EMailDocumentEntry_LT."Source Subtype" := SourceSubType_P;
        EMailDocumentEntry_LT."Source No." := SourceNo_P;
        EMailDocumentEntry_LT."Created Entry Manual" := Manual_P;
        EMailDocumentEntry_LT.Modify();

        exit(EMailDocumentEntry_LT."Entry No.");
    end;

    [Scope('OnPrem')]
    procedure CreateAndSendEMailDocumentEntryFromDocument(SourceType_P: Integer; SourceSubType_P: Integer; SourceNo_P: Code[20])
    var
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        EMailDocumentEntry_LT: Record "BET FN Email Document Entry";
        TableCaption_L: Text;
        EntryNo_L: Integer;
        TypeIsNotDefinedErr: Label 'Type %1 is not defined.', Comment = '%1';
        EmailEntryExistsQst: Label 'For %1 %2 exists an E-Mail Entry.\Still Continue?', Comment = '%1 %2';
        CancelledByUserErr: Label 'Cancelled by User.';
        SendEmailQst: Label 'Do you want send E-Mail for Document  %1 %2?\Continue?', Comment = '%1 %2';
        EmailWasSentMsg: Label 'E - Mail was sent.';
    begin
        //Aufruf aus Beleg (geb. Gutschrift / geb. Rechnung)
        //Posten Erzeugen
        //Posten vorhanden
        //Posten sofort senden
        case SourceType_P of
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader_LT.Get(SourceNo_P);
                    TableCaption_L := SalesInvoiceHeader_LT.TableCaption();
                end;

            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader_LT.Get(SourceNo_P);
                    TableCaption_L := SalesCrMemoHeader_LT.TableCaption();
                end;
            else
                Error(TypeIsNotDefinedErr, SourceType_P);
        end;

        if not Confirm(SendEmailQst, true, TableCaption_L, SourceNo_P) then
            Error(CancelledByUserErr);

        if ExistsEMailDocumentEntry(SourceType_P, SourceSubType_P, SourceNo_P, EntryNo_L) then
            if not Confirm(EmailEntryExistsQst, true, TableCaption_L, SourceNo_P) then
                Error(CancelledByUserErr);

        if EntryNo_L = 0 then
            EntryNo_L := CreateEMailDocumentEntry(SourceType_P, SourceSubType_P, SourceNo_P, true);

        //E - Mail sofort senden
        EMailDocumentEntry_LT.Get(EntryNo_L);
        SendEMailDocumentEntry(EMailDocumentEntry_LT, false);

        Message(EmailWasSentMsg);
    end;

    local procedure ExistsEMailDocumentEntry(SourceType_P: Integer; SourceSubType_P: Integer; SourceNo_P: Code[20]; var EntryNo_P: Integer): Boolean
    var
        EMailDocumentEntry_LT: Record "BET FN Email Document Entry";
    begin
        //bei manuellen erzeugen des Posten (vom Beleg aus)
        EMailDocumentEntry_LT.Reset();
        EMailDocumentEntry_LT.SetCurrentKey("Source No.", "Source Type", "Source Subtype");
        EMailDocumentEntry_LT.SetRange("Source Type", SourceType_P);
        EMailDocumentEntry_LT.SetRange("Source Subtype", SourceSubType_P);
        EMailDocumentEntry_LT.SetRange("Source No.", SourceNo_P);
        EMailDocumentEntry_LT.SetRange("E-Mail Sent", false);
        EMailDocumentEntry_LT.SetRange("Reset E-Mail Send", false);
        if EMailDocumentEntry_LT.FindFirst() then begin
            EntryNo_P := EMailDocumentEntry_LT."Entry No.";
            exit(true);
        end;

        EntryNo_P := 0;
        exit(false);
    end;

    [Scope('OnPrem')]
    procedure ResetEMailDocumentEntryBatch(var EMailDocumentEntry_PT: Record "BET FN Email Document Entry"; AskConfirm_P: Boolean)
    var
        FilterMustBeSetErr: Label 'Filter muss mit gegeben werden.';
        ResetSTatusQst: Label 'Do you want to Reset the Status (No. of Records: %1).\Continue?', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by User.';
    begin
        if EMailDocumentEntry_PT.GetFilters() = '' then
            Error(FilterMustBeSetErr);

        if AskConfirm_P then begin
            if not Confirm(ResetSTatusQst, true, EMailDocumentEntry_PT.Count()) then
                Error(CancelledByUserErr);
        end;

        EMailDocumentEntry_PT.FindSet(true, false);
        repeat
            EMailDocumentEntry_PT.TestField("E-Mail Sent", false);
            ResetEMailDocumentEntry(EMailDocumentEntry_PT);
        until EMailDocumentEntry_PT.Next() = 0;
    end;

    local procedure ResetEMailDocumentEntry(var EMailDocumentEntry_PT: Record "BET FN Email Document Entry")
    begin
        EMailDocumentEntry_PT.TestField("Entry No.");
        EMailDocumentEntry_PT.Validate("Reset E-Mail Send", not EMailDocumentEntry_PT."Reset E-Mail Send");
        EMailDocumentEntry_PT.Modify();
    end;

    local procedure SendEMailDocumentEntryNAS()
    var
        EMailDocumentEntry_LT: Record "BET FN Email Document Entry";
        EMailDocumentEntryMOD_LT: Record "BET FN Email Document Entry";
    begin
        EMailDocumentEntry_LT.Reset();
        EMailDocumentEntry_LT.SetCurrentKey("E-Mail Sent", "Reset E-Mail Send", "Error E-Mail Send");
        EMailDocumentEntry_LT.SetRange("E-Mail Sent", false);
        EMailDocumentEntry_LT.SetRange("Reset E-Mail Send", false);
        EMailDocumentEntry_LT.SetRange("Error E-Mail Send", false);
        if EMailDocumentEntry_LT.IsEmpty() then
            exit;

        EMailDocumentEntry_LT.FindSet(true, true);
        repeat
            EMailDocumentEntryMOD_LT.Get(EMailDocumentEntry_LT."Entry No.");// Fashion beterna SFI 06.07.18 EMailDocumentEntryMOD_LT statt EMailDocumentEntry_LT darauffolgend
            SendEMailDocumentEntry(EMailDocumentEntryMOD_LT, true);
        until EMailDocumentEntry_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SendEMailDocumentEntryBatch(var EMailDocumentEntry_PT: Record "BET FN Email Document Entry"; AskConfirm_P: Boolean)
    var
        WrongFunctionCallErr: Label 'Funktion wurde falsch aufgerufen.';
        SendMailsQst: Label 'Do you want the E-Mails (No. of Records: %1)?\Continue?', Comment = '%1';
        CancelledByUserErr: Label 'Cancelled by User.';
    begin
        //Gefiltert von Page
        if EMailDocumentEntry_PT.GetFilters() = '' then
            Error(WrongFunctionCallErr);

        if AskConfirm_P then begin
            if not Confirm(SendMailsQst, true, EMailDocumentEntry_PT.Count()) then
                Error(CancelledByUserErr);
        end;

        EMailDocumentEntry_PT.FindSet(true, true);
        repeat
            SendEMailDocumentEntry(EMailDocumentEntry_PT, true);
        until EMailDocumentEntry_PT.Next() = 0;
    end;

    local procedure SendEMailDocumentEntry(var EMailDocumentEntry_PT: Record "BET FN Email Document Entry"; CallFromNAS_P: Boolean)
    var
        ExtendedTextLine_LT: Record "Extended Text Line";
        DocumentMailing_LC: Codeunit "BET FN Document Mailing Funcs";
        DocTypeCaption_L: Text;
        SendToAddress_L: Text;
        SendToName_L: Text;
        ServerAttachmentFilePath_L: Text;
    begin
        EMailDocumentEntry_PT.TestField("E-Mail Sent", false);
        EMailDocumentEntry_PT.TestField("Reset E-Mail Send", false);

        if CheckBeforSendEMailDocumentEntry(EMailDocumentEntry_PT, CallFromNAS_P,
                                            DocTypeCaption_L,
                                            SendToAddress_L,
                                            SendToName_L,
                                            ServerAttachmentFilePath_L,
                                            ExtendedTextLine_LT
                                            )
        then begin
            Clear(DocumentMailing_LC);
            DocumentMailing_LC.SendAttachmentWithBodyWithExtendedText_FN(EMailDocumentEntry_PT."Source No.",
                                                                         EMailDocumentEntry_PT."Source Type",
                                                                         EMailDocumentEntry_PT."Source Subtype",
                                                                         DocTypeCaption_L,
                                                                         SendToAddress_L,
                                                                         SendToName_L,
                                                                         ServerAttachmentFilePath_L,
                                                                         ExtendedTextLine_LT
                                                                         );
            EMailDocumentEntry_PT.Validate("Error E-Mail Send", false);
            EMailDocumentEntry_PT.Validate("E-Mail Sent", true);
            EMailDocumentEntry_PT.Modify();
        end;
    end;

    local procedure CheckBeforSendEMailDocumentEntry(var EMailDocumentEntry_PT: Record "BET FN Email Document Entry"; CallFromNAS_P: Boolean; var DocTypeCaption_P: Text; var SendToAddress_P: Text; var SendToName_P: Text; var ServerAttachmentFilePath_P: Text; var ExtendedTextLine_PT: Record "Extended Text Line"): Boolean
    var
        Check_L: Boolean;
        TypeNotDefinedErr: Label 'Typ %1 nicht definiert.', Comment = '%1';
    begin
        case EMailDocumentEntry_PT."Source Type" of
            //Geb. Rechnung
            Database::"Sales Invoice Header":
                Check_L := CheckSetupPostedInvoice(EMailDocumentEntry_PT, CallFromNAS_P,
                                                   DocTypeCaption_P,
                                                   SendToAddress_P,
                                                   SendToName_P,
                                                   ServerAttachmentFilePath_P,
                                                   ExtendedTextLine_PT
                                                   );

            //Geb. Gutschrift
            Database::"Sales Cr.Memo Header":
                Check_L := CheckSetupPostedCreditMemo(EMailDocumentEntry_PT, CallFromNAS_P,
                                                      DocTypeCaption_P,
                                                      SendToAddress_P,
                                                      SendToName_P,
                                                      ServerAttachmentFilePath_P,
                                                      ExtendedTextLine_PT
                                                      );

            else
                Error(TypeNotDefinedErr, EMailDocumentEntry_PT."Source Type");
        end;
        exit(Check_L);
    end;

    local procedure CheckSetupPostedInvoice(var EMailDocumentEntry_PT: Record "BET FN Email Document Entry"; CallFromNAS_P: Boolean; var DocTypeCaption_P: Text; var SendToAddress_P: Text; var SendToName_P: Text; var ServerAttachmentFilePath_P: Text; var ExtendedTextLine_PT: Record "Extended Text Line"): Boolean
    var
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ReportID_L: Integer;
        StandardTextCode_L: Code[20];
        Language_L: Code[10];
        EmailEmptyErr: Label 'E-Mail Address is empty.';
        EmailInvalidErr: Label 'E-Mail Address is not valid.';
        FilePathNotFoundErr: Label 'Did not found an File Path.';
        InvoiceLbl: Label 'Invoice: ';
    begin
        Clear(SendToAddress_P);
        Clear(ServerAttachmentFilePath_P);
        Clear(ExtendedTextLine_PT);
        Clear(DocTypeCaption_P);
        Clear(SendToName_P);

        FashionSetup_LT.Get();

        SalesInvoiceHeader_LT.Get(EMailDocumentEntry_PT."Source No.");
        SalesInvoiceHeader_LT.SetRecFilter();

        SendToAddress_P := GetToAddress(18, SalesInvoiceHeader_LT."Bill-to Customer No.");
        DocTypeCaption_P := InvoiceLbl;
        SendToName_P := SalesInvoiceHeader_LT."Bill-to Name";
        ReportID_L := Report::"BET FN Sales Invoice Fashion";
        StandardTextCode_L := FashionSetup_LT."Standard Text E-Mail SalesInv.";
        Language_L := SalesInvoiceHeader_LT."Language Code";

        //E-Mail vorhanden
        if SendToAddress_P = '' then begin
            EMailDocumentEntry_PT."Error E-Mail Send" := true;
            EMailDocumentEntry_PT.Modify();
            if not CallFromNAS_P then
                Error(EmailEmptyErr);
            exit(false);
        end;

        //E-Mail Valide
        if not CheckValidEmailAddresses(SendToAddress_P) then begin
            EMailDocumentEntry_PT."Error E-Mail Send" := true;
            EMailDocumentEntry_PT.Modify();
            if not CallFromNAS_P then
                Error(EmailInvalidErr);
            exit(false);
        end;

        //Pfad holen (aus Einrichtung oder TMP)
        ServerAttachmentFilePath_P := GetFilePath(ReportID_L, SalesInvoiceHeader_LT."No.");
        if ServerAttachmentFilePath_P = '' then begin
            EMailDocumentEntry_PT."Error E-Mail Send" := true;
            EMailDocumentEntry_PT.Modify();
            if not CallFromNAS_P then
                Error(FilePathNotFoundErr);
            exit(false);
        end;

        if not Report.SaveAsPdf(ReportID_L, ServerAttachmentFilePath_P, SalesInvoiceHeader_LT) then begin
            if not CallFromNAS_P then
                Error(ServerAttachmentFilePath_P);
            exit(false);
        end;

        //Textkonserve filtern
        if StandardTextCode_L <> '' then
            SetFilterExtendedTextLines(ExtendedTextLine_PT, StandardTextCode_L, Language_L);

        exit(true);
    end;

    local procedure CheckSetupPostedCreditMemo(var EMailDocumentEntry_PT: Record "BET FN Email Document Entry"; CallFromNAS_P: Boolean; var DocTypeCaption_P: Text; var SendToAddress_P: Text; var SendToName_P: Text; var ServerAttachmentFilePath_P: Text; var ExtendedTextLine_PT: Record "Extended Text Line"): Boolean
    var
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ReportID_L: Integer;
        StandardTextCode_L: Code[20];
        Language_L: Code[10];
        CreditMemoLbl: Label 'Cr.Memo: ';
        EmailIsEmptyErr: Label 'E-Mail Address is empty.';
        EmailNotValidErr: Label 'E-Mail Address is not valid.';
        FilepathNotFoundErr: Label 'Did not found an File Path.';
    begin
        Clear(SendToAddress_P);
        Clear(ServerAttachmentFilePath_P);
        Clear(ExtendedTextLine_PT);
        Clear(DocTypeCaption_P);
        Clear(SendToName_P);

        FashionSetup_LT.Get();

        SalesCrMemoHeader_LT.Get(EMailDocumentEntry_PT."Source No.");
        SalesCrMemoHeader_LT.SetRecFilter();

        SendToAddress_P := GetToAddress(18, SalesCrMemoHeader_LT."Bill-to Customer No.");
        DocTypeCaption_P := CreditMemoLbl;
        SendToName_P := SalesCrMemoHeader_LT."Bill-to Name";
        ReportID_L := Report::"BET FN Sales Credit Memo FN";
        StandardTextCode_L := FashionSetup_LT."Standard Text E-Mail SalesCrMe";
        Language_L := SalesCrMemoHeader_LT."Language Code";

        //E-Mail vorhanden
        if SendToAddress_P = '' then begin
            EMailDocumentEntry_PT."Error E-Mail Send" := true;
            EMailDocumentEntry_PT.Modify();
            if not CallFromNAS_P then
                Error(EmailIsEmptyErr);
            exit(false);
        end;

        //E-Mail Valide
        if not CheckValidEmailAddresses(SendToAddress_P) then begin
            EMailDocumentEntry_PT."Error E-Mail Send" := true;
            EMailDocumentEntry_PT.Modify();
            if not CallFromNAS_P then
                Error(EmailNotValidErr);
            exit(false);
        end;

        //Pfad holen (aus Einrichtung oder TMP)
        ServerAttachmentFilePath_P := GetFilePath(ReportID_L, SalesCrMemoHeader_LT."No.");
        if ServerAttachmentFilePath_P = '' then begin
            EMailDocumentEntry_PT."Error E-Mail Send" := true;
            EMailDocumentEntry_PT.Modify();
            if not CallFromNAS_P then
                Error(FilepathNotFoundErr);
            exit(false);
        end;

        if not Report.SaveAsPdf(ReportID_L, ServerAttachmentFilePath_P, SalesCrMemoHeader_LT) then begin
            if not CallFromNAS_P then
                Error(ServerAttachmentFilePath_P);
            exit(false);
        end;

        //Textkonserve filtern
        if StandardTextCode_L <> '' then
            SetFilterExtendedTextLines(ExtendedTextLine_PT, StandardTextCode_L, Language_L);

        exit(true);
    end;

    local procedure CheckSendEMailNecessary(SourceType_P: Integer; SourceSubType_P: Integer; SourceNo_P: Code[20]): Boolean
    var
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        Customer_LT: Record Customer;
    begin
        //Prüfung ob e-Mail versand notwendig -->Stammdatentabelle am Kunden muss noch hinterlegt werden
        //Aktuell nur Customer
        case SourceType_P of
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader_LT.Get(SourceNo_P);
                    Customer_LT.Get(SalesInvoiceHeader_LT."Bill-to Customer No.");
                    if not SendEMailToCustomer(Customer_LT, 0) then
                        exit(false);
                    exit(true);
                end;

            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader_LT.Get(SourceNo_P);
                    Customer_LT.Get(SalesCrMemoHeader_LT."Bill-to Customer No.");
                    if not SendEMailToCustomer(Customer_LT, 1) then
                        exit(false);
                    exit(true);
                end;
            else
                exit(false);
        end;


        exit(false);
    end;

    local procedure SendEMailToCustomer(Customer_PT: Record Customer; Type_P: Option Invoice,"Cr.Memo"): Boolean
    var
        TypeofSendDocument_LT: Record "BET FN Type Of Send Document";
    begin
        case Type_P of
            Type_P::Invoice:
                begin
                    if Customer_PT."BET FN Type Of Send Invoice" = '' then
                        exit(false);

                    if not TypeofSendDocument_LT.Get(Customer_PT."BET FN Type Of Send Invoice") then
                        exit(false);

                end;

            Type_P::"Cr.Memo":
                begin
                    if Customer_PT."BET FN Type Of Send Cr Memo" = '' then
                        exit(false);

                    if not TypeofSendDocument_LT.Get(Customer_PT."BET FN Type Of Send Cr Memo") then
                        exit(false);
                end;
        end;

        if not TypeofSendDocument_LT."E-Mail" then
            exit(false);

        exit(true);
    end;

    local procedure GetToAddress(SourceType_P: Integer; SourceNo_P: Code[20]): Text
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Customer_LT: Record Customer;
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Test Database" then begin
            exit(FashionSetup_LT."Test E-Mail Address");
        end;

        case SourceType_P of
            Database::Customer:
                begin
                    Customer_LT.Get(SourceNo_P);
                    exit(Customer_LT."E-Mail");
                end;
        end;

        exit('');
    end;

    local procedure CheckValidEmailAddresses(Recipients: Text): Boolean
    var
        TmpRecipients: Text;
    begin
        TmpRecipients := Recipients;
        while StrPos(TmpRecipients, ';') > 1 do begin
            if not CheckValidEmailAddress(CopyStr(TmpRecipients, 1, StrPos(TmpRecipients, ';') - 1)) then
                exit(false);
            TmpRecipients := CopyStr(TmpRecipients, StrPos(TmpRecipients, ';') + 1);
        end;
        if not CheckValidEmailAddress(TmpRecipients) then
            exit(false);

        exit(true);
    end;

    local procedure CheckValidEmailAddress(EmailAddress: Text): Boolean
    var
        i: Integer;
        NoOfAtSigns: Integer;
    begin
        if (EmailAddress[1] = '@') or (EmailAddress[StrLen(EmailAddress)] = '@') then
            exit(false);

        for i := 1 to StrLen(EmailAddress) do begin
            if EmailAddress[i] = '@' then
                NoOfAtSigns := NoOfAtSigns + 1
            else
                if EmailAddress[i] = ' ' then
                    exit(false);
        end;

        if NoOfAtSigns <> 1 then
            exit(false);

        exit(true);
    end;

    local procedure GetFilePath(ReportID_P: Integer; DocumentNo_P: Code[20]): Text
    var
        ReportPDFPathStorage_LT: Record "BET FN Report PDF Path Storage";
        FileManagement_LC: Codeunit "File Management";
        ServerAttachmentFilePath_L: Text;
        FileName_L: Text;
        FilenameTxt: Label '%1.pdf', Comment = '%1';
    begin
        Clear(ServerAttachmentFilePath_L);
        if ReportPDFPathStorage_LT.Get(ReportID_P) and (ReportPDFPathStorage_LT."Storage Mask" <> '')
        then begin
            CreateSourcePath(ReportPDFPathStorage_LT."Storage Mask");

            if ReportPDFPathStorage_LT."Filename Mask" <> '' then begin
                FileName_L := StrSubstNo(ReportPDFPathStorage_LT."Filename Mask", DocumentNo_P);
            end;

            if FileName_L = '' then begin
                FileName_L := StrSubstNo(FilenameTxt, DocumentNo_P);
            end;

            ServerAttachmentFilePath_L := ReportPDFPathStorage_LT."Storage Mask" + FileName_L;
        end;

        //Wenn keine Eirichtung vorhanden, dannn tmp erstellen
        if ServerAttachmentFilePath_L = '' then
            ServerAttachmentFilePath_L := FileManagement_LC.ServerTempFileName('pdf');
        exit(ServerAttachmentFilePath_L);
    end;

    local procedure CreateSourcePath(Path_P: Text)
    var
        EnvironmentInformation_LC: Codeunit "Environment Information";
        FileManagement_LC: Codeunit "File Management";
    begin
        //Errichte gewünschten Pfad
        if CopyStr(Path_P, StrLen(Path_P), 1) = '\' then
            Path_P := CopyStr(Path_P, 1, StrLen(Path_P) - 1);

        if not EnvironmentInformation_LC.IsSaas() then begin
            if not FileManagement_LC.ServerDirectoryExists(Path_P) then
                FileManagement_LC.ServerCreateDirectory(Path_P);
        end
    end;

    [Scope('OnPrem')]
    procedure SetFilterExtendedTextLines(var ExtendedTextLine_PT: Record "Extended Text Line"; ExtTextNo_P: Code[20]; LanguageCode_P: Code[20])
    begin
        ExtendedTextLine_PT.Reset();
        ExtendedTextLine_PT.SetRange("Table Name", ExtendedTextLine_PT."Table Name"::"Standard Text");
        ExtendedTextLine_PT.SetRange("No.", ExtTextNo_P);
        ExtendedTextLine_PT.SetRange("Language Code", GetLanguageForTextCodes(LanguageCode_P));
        if ExtendedTextLine_PT.IsEmpty() then begin
            ExtendedTextLine_PT.SetRange("Language Code", '');
        end;
    end;

    [Scope('OnPrem')]
    procedure GetLanguageForTextCodes(Language_P: Code[10]): Code[10]
    begin
        if Language_P = '' then
            exit('DEU');

        exit(Language_P);
    end;

    [EventSubscriber(ObjectType::Table, 112, 'OnAfterInsertEvent', '', false, false)]
    local procedure SetToPrintOnSalesInvoiceHeader(var Rec: Record "Sales Invoice Header"; RunTrigger: Boolean)
    begin
        //Trigger
        Rec."BET FN To Print" := CheckToPrintDocument(Rec."Bill-to Customer No.", 0);
        Rec.Modify();
    end;

    [EventSubscriber(ObjectType::Table, 114, 'OnAfterInsertEvent', '', false, false)]
    local procedure SetToPrintOnSalesCrMemoHeader(var Rec: Record "Sales Cr.Memo Header"; RunTrigger: Boolean)
    begin
        //Trigger
        Rec."BET FN To Print" := CheckToPrintDocument(Rec."Bill-to Customer No.", 1);
        Rec.Modify();
    end;

    [Scope('OnPrem')]
    procedure CheckToPrintDocument(CustomerNo_P: Code[20]; Type_P: Option Invoice,"Cr.Memo"): Boolean
    var
        TypeofSendDocument_LT: Record "BET FN Type Of Send Document";
        Customer_LT: Record Customer;
    begin
        if not Customer_LT.Get(CustomerNo_P) then
            exit(false);

        case Type_P of
            Type_P::Invoice:
                begin
                    if Customer_LT."BET FN Type Of Send Invoice" = '' then
                        exit(true); //wenn nichts drin steht, dann immer Drucken!!!s

                    if not TypeofSendDocument_LT.Get(Customer_LT."BET FN Type Of Send Invoice") then
                        exit(false);
                end;

            Type_P::"Cr.Memo":
                begin
                    if Customer_LT."BET FN Type Of Send Cr Memo" = '' then
                        exit(true); //wenn nichts drin steht, dann immer Drucken!!!s

                    if not TypeofSendDocument_LT.Get(Customer_LT."BET FN Type Of Send Cr Memo") then
                        exit(false);
                end;
        end;

        if not TypeofSendDocument_LT.Letter then
            exit(false);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckDocumentInPackage(CustomerNo_P: Code[20]; Type_P: Option Invoice,"Cr.Memo"): Boolean
    var
        TypeofSendDocument_LT: Record "BET FN Type Of Send Document";
        Customer_LT: Record Customer;
    begin
        if not Customer_LT.Get(CustomerNo_P) then
            exit(false);

        case Type_P of
            Type_P::Invoice:
                begin
                    if Customer_LT."BET FN Type Of Send Invoice" = '' then
                        exit(false);

                    if not TypeofSendDocument_LT.Get(Customer_LT."BET FN Type Of Send Invoice") then
                        exit(false);
                end;

            Type_P::"Cr.Memo":
                begin
                    if Customer_LT."BET FN Type Of Send Cr Memo" = '' then
                        exit(false);

                    if not TypeofSendDocument_LT.Get(Customer_LT."BET FN Type Of Send Cr Memo") then
                        exit(false);
                end;
        end;

        if not TypeofSendDocument_LT."In Package" then
            exit(false);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckDocumentWithEDI(CustomerNo_P: Code[20]; Type_P: Option Invoice,"Cr.Memo"): Boolean
    var
        TypeofSendDocument_LT: Record "BET FN Type Of Send Document";
        Customer_LT: Record Customer;
    begin
        if not Customer_LT.Get(CustomerNo_P) then
            exit(false);

        case Type_P of
            Type_P::Invoice:
                begin
                    if Customer_LT."BET FN Type Of Send Invoice" = '' then
                        exit(false); //wenn nichts drin steht, dann immer Drucken!!!s

                    if not TypeofSendDocument_LT.Get(Customer_LT."BET FN Type Of Send Invoice") then
                        exit(false);
                end;

            Type_P::"Cr.Memo":
                begin
                    if Customer_LT."BET FN Type Of Send Cr Memo" = '' then
                        exit(false);

                    if not TypeofSendDocument_LT.Get(Customer_LT."BET FN Type Of Send Cr Memo") then
                        exit(false);
                end;
        end;

        if not TypeofSendDocument_LT.EDI then
            exit(false);

        exit(true);
    end;
}


/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407709 "BET FN EDI Partner Mgt"
{
    // BEDAV BL 10.03.2016 : Get() Funktionen für Konvertierungstabellen im EDI Partner eingefügt
    // BEDAV BL 06.04.2016 : GetEDIPartnerOrderTypeFromINOrderType, Anpassungen f. "IN ORDERS"
    // BEDAV BL 08.04.2016 : CopyEDIPartner - Umschlüsselungen und Auftragsarten mit kopieren
    // BEDAV BL 27.05.2016 : CopyEDIPartner angepasst an gelöschte Tabelle "EDI Partner OUT PRICAT Setup"
    // beterna BL 30.07.2018 : #1019 CheckEDIPartnerAdHocImport / CheckEDIPartnerBlocked - Feldverwendung angepasst


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetEDIPartnerSeason(EDIPartnerCode_P: Code[10]; SeasonCodeInternal_P: Code[10]): Text[30]
    var
        EDIPartnerSeasonConversion_LT: Record "BET FN EDI Partner Season Conv";
    begin
        //BEDAV BL 10.03.2016
        if EDIPartnerSeasonConversion_LT.Get(EDIPartnerCode_P, SeasonCodeInternal_P) then
            exit(EDIPartnerSeasonConversion_LT."EDI Partner Season Code");

        exit('');
    end;

    [Scope('OnPrem')]
    procedure GetEDIPartnerProductGroup(EDIPartnerCode_P: Code[10]; ItemNo_P: Code[20]): Text[30]
    var
        EDIPartnerProductGroupConv_LT: Record "BET FN EDI Ptnr Prod Gr Conv";
        Item_LT: Record Item;
    begin
        //BEDAV BL 10.03.2016
        if EDIPartnerProductGroupConv_LT.Get(EDIPartnerCode_P, EDIPartnerProductGroupConv_LT."Allocation Type"::Item, ItemNo_P) then
            exit(EDIPartnerProductGroupConv_LT."EDI Partner Product Group");

        if not Item_LT.Get(ItemNo_P) then
            exit('');

        if EDIPartnerProductGroupConv_LT.Get(EDIPartnerCode_P, EDIPartnerProductGroupConv_LT."Allocation Type"::"Item Category", Item_LT."Item Category Code") then
            exit(EDIPartnerProductGroupConv_LT."EDI Partner Product Group");

        if EDIPartnerProductGroupConv_LT.Get(EDIPartnerCode_P, EDIPartnerProductGroupConv_LT."Allocation Type"::"Main Waregroup", Item_LT."BET FN Main Waregroup") then
            exit(EDIPartnerProductGroupConv_LT."EDI Partner Product Group");

        if EDIPartnerProductGroupConv_LT.Get(EDIPartnerCode_P, EDIPartnerProductGroupConv_LT."Allocation Type"::Division, Item_LT."BET FN Division") then
            exit(EDIPartnerProductGroupConv_LT."EDI Partner Product Group");

        if EDIPartnerProductGroupConv_LT.Get(EDIPartnerCode_P, EDIPartnerProductGroupConv_LT."Allocation Type"::"All Items", '') then
            exit(EDIPartnerProductGroupConv_LT."EDI Partner Product Group");

        exit('');
    end;

    [Scope('OnPrem')]
    procedure GetEDIPartnerItemHierarchy(EDIPartnerCode_P: Code[10]; ItemNo_P: Code[20]): Text[30]
    var
        EDIPartnerItemHirarchyConv_LT: Record "BET FN EDI Ptnr ItemHrchy Conv";
        Item_LT: Record Item;
    begin
        //BEDAV BL 10.03.2016
        if EDIPartnerItemHirarchyConv_LT.Get(EDIPartnerCode_P, EDIPartnerItemHirarchyConv_LT."Allocation Type"::Item, ItemNo_P) then
            exit(EDIPartnerItemHirarchyConv_LT."EDI Partner Waregroup");

        if not Item_LT.Get(ItemNo_P) then
            exit('');

        if EDIPartnerItemHirarchyConv_LT.Get(EDIPartnerCode_P, EDIPartnerItemHirarchyConv_LT."Allocation Type"::"Item Category", Item_LT."Item Category Code") then
            exit(EDIPartnerItemHirarchyConv_LT."EDI Partner Waregroup");

        if EDIPartnerItemHirarchyConv_LT.Get(EDIPartnerCode_P, EDIPartnerItemHirarchyConv_LT."Allocation Type"::"Main Waregroup", Item_LT."BET FN Main Waregroup") then
            exit(EDIPartnerItemHirarchyConv_LT."EDI Partner Waregroup");

        if EDIPartnerItemHirarchyConv_LT.Get(EDIPartnerCode_P, EDIPartnerItemHirarchyConv_LT."Allocation Type"::Division, Item_LT."BET FN Division") then
            exit(EDIPartnerItemHirarchyConv_LT."EDI Partner Waregroup");

        if EDIPartnerItemHirarchyConv_LT.Get(EDIPartnerCode_P, EDIPartnerItemHirarchyConv_LT."Allocation Type"::"All Items", '') then
            exit(EDIPartnerItemHirarchyConv_LT."EDI Partner Waregroup");

        exit('');
    end;

    [Scope('OnPrem')]
    procedure GetEDIPartnerOrderTypeFromINOrderType(EDIPartnerCode_P: Code[10]; INORDERSOrderType_P: Code[10]; OrderDate_P: Date; ShipmentDate_P: Date; var TransferCustomer_P: Boolean; var NoSalesOrderRelease_P: Boolean): Code[10]
    var
        EDIPartnerINORDERTypes_LT: Record "BET FN EDI Partner IN Ord Typ";
        EDIPartner_LT: Record "BET FN EDI Partner";
    begin
        //BEDAV BL 06.04.2016 (aus Huber angepasst)

        if not EDIPartner_LT.Get(EDIPartnerCode_P) then
            exit('');

        if EDIPartnerINORDERTypes_LT.Get(EDIPartnerCode_P, INORDERSOrderType_P) then begin
            TransferCustomer_P := EDIPartnerINORDERTypes_LT."Transfer Customer";
            NoSalesOrderRelease_P := EDIPartnerINORDERTypes_LT."No Sales Order Relase";
            if Format(EDIPartnerINORDERTypes_LT."Preorder Date Calculation") <> '' then begin
                if ShipmentDate_P >= CalcDate(EDIPartnerINORDERTypes_LT."Preorder Date Calculation", OrderDate_P) then begin
                    exit(EDIPartnerINORDERTypes_LT."Preorder Order Type (variable)")
                end else begin
                    exit(EDIPartnerINORDERTypes_LT."Order Type (variable)")
                end;
            end else begin
                exit(EDIPartnerINORDERTypes_LT."Order Type (variable)");
            end;
        end;
        exit('');
    end;

    [Scope('OnPrem')]
    procedure CopyEDIPartner(var EDIPartner_PT: Record "BET FN EDI Partner")
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIPartnerOUTORDERTypes_LT: Record "BET FN EDI Partner Order Type";
        EDIPartnerSeasonConversion_LT: Record "BET FN EDI Partner Season Conv";
        EDIPartnerItemHirarchyConv_LT: Record "BET FN EDI Ptnr ItemHrchy Conv";
        EDIPartnerProductGroupConv_LT: Record "BET FN EDI Ptnr Prod Gr Conv";
        EDIPartnerINORDERTypes_LT: Record "BET FN EDI Partner IN Ord Typ";
        CopyEDIPartnerOUTORDERTypes_LT: Record "BET FN EDI Partner Order Type";
        CopyEDIPartnerSeasonConversion_LT: Record "BET FN EDI Partner Season Conv";
        CopyEDIPartnerItemHirarchyConv_LT: Record "BET FN EDI Ptnr ItemHrchy Conv";
        CopyEDIPartnerProductGroupConv_LT: Record "BET FN EDI Ptnr Prod Gr Conv";
        CopyEDIPartnerINORDERTypes_LT: Record "BET FN EDI Partner IN Ord Typ";
        EDIPartnerList_LP: Page "BET FN EDI Partner List";
        ChooseEdiPartnerMsg: Label 'Choose EDI Partner.';
        CopyFromEdiPartnerQst: Label 'Copy from EDI Partner %1 - %2?', Comment = '%1 %2';
        CancelledByUserErr: Label 'No Copy created. Cancelled by User.';
        CopySuccessfullyFinishedMsg: Label 'Copy successfully finished.';
    begin
        // Kopiert von einen bestehenden EDI Partner den EDI Partner, der per Auswahlliste ausgewählt wird...

        EDIPartner_PT.TestField(Code);

        Message(ChooseEdiPartnerMsg);

        EDIPartner_LT.Reset();
        EDIPartner_LT.SetFilter(Code, '<>%1', EDIPartner_PT.Code);

        Clear(EDIPartnerList_LP);
        EDIPartnerList_LP.SetTableView(EDIPartner_LT);
        EDIPartnerList_LP.LookupMode(true);
        if EDIPartnerList_LP.RunModal() = Action::LookupOK then begin
            EDIPartnerList_LP.GetRecord(EDIPartner_LT);
            if not Confirm(StrSubstNo(CopyFromEdiPartnerQst, EDIPartner_LT.Code, EDIPartner_LT.Description)) then begin
                Error(CancelledByUserErr);
            end;
        end else begin
            Error(CancelledByUserErr);
        end;

        EDIPartner_PT.TransferFields(EDIPartner_LT, false);
        EDIPartner_PT.Modify();

        /*
        // IN INVRPT Verarbeitungsarten kopieren
        EDIPartnerINVRPTDocType_LT.Reset();
        EDIPartnerINVRPTDocType_LT.SetRange("EDI Partner Code",EDIPartner_LT.Code);
        EDIPartnerINVRPTDocType_LT.SetRange("EDI Message Type",EDIPartnerINVRPTDocType_LT."EDI Message Type"::INVRPT);
        IF EDIPartnerINVRPTDocType_LT.FindSet() then begin
          REPEAT
            if not CopyEDIPartnerINVRPTDocType_LT.Get(EDIPartner_PT.Code,EDIPartnerINVRPTDocType_LT."EDI Document Type") then begin
              CopyEDIPartnerINVRPTDocType_LT.Init();
              CopyEDIPartnerINVRPTDocType_LT.TRANSFERFIELDS(EDIPartnerINVRPTDocType_LT);
              CopyEDIPartnerINVRPTDocType_LT."EDI Partner Code" := EDIPartner_PT.Code;
              CopyEDIPartnerINVRPTDocType_LT.Insert();
            end;
          until EDIPartnerINVRPTDocType_LT.Next() = 0;
        end;
        
        // IN INVOIC Verarbeitungsarten kopieren
        EDIPartnerINVRPTDocType_LT.Reset();
        EDIPartnerINVRPTDocType_LT.SetRange("EDI Partner Code",EDIPartner_LT.Code);
        EDIPartnerINVRPTDocType_LT.SetRange("EDI Message Type",EDIPartnerINVRPTDocType_LT."EDI Message Type"::INVOIC);
        IF EDIPartnerINVRPTDocType_LT.FindSet() then begin
          REPEAT
            if not CopyEDIPartnerINVRPTDocType_LT.Get(EDIPartner_PT.Code,EDIPartnerINVRPTDocType_LT."EDI Document Type") then begin
              CopyEDIPartnerINVRPTDocType_LT.Init();
              CopyEDIPartnerINVRPTDocType_LT.TRANSFERFIELDS(EDIPartnerINVRPTDocType_LT);
              CopyEDIPartnerINVRPTDocType_LT."EDI Partner Code" := EDIPartner_PT.Code;
              CopyEDIPartnerINVRPTDocType_LT.Insert();
            end;
          until EDIPartnerINVRPTDocType_LT.Next() = 0;
        end;
        */

        // OUT ORDERS Auftragsarten kopieren
        EDIPartnerOUTORDERTypes_LT.Reset();
        EDIPartnerOUTORDERTypes_LT.SetRange("EDI Partner Code", EDIPartner_LT.Code);
        if EDIPartnerOUTORDERTypes_LT.FindSet() then begin
            repeat
                CopyEDIPartnerOUTORDERTypes_LT.Init();
                CopyEDIPartnerOUTORDERTypes_LT.TransferFields(EDIPartnerOUTORDERTypes_LT);
                CopyEDIPartnerOUTORDERTypes_LT."EDI Partner Code" := EDIPartner_PT.Code;
                CopyEDIPartnerOUTORDERTypes_LT.Insert();
            until EDIPartnerOUTORDERTypes_LT.Next() = 0;
        end;

        ////Umschlüsselungen kopieren
        //Artikelhirachie
        EDIPartnerItemHirarchyConv_LT.Reset();
        EDIPartnerItemHirarchyConv_LT.SetRange("EDI Partner Code", EDIPartner_LT.Code);
        if EDIPartnerItemHirarchyConv_LT.FindSet() then begin
            repeat
                CopyEDIPartnerItemHirarchyConv_LT.TransferFields(EDIPartnerItemHirarchyConv_LT);
                CopyEDIPartnerItemHirarchyConv_LT."EDI Partner Code" := EDIPartner_PT.Code;
                CopyEDIPartnerItemHirarchyConv_LT.Insert();
            until EDIPartnerItemHirarchyConv_LT.Next() = 0;
        end;

        //Produktgruppe
        EDIPartnerProductGroupConv_LT.Reset();
        EDIPartnerProductGroupConv_LT.SetRange("EDI Partner Code", EDIPartner_LT.Code);
        if EDIPartnerProductGroupConv_LT.FindSet() then begin
            repeat
                CopyEDIPartnerProductGroupConv_LT.TransferFields(EDIPartnerProductGroupConv_LT);
                CopyEDIPartnerProductGroupConv_LT."EDI Partner Code" := EDIPartner_PT.Code;
                CopyEDIPartnerProductGroupConv_LT.Insert();
            until EDIPartnerProductGroupConv_LT.Next() = 0;
        end;

        //Saison
        EDIPartnerSeasonConversion_LT.Reset();
        EDIPartnerSeasonConversion_LT.SetRange("EDI Partner Code", EDIPartner_LT.Code);
        if EDIPartnerSeasonConversion_LT.FindSet() then begin
            repeat
                CopyEDIPartnerSeasonConversion_LT.TransferFields(EDIPartnerSeasonConversion_LT);
                CopyEDIPartnerSeasonConversion_LT."EDI Partner Code" := EDIPartner_PT.Code;
                CopyEDIPartnerSeasonConversion_LT.Insert();
            until EDIPartnerSeasonConversion_LT.Next() = 0;
        end;

        // Auftragsarten IN ORDERS
        EDIPartnerINORDERTypes_LT.Reset();
        EDIPartnerINORDERTypes_LT.SetRange("EDI Partner Code", EDIPartner_LT.Code);
        if EDIPartnerINORDERTypes_LT.FindSet() then begin
            repeat
                CopyEDIPartnerINORDERTypes_LT.TransferFields(EDIPartnerINORDERTypes_LT);
                CopyEDIPartnerINORDERTypes_LT."EDI Partner Code" := EDIPartner_PT.Code;
                CopyEDIPartnerINORDERTypes_LT.Insert();
            until EDIPartnerINORDERTypes_LT.Next() = 0;
        end;
        // ... BEDAV BL 08.04.2016

        // Export Aktivitäten kopieren

        Message(CopySuccessfullyFinishedMsg);

    end;

    [Scope('OnPrem')]
    procedure GetEdiPartnerCode(SourceNo_P: Code[20]; SourceType_P: Integer) EdiParticipantCode_RP: Code[10]
    var
        Customer_LT: Record Customer;
        Vendor_LT: Record Vendor;
        Location_LT: Record Location;
    begin
        // BEDAV CZ 10.02.16
        //Holen des EDI Partner Codes
        Clear(EdiParticipantCode_RP);
        case SourceType_P of
            0:    //Customer
                begin
                    if Customer_LT.Get(SourceNo_P) then begin
                        EdiParticipantCode_RP := Customer_LT."BET FN EDI Partner Code";
                    end;
                end;
            1:    //Vendor
                begin
                    if Vendor_LT.Get(SourceNo_P) then begin
                        EdiParticipantCode_RP := Vendor_LT."BET FN EDI Partner Code";
                    end;
                end;
            2:    //Lagerort
                begin
                    if Location_LT.Get(SourceNo_P) then begin
                        Customer_LT.Reset();
                        Customer_LT.SetCurrentKey("BET FN Transfer Cust Loc Code");
                        Customer_LT.SetRange("BET FN Transfer Customer", true);
                        Customer_LT.SetRange("BET FN Transfer Cust Loc Code", Location_LT.Code);
                        if Customer_LT.FindFirst() then
                            EdiParticipantCode_RP := Customer_LT."BET FN EDI Partner Code";
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckEdiPartnerAdhocImport(SourceType_P: Integer; EdiPartnerCode_P: Code[10]): Boolean
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
    begin
        // BEDAV CZ 10.02.16
        EDIPartner_LT.Get(EdiPartnerCode_P);

        case SourceType_P of
            Database::"BET FN IN PRICAT Line":
                exit(EDIPartner_LT."Process Type IN PRICAT" = EDIPartner_LT."Process Type IN PRICAT"::Automatic);
            Database::"BET FN IN ORDRSP Header":
                exit(EDIPartner_LT."Process Type IN ORDRSP" = EDIPartner_LT."Process Type IN ORDRSP"::Automatic);
            Database::"BET FN IN DESADV Header":
                exit(EDIPartner_LT."Process Type IN DESADV" = EDIPartner_LT."Process Type IN DESADV"::Automatic);
            Database::"BET FN IN SLSRPT Header":
                exit(EDIPartner_LT."Process Type IN SLSRPT" = EDIPartner_LT."Process Type IN SLSRPT"::Automatic); // beterna BL 30.07.2018  statt Process Type IN DESADV
            Database::"BET FN IN INVRPT Header":
                exit(EDIPartner_LT."Process Type IN INVRPT" = EDIPartner_LT."Process Type IN INVRPT"::Automatic); // beterna BL 30.07.2018  statt Process Type IN DESADV
            Database::"BET FN IN REMADV Header":
                Error('Verboten.');
            Database::"BET FN IN INVOIC Header":
                exit(EDIPartner_LT."Process Type IN INVOIC" = EDIPartner_LT."Process Type IN INVOIC"::Automatic);
            Database::"BET FN IN ORDERS Header":
                exit(EDIPartner_LT."Process Type IN ORDERS" = EDIPartner_LT."Process Type IN ORDERS"::Automatic); //BEDAV BL 06.04.2016
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckEdiPartnerBlocked(SourceType_P: Integer; EdiPartnerCode_P: Code[10]): Boolean
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
    begin
        // BEDAV CZ 10.02.16
        EDIPartner_LT.Get(EdiPartnerCode_P);

        case SourceType_P of
            Database::"BET FN IN PRICAT Line":
                exit(EDIPartner_LT."Process Type IN PRICAT" = EDIPartner_LT."Process Type IN PRICAT"::Blocked);
            Database::"BET FN IN ORDRSP Header":
                exit(EDIPartner_LT."Process Type IN ORDRSP" = EDIPartner_LT."Process Type IN ORDRSP"::Blocked);
            Database::"BET FN IN DESADV Header":
                exit(EDIPartner_LT."Process Type IN DESADV" = EDIPartner_LT."Process Type IN DESADV"::Blocked);
            Database::"BET FN IN SLSRPT Header":
                exit(EDIPartner_LT."Process Type IN SLSRPT" = EDIPartner_LT."Process Type IN SLSRPT"::Blocked); // beterna BL 30.07.2018  statt Process Type IN DESADV
            Database::"BET FN IN INVRPT Header":
                exit(EDIPartner_LT."Process Type IN INVRPT" = EDIPartner_LT."Process Type IN INVRPT"::Blocked); // beterna BL 30.07.2018  statt Process Type IN DESADV
            Database::"BET FN IN REMADV Header":
                Error('Verboten.');
            Database::"BET FN IN INVOIC Header":
                exit(EDIPartner_LT."Process Type IN INVOIC" = EDIPartner_LT."Process Type IN INVOIC"::Blocked);
            Database::"BET FN IN ORDERS Header":
                exit(EDIPartner_LT."Process Type IN ORDERS" = EDIPartner_LT."Process Type IN ORDERS"::Blocked); //BEDAV BL 06.04.2016
        end;
    end;
}


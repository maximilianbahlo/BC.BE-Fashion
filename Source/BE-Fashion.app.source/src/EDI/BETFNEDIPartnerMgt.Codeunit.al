/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407709 "BET FN EDI Partner Mgt"
{
    Access = Public;

    procedure GetEDIPartnerSeason(EDIPartnerCode_P: Code[10]; SeasonCodeInternal_P: Code[10]): Text[30]
    var
        EDIPartnerSeasonConversion_LT: Record "BET FN EDI Partner Season Conv";
    begin
        if EDIPartnerSeasonConversion_LT.Get(EDIPartnerCode_P, SeasonCodeInternal_P) then
            exit(EDIPartnerSeasonConversion_LT."EDI Partner Season Code");

        exit('');
    end;

    procedure GetEDIPartnerProductGroup(EDIPartnerCode_P: Code[10]; ItemNo_P: Code[20]): Text[30]
    var
#pragma warning disable AL0432
        EDIPartnerProductGroupConvOld: Record "BET FN EDI Ptnr Prod Gr Conv";
#pragma warning restore AL0432
        EDIPartnerProductGroupConvNew: Record "BET FN EDI Ptnr ProdGrConv";
        Item_LT: Record Item;
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";

    begin
        if BETFNFeatureKeyMgt.IsEDIPtnrAllocTypeEnumEnabled() then begin
            if EDIPartnerProductGroupConvNew.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvNew."Allocation Type"::Item, ItemNo_P) then
                exit(EDIPartnerProductGroupConvNew."EDI Partner Product Group");

            if not Item_LT.Get(ItemNo_P) then
                exit('');

            if EDIPartnerProductGroupConvNew.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvNew."Allocation Type"::"Item Category", Item_LT."Item Category Code") then
                exit(EDIPartnerProductGroupConvNew."EDI Partner Product Group");

            if EDIPartnerProductGroupConvNew.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvNew."Allocation Type"::"Main Waregroup", Item_LT."BET FN Main Waregroup") then
                exit(EDIPartnerProductGroupConvNew."EDI Partner Product Group");

            if EDIPartnerProductGroupConvNew.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvNew."Allocation Type"::Division, Item_LT."BET FN Division") then
                exit(EDIPartnerProductGroupConvNew."EDI Partner Product Group");

            if EDIPartnerProductGroupConvNew.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvNew."Allocation Type"::"All Items", '') then
                exit(EDIPartnerProductGroupConvNew."EDI Partner Product Group");

            exit('');
        end
        else begin
            if EDIPartnerProductGroupConvOld.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvOld."Allocation Type"::Item, ItemNo_P) then
                exit(EDIPartnerProductGroupConvOld."EDI Partner Product Group");

            if not Item_LT.Get(ItemNo_P) then
                exit('');

            if EDIPartnerProductGroupConvOld.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvOld."Allocation Type"::"Item Category", Item_LT."Item Category Code") then
                exit(EDIPartnerProductGroupConvOld."EDI Partner Product Group");

            if EDIPartnerProductGroupConvOld.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvOld."Allocation Type"::"Main Waregroup", Item_LT."BET FN Main Waregroup") then
                exit(EDIPartnerProductGroupConvOld."EDI Partner Product Group");

            if EDIPartnerProductGroupConvOld.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvOld."Allocation Type"::Division, Item_LT."BET FN Division") then
                exit(EDIPartnerProductGroupConvOld."EDI Partner Product Group");

            if EDIPartnerProductGroupConvOld.Get(EDIPartnerCode_P, EDIPartnerProductGroupConvOld."Allocation Type"::"All Items", '') then
                exit(EDIPartnerProductGroupConvOld."EDI Partner Product Group");

            exit('');
        end
    end;

    procedure GetEDIPartnerItemHierarchy(EDIPartnerCode_P: Code[10]; ItemNo_P: Code[20]): Text[30]
    var
#pragma warning disable AL0432
        EDIPartnerItemHierarchyConvOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
#pragma warning restore AL0432
        EDIPartnerItemHierachyConvNew: Record "BET FN EDI Ptnr ItemHrchyConv";
        Item_LT: Record Item;
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";

    begin
        if BETFNFeatureKeyMgt.IsEDIPtnrAllocTypeEnumEnabled() then begin
            if EDIPartnerItemHierachyConvNew.Get(EDIPartnerCode_P, EDIPartnerItemHierachyConvNew."Allocation Type"::Item, ItemNo_P) then
                exit(EDIPartnerItemHierachyConvNew."EDI Partner Waregroup");

            if not Item_LT.Get(ItemNo_P) then
                exit('');

            if EDIPartnerItemHierachyConvNew.Get(EDIPartnerCode_P, EDIPartnerItemHierachyConvNew."Allocation Type"::"Item Category", Item_LT."Item Category Code") then
                exit(EDIPartnerItemHierachyConvNew."EDI Partner Waregroup");

            if EDIPartnerItemHierachyConvNew.Get(EDIPartnerCode_P, EDIPartnerItemHierachyConvNew."Allocation Type"::"Main Waregroup", Item_LT."BET FN Main Waregroup") then
                exit(EDIPartnerItemHierachyConvNew."EDI Partner Waregroup");

            if EDIPartnerItemHierachyConvNew.Get(EDIPartnerCode_P, EDIPartnerItemHierachyConvNew."Allocation Type"::Division, Item_LT."BET FN Division") then
                exit(EDIPartnerItemHierachyConvNew."EDI Partner Waregroup");

            if EDIPartnerItemHierachyConvNew.Get(EDIPartnerCode_P, EDIPartnerItemHierachyConvNew."Allocation Type"::"All Items", '') then
                exit(EDIPartnerItemHierachyConvNew."EDI Partner Waregroup");

            exit('');
        end
        else begin
            if EDIPartnerItemHierarchyConvOld.Get(EDIPartnerCode_P, EDIPartnerItemHierarchyConvOld."Allocation Type"::Item, ItemNo_P) then
                exit(EDIPartnerItemHierarchyConvOld."EDI Partner Waregroup");

            if not Item_LT.Get(ItemNo_P) then
                exit('');

            if EDIPartnerItemHierarchyConvOld.Get(EDIPartnerCode_P, EDIPartnerItemHierarchyConvOld."Allocation Type"::"Item Category", Item_LT."Item Category Code") then
                exit(EDIPartnerItemHierarchyConvOld."EDI Partner Waregroup");

            if EDIPartnerItemHierarchyConvOld.Get(EDIPartnerCode_P, EDIPartnerItemHierarchyConvOld."Allocation Type"::"Main Waregroup", Item_LT."BET FN Main Waregroup") then
                exit(EDIPartnerItemHierarchyConvOld."EDI Partner Waregroup");

            if EDIPartnerItemHierarchyConvOld.Get(EDIPartnerCode_P, EDIPartnerItemHierarchyConvOld."Allocation Type"::Division, Item_LT."BET FN Division") then
                exit(EDIPartnerItemHierarchyConvOld."EDI Partner Waregroup");

            if EDIPartnerItemHierarchyConvOld.Get(EDIPartnerCode_P, EDIPartnerItemHierarchyConvOld."Allocation Type"::"All Items", '') then
                exit(EDIPartnerItemHierarchyConvOld."EDI Partner Waregroup");

            exit('');
        end;
    end;

    procedure GetEDIPartnerOrderTypeFromINOrderType(EDIPartnerCode_P: Code[10]; INORDERSOrderType_P: Code[10]; OrderDate_P: Date; ShipmentDate_P: Date; var TransferCustomer_P: Boolean; var NoSalesOrderRelease_P: Boolean): Code[10]
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIPartnerINORDERTypes_LT: Record "BET FN EDI Partner IN Ord Typ";
    begin

        if not EDIPartner_LT.Get(EDIPartnerCode_P) then
            exit('');

        if EDIPartnerINORDERTypes_LT.Get(EDIPartnerCode_P, INORDERSOrderType_P) then begin
            TransferCustomer_P := EDIPartnerINORDERTypes_LT."Transfer Customer";
            NoSalesOrderRelease_P := EDIPartnerINORDERTypes_LT."No Sales Order Relase";
            if Format(EDIPartnerINORDERTypes_LT."Preorder Date Calculation") <> '' then begin
                if ShipmentDate_P >= CalcDate(EDIPartnerINORDERTypes_LT."Preorder Date Calculation", OrderDate_P) then
                    exit(EDIPartnerINORDERTypes_LT."Preorder Order Type (variable)")
                else
                    exit(EDIPartnerINORDERTypes_LT."Order Type (variable)");
            end else
                exit(EDIPartnerINORDERTypes_LT."Order Type (variable)");
        end;
        exit('');
    end;

    procedure CopyEDIPartner(var EDIPartner_PT: Record "BET FN EDI Partner")
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        CopyEDIPartnerINORDERTypes_LT: Record "BET FN EDI Partner IN Ord Typ";
        EDIPartnerINORDERTypes_LT: Record "BET FN EDI Partner IN Ord Typ";
        CopyEDIPartnerOUTORDERTypes_LT: Record "BET FN EDI Partner Order Type";
        EDIPartnerOUTORDERTypes_LT: Record "BET FN EDI Partner Order Type";
        CopyEDIPartnerSeasonConversion_LT: Record "BET FN EDI Partner Season Conv";
        EDIPartnerSeasonConversion_LT: Record "BET FN EDI Partner Season Conv";
#pragma warning disable AL0432
        CopyEDIPartnerItemHierarchyConvOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
        EDIPartnerItemHierarchyConvOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
        CopyEDIPartnerProductGroupConvOld: Record "BET FN EDI Ptnr Prod Gr Conv";
        EDIPartnerProductGroupConvOld: Record "BET FN EDI Ptnr Prod Gr Conv";
#pragma warning restore AL0432
        CopyEDIPartnerItemHierarchyConvNew: Record "BET FN EDI Ptnr ItemHrchyConv";
        EDIPartnerItemHierarchyConvNew: Record "BET FN EDI Ptnr ItemHrchyConv";
        CopyEDIPartnerProductGroupConvNew: Record "BET FN EDI Ptnr ProdGrConv";
        EDIPartnerProductGroupConvNew: Record "BET FN EDI Ptnr ProdGrConv";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        EDIPartnerList_LP: Page "BET FN EDI Partner List";
        CancelledByUserErr: Label 'No Copy created. Cancelled by User.';
        ChooseEdiPartnerMsg: Label 'Choose EDI Partner.';
        CopyFromEdiPartnerQst: Label 'Copy from EDI Partner %1 - %2?', Comment = '%1 %2';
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
            if not ConfirmManagement.GetResponse(StrSubstNo(CopyFromEdiPartnerQst, EDIPartner_LT.Code, EDIPartner_LT.Description), false) then
                Error(CancelledByUserErr);
        end else
            Error(CancelledByUserErr);

        EDIPartner_PT.TransferFields(EDIPartner_LT, false);
        EDIPartner_PT.Modify();

        /*
        // IN INVRPT Verarbeitungsarten kopieren
        EDIPartnerINVRPTDocType_LT.Reset();
        EDIPartnerINVRPTDocType_LT.SetRange("EDI Partner Code",EDIPartner_LT.Code);
        EDIPartnerINVRPTDocType_LT.SetRange("EDI Message Type",EDIPartnerINVRPTDocType_LT."EDI Message Type"::INVRPT);
        if EDIPartnerINVRPTDocType_LT.FindSet() then begin
          repeat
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
        if EDIPartnerINVRPTDocType_LT.FindSet() then begin
          repeat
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
        if EDIPartnerOUTORDERTypes_LT.FindSet() then
            repeat
                CopyEDIPartnerOUTORDERTypes_LT.Init();
                CopyEDIPartnerOUTORDERTypes_LT.TransferFields(EDIPartnerOUTORDERTypes_LT);
                CopyEDIPartnerOUTORDERTypes_LT."EDI Partner Code" := EDIPartner_PT.Code;
                CopyEDIPartnerOUTORDERTypes_LT.Insert();
            until EDIPartnerOUTORDERTypes_LT.Next() = 0;

        ////Copy Conversions
        if BETFNFeatureKeyMgt.IsEDIPtnrAllocTypeEnumEnabled() then begin
            //Articlehierarchy new
            EDIPartnerItemHierarchyConvNew.Reset();
            EDIPartnerItemHierarchyConvNew.SetRange("EDI Partner Code", EDIPartner_LT.Code);
            if EDIPartnerItemHierarchyConvNew.FindSet() then
                repeat
                    CopyEDIPartnerItemHierarchyConvNew.TransferFields(EDIPartnerItemHierarchyConvNew);
                    CopyEDIPartnerItemHierarchyConvNew."EDI Partner Code" := EDIPartner_PT.Code;
                    CopyEDIPartnerItemHierarchyConvNew.Insert();
                until EDIPartnerItemHierarchyConvNew.Next() = 0;

            //Productgroup new
            EDIPartnerProductGroupConvNew.Reset();
            EDIPartnerProductGroupConvNew.SetRange("EDI Partner Code", EDIPartner_LT.Code);
            if EDIPartnerProductGroupConvNew.FindSet() then
                repeat
                    CopyEDIPartnerProductGroupConvNew.TransferFields(EDIPartnerProductGroupConvNew);
                    CopyEDIPartnerProductGroupConvNew."EDI Partner Code" := EDIPartner_PT.Code;
                    CopyEDIPartnerProductGroupConvNew.Insert();
                until EDIPartnerProductGroupConvNew.Next() = 0;
        end
        else begin
            //Articlehierarchy old
            EDIPartnerItemHierarchyConvOld.Reset();
            EDIPartnerItemHierarchyConvOld.SetRange("EDI Partner Code", EDIPartner_LT.Code);
            if EDIPartnerItemHierarchyConvOld.FindSet() then
                repeat
                    CopyEDIPartnerItemHierarchyConvOld.TransferFields(EDIPartnerItemHierarchyConvOld);
                    CopyEDIPartnerItemHierarchyConvOld."EDI Partner Code" := EDIPartner_PT.Code;
                    CopyEDIPartnerItemHierarchyConvOld.Insert();
                until EDIPartnerItemHierarchyConvOld.Next() = 0;

            //Productgroup old
            EDIPartnerProductGroupConvOld.Reset();
            EDIPartnerProductGroupConvOld.SetRange("EDI Partner Code", EDIPartner_LT.Code);
            if EDIPartnerProductGroupConvOld.FindSet() then
                repeat
                    CopyEDIPartnerProductGroupConvOld.TransferFields(EDIPartnerProductGroupConvOld);
                    CopyEDIPartnerProductGroupConvOld."EDI Partner Code" := EDIPartner_PT.Code;
                    CopyEDIPartnerProductGroupConvOld.Insert();
                until EDIPartnerProductGroupConvOld.Next() = 0;
        end;

        //Saison
        EDIPartnerSeasonConversion_LT.Reset();
        EDIPartnerSeasonConversion_LT.SetRange("EDI Partner Code", EDIPartner_LT.Code);
        if EDIPartnerSeasonConversion_LT.FindSet() then
            repeat
                CopyEDIPartnerSeasonConversion_LT.TransferFields(EDIPartnerSeasonConversion_LT);
                CopyEDIPartnerSeasonConversion_LT."EDI Partner Code" := EDIPartner_PT.Code;
                CopyEDIPartnerSeasonConversion_LT.Insert();
            until EDIPartnerSeasonConversion_LT.Next() = 0;

        // Auftragsarten IN ORDERS
        EDIPartnerINORDERTypes_LT.Reset();
        EDIPartnerINORDERTypes_LT.SetRange("EDI Partner Code", EDIPartner_LT.Code);
        if EDIPartnerINORDERTypes_LT.FindSet() then
            repeat
                CopyEDIPartnerINORDERTypes_LT.TransferFields(EDIPartnerINORDERTypes_LT);
                CopyEDIPartnerINORDERTypes_LT."EDI Partner Code" := EDIPartner_PT.Code;
                CopyEDIPartnerINORDERTypes_LT.Insert();
            until EDIPartnerINORDERTypes_LT.Next() = 0;

        // Export Aktivitäten kopieren

        Message(CopySuccessfullyFinishedMsg);

    end;

    procedure GetEdiPartnerCode(SourceNo_P: Code[20]; SourceType_P: Integer) EdiParticipantCode_RP: Code[10]
    var
        Customer_LT: Record Customer;
        Location_LT: Record Location;
        Vendor_LT: Record Vendor;
    begin
        //Holen des EDI Partner Codes
        Clear(EdiParticipantCode_RP);
        case SourceType_P of
            0:    //Customer
                if Customer_LT.Get(SourceNo_P) then
                    EdiParticipantCode_RP := Customer_LT."BET FN EDI Partner Code";
            1:    //Vendor
                if Vendor_LT.Get(SourceNo_P) then
                    EdiParticipantCode_RP := Vendor_LT."BET FN EDI Partner Code";
            2:    //Lagerort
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

    procedure CheckEdiPartnerAdhocImport(SourceType_P: Integer; EdiPartnerCode_P: Code[10]): Boolean
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
    begin
        EDIPartner_LT.Get(EdiPartnerCode_P);

        case SourceType_P of
            Database::"BET FN IN PRICAT Line":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN PRICAT");
                    exit(EDIPartner_LT."Process Type Enum IN PRICAT" = EDIPartner_LT."Process Type Enum IN PRICAT"::Automatic);
                end;
            Database::"BET FN IN ORDRSP Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN ORDRSP");
                    exit(EDIPartner_LT."Process Type Enum IN ORDRSP" = EDIPartner_LT."Process Type Enum IN ORDRSP"::Automatic);
                end;
            Database::"BET FN IN DESADV Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN DESADV");
                    exit(EDIPartner_LT."Process Type Enum IN DESADV" = EDIPartner_LT."Process Type Enum IN DESADV"::Automatic);
                end;
            Database::"BET FN IN SLSRPT Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN SLSRPT");
                    exit(EDIPartner_LT."Process Type Enum IN SLSRPT" = EDIPartner_LT."Process Type Enum IN SLSRPT"::Automatic);
                end;
            Database::"BET FN IN INVRPT Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN INVRPT");
                    exit(EDIPartner_LT."Process Type Enum IN INVRPT" = EDIPartner_LT."Process Type Enum IN INVRPT"::Automatic);
                end;
#pragma warning disable AL0432 // Task#37394 
            Database::"BET FN IN REMADV Header":
#pragma warning restore AL0432 // Task#37394
                Error('Verboten.');
            Database::"BET FN IN INVOIC Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN INVOIC");
                    exit(EDIPartner_LT."Process Type Enum IN INVOIC" = EDIPartner_LT."Process Type Enum IN INVOIC"::Automatic);
                end;
            Database::"BET FN IN ORDERS Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN ORDERS");
                    exit(EDIPartner_LT."Process Type Enum IN ORDERS" = EDIPartner_LT."Process Type Enum IN ORDERS"::Automatic);
                end;
        end;
    end;

    procedure CheckEdiPartnerBlocked(SourceType_P: Integer; EdiPartnerCode_P: Code[10]): Boolean
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
    begin
        EDIPartner_LT.Get(EdiPartnerCode_P);

        case SourceType_P of
            Database::"BET FN IN PRICAT Line":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN PRICAT");
                    exit(EDIPartner_LT."Process Type Enum IN PRICAT" = EDIPartner_LT."Process Type Enum IN PRICAT"::Blocked);
                end;
            Database::"BET FN IN ORDRSP Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN ORDRSP");
                    exit(EDIPartner_LT."Process Type Enum IN ORDRSP" = EDIPartner_LT."Process Type Enum IN ORDRSP"::Blocked);
                end;
            Database::"BET FN IN DESADV Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN DESADV");
                    exit(EDIPartner_LT."Process Type Enum IN DESADV" = EDIPartner_LT."Process Type Enum IN DESADV"::Blocked);
                end;
            Database::"BET FN IN SLSRPT Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN SLSRPT");
                    exit(EDIPartner_LT."Process Type Enum IN SLSRPT" = EDIPartner_LT."Process Type Enum IN SLSRPT"::Blocked);
                end;
            Database::"BET FN IN INVRPT Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN INVRPT");
                    exit(EDIPartner_LT."Process Type Enum IN INVRPT" = EDIPartner_LT."Process Type Enum IN INVRPT"::Blocked);
                end;
#pragma warning disable AL0432 // Task#37394                 
            Database::"BET FN IN REMADV Header":
#pragma warning restore AL0432 // Task#37394
                Error('Verboten.');
            Database::"BET FN IN INVOIC Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN INVOIC");
                    exit(EDIPartner_LT."Process Type Enum IN INVOIC" = EDIPartner_LT."Process Type Enum IN INVOIC"::Blocked);
                end;
            Database::"BET FN IN ORDERS Header":
                begin
                    EDIPartner_LT.TestField("Process Type Enum IN ORDERS");
                    exit(EDIPartner_LT."Process Type Enum IN ORDERS" = EDIPartner_LT."Process Type Enum IN ORDERS"::Blocked);
                end;
        end;
    end;

    #region [shadow-stock]
    procedure CheckEDIPartnerSLSRPTProcessingType(var BETFNEDIPartner: Record "BET FN EDI Partner");
    var
        Customer: Record Customer;
        ValueNotTrueErr: Label 'The value of the field "%1" of record "%2" must be true.', Comment = '%1 = FieldCaption, %2 = RecordId';
        ValueNotFalseErr: Label 'The value of the field "%1" of record "%2" must be false.', Comment = '%1 = FieldCaption, %2 = RecordId';
    begin
        if BETFNEDIPartner."IN SLSRPT Proccesing Type" in [BETFNEDIPartner."IN SLSRPT Proccesing Type"::Shipment,
                                                        BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Shipment and Invoice"]
        then begin
            Customer.Reset();
            Customer.SetCurrentKey("BET FN EDI Partner Code");
            Customer.SetRange("BET FN EDI Partner Code", BETFNEDIPartner.Code);
            Customer.SetRange("BET FN Is Customer", true);
            if Customer.Find('-') then
                repeat
                    if not Customer."BET FN Transfer Customer" then
                        Error(ValueNotTrueErr, Customer.FieldCaption("BET FN Transfer Customer"), Customer.RecordId());
                    if Customer."BET FN Shadow Loc Customer" then
                        Error(ValueNotFalseErr, Customer.FieldCaption("BET FN Shadow Loc Customer"), Customer.RecordId());
                until Customer.Next() = 0;
        end;
    end;
    #endregion [shadow-stock]

    #region [OnDelete Functions]
    internal procedure DeleteEDIPartnerOrderType(EDIPartnerCode: Code[10])
    var
        BETFNEDIPartnerOrderTypeRec: Record "BET FN EDI Partner Order Type";
    begin
        BETFNEDIPartnerOrderTypeRec.Reset();
        BETFNEDIPartnerOrderTypeRec.SetRange("EDI Partner Code", EDIPartnerCode);
        BETFNEDIPartnerOrderTypeRec.DeleteAll();
    end;

    internal procedure DeleteEDIPartnerINORDERSType(EDIPartnerCode: Code[10])
    var
        BETFNEDIPartnerINOrdTypRec: Record "BET FN EDI Partner IN Ord Typ";
    begin
        BETFNEDIPartnerINOrdTypRec.Reset();
        BETFNEDIPartnerINOrdTypRec.SetRange("EDI Partner Code", EDIPartnerCode);
        BETFNEDIPartnerINOrdTypRec.DeleteAll();
    end;

    internal procedure DeleteEDIPartnerININVRPTDocType(EDIPartnerCode: Code[10])
    var
        BETFNEDIPtnrINVRPTDocTypRec: Record "BET FN EDI Ptnr INVRPT Doc Typ";
    begin
        BETFNEDIPtnrINVRPTDocTypRec.Reset();
        BETFNEDIPtnrINVRPTDocTypRec.SetRange("EDI Partner Code", EDIPartnerCode);
        BETFNEDIPtnrINVRPTDocTypRec.DeleteAll();
    end;

    internal procedure DeleteEDIPartnerConversionTypesOld(EDIPartnerCode: Code[10])
    var
#pragma warning disable AL0432
        BETFNEDIPtnrProdGrConvOldRec: Record "BET FN EDI Ptnr Prod Gr Conv";
        BETFNEDIPtnrItemHrchyConvOldRec: Record "BET FN EDI Ptnr ItemHrchy Conv";
#pragma warning restore AL0432
    begin
        // Delete (Old) Product Group Conversions data linked to this EDI Partner
        BETFNEDIPtnrProdGrConvOldRec.Reset();
        BETFNEDIPtnrProdGrConvOldRec.SetRange("EDI Partner Code", EDIPartnerCode);
        BETFNEDIPtnrProdGrConvOldRec.DeleteAll();
        // Delete (Old) Item Hierarchy Conversions data linked to this EDI Partner
        BETFNEDIPtnrItemHrchyConvOldRec.Reset();
        BETFNEDIPtnrItemHrchyConvOldRec.SetRange("EDI Partner Code", EDIPartnerCode);
        BETFNEDIPtnrItemHrchyConvOldRec.DeleteAll();
    end;

    internal procedure DeleteEDIPartnerConversionTypesNew(EDIPartnerCode: Code[10])
    var
        BETFNEDIPtnrProdGrConvRec: Record "BET FN EDI Ptnr ProdGrConv";
        BETFNEDIPtnrItemHrchyConvRec: Record "BET FN EDI Ptnr ItemHrchyConv";
    begin
        // Delete (New) Product Group Conversions data linked to this EDI Partner
        BETFNEDIPtnrProdGrConvRec.Reset();
        BETFNEDIPtnrProdGrConvRec.SetRange("EDI Partner Code", EDIPartnerCode);
        BETFNEDIPtnrProdGrConvRec.DeleteAll();
        // Delete (New) Item Hierarchy Conversions data linked to this EDI Partner
        BETFNEDIPtnrItemHrchyConvRec.Reset();
        BETFNEDIPtnrItemHrchyConvRec.SetRange("EDI Partner Code", EDIPartnerCode);
        BETFNEDIPtnrItemHrchyConvRec.DeleteAll();
    end;

    internal procedure DeleteEDIPartnerSeasonConversionType(EDIPartnerCode: Code[10])
    var
        BETFNEDIPartnerSeasonConvRec: Record "BET FN EDI Partner Season Conv";
    begin
        BETFNEDIPartnerSeasonConvRec.Reset();
        BETFNEDIPartnerSeasonConvRec.SetRange("EDI Partner Code", EDIPartnerCode);
        BETFNEDIPartnerSeasonConvRec.DeleteAll();
    end;
    #endregion [OnDelete Functions]
}
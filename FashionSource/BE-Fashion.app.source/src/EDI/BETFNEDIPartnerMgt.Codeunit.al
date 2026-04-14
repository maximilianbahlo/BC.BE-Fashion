/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407709 "BET FN EDI Partner Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Partner" = rm,
                      tabledata "BET FN EDI Partner IN Ord Typ" = rid,
                      tabledata "BET FN EDI Partner Order Type" = rid,
                      tabledata "BET FN EDI Partner Season Conv" = rid,
                      tabledata "BET FN EDI Ptnr INVRPT Doc Typ" = rid,
                      tabledata "BET FN EDI Ptnr ItemHrchyConv" = rid,
                      tabledata "BET FN EDI Ptnr ProdGrConv" = rid,
#pragma warning disable AL0432
                      tabledata "BET FN EDI Ptnr ItemHrchy Conv" = rid,
                      tabledata "BET FN EDI Ptnr Prod Gr Conv" = rid,
#pragma warning restore AL0432
                      tabledata "Customer" = r,
                      tabledata "Item" = r,
                      tabledata "Location" = r,
                      tabledata "Vendor" = r;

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
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";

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
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";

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
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        CopySuccessfullyFinishedMsg: Label 'Copy successfully finished.';
    begin
        // Copies from an existing EDI Partner the EDI Partner that is selected via the selection list...

        // Choose EDI Partner Dialog
        ChooseEDIPartnerForCopy(EDIPartner_PT, BETFNEDIPartner);

        EDIPartner_PT.TransferFields(BETFNEDIPartner, false);
        EDIPartner_PT.Modify();

        // Copy OUT ORDERS Types
        CopyEDIPartnerOUTORDERSTypes(EDIPartner_PT, BETFNEDIPartner);

        // Copy IN ORDERS Types
        CopyEDIPartnerINORDERSTypes(EDIPartner_PT, BETFNEDIPartner);

        // Copy INVRPT Document Types
        CopyEDIPartnerINVRPTDocTypes(EDIPartner_PT, BETFNEDIPartner);

        // Copy New Item Hierarchy and Product Group Conversions
        if BETFNFeatureKeyMgt.IsEDIPtnrAllocTypeEnumEnabled() then
            CopyEDIPartnerConversionTypesNew(EDIPartner_PT, BETFNEDIPartner)
        else
            // Copy Old Item Hierarchy and Product Group Conversion
            CopyEDIPartnerConversionTypesOld(EDIPartner_PT, BETFNEDIPartner);

        // Copy EDI Partner Season Conversion
        CopyEDIPartnerSeasonConversion(EDIPartner_PT, BETFNEDIPartner);

        // Event after copying EDI Partner
        OnAfterCopyEDIPartner(EDIPartner_PT, BETFNEDIPartner);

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
#pragma warning disable PC0013
                if Location_LT.Get(SourceNo_P) then begin
                    Customer_LT.Reset();
                    Customer_LT.SetCurrentKey("BET FN Transfer Cust Loc Code");
                    Customer_LT.SetRange("BET FN Transfer Customer", true);
                    Customer_LT.SetRange("BET FN Transfer Cust Loc Code", Location_LT.Code);
                    if Customer_LT.FindFirst() then
                        EdiParticipantCode_RP := Customer_LT."BET FN EDI Partner Code";
                end;
#pragma warning restore PC0013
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

    #region [copy edi partner]
    local procedure ChooseEDIPartnerForCopy(var BETFNEDIPartnerTarget: Record "BET FN EDI Partner"; var BETFNEDIPartnerSource: Record "BET FN EDI Partner")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNEDIPartnerList: Page "BET FN EDI Partner List";
        CancelledByUserErr: Label 'No Copy created. Cancelled by User.';
        ChooseEdiPartnerMsg: Label 'Choose EDI Partner.';
        CopyFromEdiPartnerQst: Label 'Copy from EDI Partner %1 - %2?', Comment = '%1 %2';
    begin
        BETFNEDIPartnerTarget.TestField(Code);

        Message(ChooseEdiPartnerMsg);

        BETFNEDIPartnerSource.Reset();
        BETFNEDIPartnerSource.SetFilter(Code, '<>%1', BETFNEDIPartnerTarget.Code);

        Clear(BETFNEDIPartnerList);
        BETFNEDIPartnerList.SetTableView(BETFNEDIPartnerSource);
        BETFNEDIPartnerList.LookupMode(true);
        if BETFNEDIPartnerList.RunModal() = Action::LookupOK then begin
            BETFNEDIPartnerList.GetRecord(BETFNEDIPartnerSource);
            if not ConfirmManagement.GetResponse(StrSubstNo(CopyFromEdiPartnerQst, BETFNEDIPartnerSource.Code, BETFNEDIPartnerSource.Description), false) then
                Error(CancelledByUserErr);
        end else
            Error(CancelledByUserErr);
    end;

    local procedure CopyEDIPartnerOUTORDERSTypes(BETFNEDIPartnerTarget: Record "BET FN EDI Partner"; BETFNEDIPartnerSource: Record "BET FN EDI Partner")
    var
        CopyBETFNEDIPartnerOUTORDERTypes: Record "BET FN EDI Partner Order Type";
        BETFNEDIPartnerOUTORDERTypes: Record "BET FN EDI Partner Order Type";
    begin
        BETFNEDIPartnerOUTORDERTypes.Reset();
        BETFNEDIPartnerOUTORDERTypes.SetRange("EDI Partner Code", BETFNEDIPartnerSource.Code);
        if BETFNEDIPartnerOUTORDERTypes.FindSet() then
            repeat
                CopyBETFNEDIPartnerOUTORDERTypes.Init();
                CopyBETFNEDIPartnerOUTORDERTypes.TransferFields(BETFNEDIPartnerOUTORDERTypes);
                CopyBETFNEDIPartnerOUTORDERTypes."EDI Partner Code" := BETFNEDIPartnerTarget.Code;
                CopyBETFNEDIPartnerOUTORDERTypes.Insert();
            until BETFNEDIPartnerOUTORDERTypes.Next() = 0;
    end;

    local procedure CopyEDIPartnerINORDERSTypes(BETFNEDIPartnerTarget: Record "BET FN EDI Partner"; BETFNEDIPartner: Record "BET FN EDI Partner")
    var
        CopyBETFNEDIPartnerINORDERTypes: Record "BET FN EDI Partner IN Ord Typ";
        BETFNEDIPartnerINORDERTypes: Record "BET FN EDI Partner IN Ord Typ";
    begin
        BETFNEDIPartnerINORDERTypes.Reset();
        BETFNEDIPartnerINORDERTypes.SetRange("EDI Partner Code", BETFNEDIPartner.Code);
        if BETFNEDIPartnerINORDERTypes.FindSet() then
            repeat
                CopyBETFNEDIPartnerINORDERTypes.TransferFields(BETFNEDIPartnerINORDERTypes);
                CopyBETFNEDIPartnerINORDERTypes."EDI Partner Code" := BETFNEDIPartnerTarget.Code;
                CopyBETFNEDIPartnerINORDERTypes.Insert();
            until BETFNEDIPartnerINORDERTypes.Next() = 0;
    end;

    local procedure CopyEDIPartnerINVRPTDocTypes(BETFNEDIPartnerTarget: Record "BET FN EDI Partner"; BETFNEDIPartnerSource: Record "BET FN EDI Partner")
    var
        CopyBETFNEDIPartnerINVRPTDocType: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNEDIPartnerINVRPTDocType: Record "BET FN EDI Ptnr INVRPT Doc Typ";
    begin
        BETFNEDIPartnerINVRPTDocType.Reset();
        BETFNEDIPartnerINVRPTDocType.SetRange("EDI Partner Code", BETFNEDIPartnerSource.Code);
        if BETFNEDIPartnerINVRPTDocType.FindSet() then
            repeat
                CopyBETFNEDIPartnerINVRPTDocType.Init();
                CopyBETFNEDIPartnerINVRPTDocType.TransferFields(BETFNEDIPartnerINVRPTDocType);
                CopyBETFNEDIPartnerINVRPTDocType."EDI Partner Code" := BETFNEDIPartnerTarget.Code;
                CopyBETFNEDIPartnerINVRPTDocType.Insert();
            until BETFNEDIPartnerINVRPTDocType.Next() = 0;
    end;

    local procedure CopyEDIPartnerConversionTypesNew(BETFNEDIPartnerTarget: Record "BET FN EDI Partner"; BETFNEDIPartnerSource: Record "BET FN EDI Partner")
    var
        BETFNEDIPartnerItemHierarchyConvNew: Record "BET FN EDI Ptnr ItemHrchyConv";
        CopyBETFNEDIPartnerProductGroupConvNew: Record "BET FN EDI Ptnr ProdGrConv";
        BETFNEDIPartnerProductGroupConvNew: Record "BET FN EDI Ptnr ProdGrConv";
        CopyBETFNEDIPartnerItemHierarchyConvNew: Record "BET FN EDI Ptnr ItemHrchyConv";
    begin
        //Item hierarchy new
        BETFNEDIPartnerItemHierarchyConvNew.Reset();
        BETFNEDIPartnerItemHierarchyConvNew.SetRange("EDI Partner Code", BETFNEDIPartnerSource.Code);
        if BETFNEDIPartnerItemHierarchyConvNew.FindSet() then
            repeat
                CopyBETFNEDIPartnerItemHierarchyConvNew.TransferFields(BETFNEDIPartnerItemHierarchyConvNew);
                CopyBETFNEDIPartnerItemHierarchyConvNew."EDI Partner Code" := BETFNEDIPartnerTarget.Code;
                CopyBETFNEDIPartnerItemHierarchyConvNew.Insert();
            until BETFNEDIPartnerItemHierarchyConvNew.Next() = 0;

        //Productgroup new
        BETFNEDIPartnerProductGroupConvNew.Reset();
        BETFNEDIPartnerProductGroupConvNew.SetRange("EDI Partner Code", BETFNEDIPartnerSource.Code);
        if BETFNEDIPartnerProductGroupConvNew.FindSet() then
            repeat
                CopyBETFNEDIPartnerProductGroupConvNew.TransferFields(BETFNEDIPartnerProductGroupConvNew);
                CopyBETFNEDIPartnerProductGroupConvNew."EDI Partner Code" := BETFNEDIPartnerTarget.Code;
                CopyBETFNEDIPartnerProductGroupConvNew.Insert();
            until BETFNEDIPartnerProductGroupConvNew.Next() = 0;
    end;

    local procedure CopyEDIPartnerConversionTypesOld(BETFNEDIPartnerTarget: Record "BET FN EDI Partner"; BETFNEDIPartnerSource: Record "BET FN EDI Partner")
    var
#pragma warning disable AL0432
        CopyBETFNEDIPartnerItemHierarchyConvOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
        BETFNEDIPartnerItemHierarchyConvOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
        CopyBETFNEDIPartnerProductGroupConvOld: Record "BET FN EDI Ptnr Prod Gr Conv";
        BETFNEDIPartnerProductGroupConvOld: Record "BET FN EDI Ptnr Prod Gr Conv";
#pragma warning restore AL0432
    begin
        //Item hierarchy old
        BETFNEDIPartnerItemHierarchyConvOld.Reset();
        BETFNEDIPartnerItemHierarchyConvOld.SetRange("EDI Partner Code", BETFNEDIPartnerSource.Code);
        if BETFNEDIPartnerItemHierarchyConvOld.FindSet() then
            repeat
                CopyBETFNEDIPartnerItemHierarchyConvOld.TransferFields(BETFNEDIPartnerItemHierarchyConvOld);
                CopyBETFNEDIPartnerItemHierarchyConvOld."EDI Partner Code" := BETFNEDIPartnerTarget.Code;
                CopyBETFNEDIPartnerItemHierarchyConvOld.Insert();
            until BETFNEDIPartnerItemHierarchyConvOld.Next() = 0;

        //Productgroup old
        BETFNEDIPartnerProductGroupConvOld.Reset();
        BETFNEDIPartnerProductGroupConvOld.SetRange("EDI Partner Code", BETFNEDIPartnerSource.Code);
        if BETFNEDIPartnerProductGroupConvOld.FindSet() then
            repeat
                CopyBETFNEDIPartnerProductGroupConvOld.TransferFields(BETFNEDIPartnerProductGroupConvOld);
                CopyBETFNEDIPartnerProductGroupConvOld."EDI Partner Code" := BETFNEDIPartnerTarget.Code;
                CopyBETFNEDIPartnerProductGroupConvOld.Insert();
            until BETFNEDIPartnerProductGroupConvOld.Next() = 0;
    end;

    local procedure CopyEDIPartnerSeasonConversion(BETFNEDIPartnerTarget: Record "BET FN EDI Partner"; BETFNEDIPartnerSource: Record "BET FN EDI Partner")
    var
        CopyBETFNEDIPartnerSeasonConversion: Record "BET FN EDI Partner Season Conv";
        BETFNEDIPartnerSeasonConversion: Record "BET FN EDI Partner Season Conv";
    begin
        BETFNEDIPartnerSeasonConversion.Reset();
        BETFNEDIPartnerSeasonConversion.SetRange("EDI Partner Code", BETFNEDIPartnerSource.Code);
        if BETFNEDIPartnerSeasonConversion.FindSet() then
            repeat
                CopyBETFNEDIPartnerSeasonConversion.TransferFields(BETFNEDIPartnerSeasonConversion);
                CopyBETFNEDIPartnerSeasonConversion."EDI Partner Code" := BETFNEDIPartnerTarget.Code;
                CopyBETFNEDIPartnerSeasonConversion.Insert();
            until BETFNEDIPartnerSeasonConversion.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCopyEDIPartner(var BETFNEDIPartnerTarget: Record "BET FN EDI Partner"; BETFNEDIPartnerSource: Record "BET FN EDI Partner")
    begin
    end;

    #endregion [copy edi partner]
}

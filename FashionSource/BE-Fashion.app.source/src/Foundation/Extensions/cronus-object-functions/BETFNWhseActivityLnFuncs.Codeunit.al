/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079413 "BET FN Whse Activity Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Bin" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Warehouse Activity Header" = rm,
                      tabledata "Warehouse Activity Line" = r,
                      tabledata "Warehouse Shipment Header" = r,
                      tabledata "Whse. Worksheet Line" = r,
                      tabledata "Zone" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";


    /// <summary>
    /// FillFNFieldsInWhseActivLine.
    /// </summary>
    /// <param name="WhseActivLine_PT">Record "Warehouse Activity Line".</param>
    /// <param name="PostedWhseReceiptLine_PT">Record "Posted Whse. Receipt Line".</param>
    [Obsolete('#47800 Pending removal - missing var parameter (will be removed on version 30.4)', '27.4')]
    procedure FillFNFieldsInWhseActivLine(WhseActivLine_PT: Record "Warehouse Activity Line"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    begin
        WhseActivLine_PT."BET FN Item No 2" := PostedWhseReceiptLine_PT."BET FN Item No 2";
        WhseActivLine_PT."BET FN Colour" := PostedWhseReceiptLine_PT."BET FN Colour";
        WhseActivLine_PT."BET FN Size Run" := PostedWhseReceiptLine_PT."BET FN Size Run";
        WhseActivLine_PT."BET FN Size" := PostedWhseReceiptLine_PT."BET FN Size";
        WhseActivLine_PT."BET FN GTIN Code" := PostedWhseReceiptLine_PT."BET FN GTIN Code";
        WhseActivLine_PT."BET FN Create From User" := BETFNHelpersGeneral.ReturnUserId();
        WhseActivLine_PT."BET FN Create Date" := WorkDate();
        WhseActivLine_PT."BET FN Create Time" := Time();
        WhseActivLine_PT."BET FN Process Type" := WhseActivLine_PT."BET FN Process Type"::Stacking;
    end;

    /// <summary>
    /// FillFNFieldsInWarehouseActivityLine.
    /// </summary>
    /// <param name="WarehouseActivityLine">VAR Record "Warehouse Activity Line".</param>
    /// <param name="PostedWhseReceiptLine">Record "Posted Whse. Receipt Line".</param>
    internal procedure FillFNFieldsInWarehouseActivityLine(var WarehouseActivityLine: Record "Warehouse Activity Line"; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    begin
        WarehouseActivityLine."BET FN Item No 2" := PostedWhseReceiptLine."BET FN Item No 2";
        WarehouseActivityLine."BET FN Colour" := PostedWhseReceiptLine."BET FN Colour";
        WarehouseActivityLine."BET FN Size Run" := PostedWhseReceiptLine."BET FN Size Run";
        WarehouseActivityLine."BET FN Size" := PostedWhseReceiptLine."BET FN Size";
        WarehouseActivityLine."BET FN GTIN Code" := PostedWhseReceiptLine."BET FN GTIN Code";
#pragma warning disable AL0432
        WarehouseActivityLine."BET FN Create From User" := BETFNHelpersGeneral.ReturnUserId();
        WarehouseActivityLine."BET FN Create Date" := WorkDate();
        WarehouseActivityLine."BET FN Create Time" := Time();
#pragma warning restore AL0432
        WarehouseActivityLine."BET FN Process Type" := WarehouseActivityLine."BET FN Process Type"::Stacking;
    end;

    /// <summary>
    /// FillFNFieldsInTempActivityLine.
    /// </summary>
    /// <param name="TempWarehouseActivityLine_PT">Temporary VAR Record "Warehouse Activity Line".</param>
    procedure FillFNFieldsInTempActivityLine(var TempWarehouseActivityLine_PT: Record "Warehouse Activity Line" temporary)
    var
        Bin_LT: Record Bin;
        Zone_LT: Record Zone;
    begin
        if TempWarehouseActivityLine_PT."Item No." <> '' then begin
            // Validate required to trigger item-related field setup and fashion attribute resolution via event subscribers.
#pragma warning disable PC0027
            TempWarehouseActivityLine_PT.Validate("Item No.");
            if TempWarehouseActivityLine_PT."Variant Code" <> '' then
                // Validate required to trigger variant-to-fashion-attribute mapping (Size Run, Size, Colour) via event subscribers.
                TempWarehouseActivityLine_PT.Validate("Variant Code");
#pragma warning restore PC0027
        end;

        if Bin_LT.Get(TempWarehouseActivityLine_PT."Location Code", TempWarehouseActivityLine_PT."Bin Code") then
            if Zone_LT.Get(TempWarehouseActivityLine_PT."Location Code", Bin_LT."Zone Code") then begin
                TempWarehouseActivityLine_PT."Zone Code" := Zone_LT.Code;
                TempWarehouseActivityLine_PT."Bin Type Code" := Zone_LT."Bin Type Code";
            end;

#pragma warning disable AL0432
        TempWarehouseActivityLine_PT."BET FN Create Date" := WorkDate();
        TempWarehouseActivityLine_PT."BET FN Create Time" := Time();
        TempWarehouseActivityLine_PT."BET FN Create From User" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
    end;

    /// <summary>
    /// VerifyFashionAttributes_FN.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    procedure VerifyFashionAttributes_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; CalledByFieldNo_P: Integer)
    var
        ItemReference: Record "Item Reference";
        ItemVariant_LT: Record "Item Variant";
    begin
        // Fashion WHS...
        if WarehouseActivityLine_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [WarehouseActivityLine_PT.FieldNo("Variant Code")]:
                if WarehouseActivityLine_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(WarehouseActivityLine_PT."Item No.", WarehouseActivityLine_PT."Variant Code");
                    WarehouseActivityLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
                    WarehouseActivityLine_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
                    WarehouseActivityLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
                    WarehouseActivityLine_PT.Validate("BET FN Size Run");
                    WarehouseActivityLine_PT.Validate("BET FN Size");
                    WarehouseActivityLine_PT.Validate("BET FN Colour");
                end else begin
                    WarehouseActivityLine_PT.Validate("BET FN Size Run", '');
                    WarehouseActivityLine_PT.Validate("BET FN Size", '');
                    WarehouseActivityLine_PT.Validate("BET FN Colour", '');
                end;
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo("BET FN Size Run")) or
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo("BET FN Size")) or
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo("BET FN Colour")):
                if (WarehouseActivityLine_PT."BET FN Size Run" <> '') and (WarehouseActivityLine_PT."BET FN Size" <> '')
                    and (WarehouseActivityLine_PT."BET FN Colour" <> '')
                then begin
                    GetItemVariant_FN(ItemVariant_LT,
                                        WarehouseActivityLine_PT."Item No.",
                                        WarehouseActivityLine_PT."BET FN Size Run",
                                        WarehouseActivityLine_PT."BET FN Size",
                                        WarehouseActivityLine_PT."BET FN Colour",
                                        true);
                    if ItemVariant_LT.Code <> WarehouseActivityLine_PT."Variant Code" then
                        WarehouseActivityLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if WarehouseActivityLine_PT."Variant Code" <> '' then
                        WarehouseActivityLine_PT.Validate("Variant Code", '');
        end;

        WarehouseActivityLine_PT."BET FN GTIN Code" := '';

        if WarehouseActivityLine_PT."Variant Code" <> '' then
            if GetGTIN(ItemReference, WarehouseActivityLine_PT."Item No.", WarehouseActivityLine_PT."Variant Code") then
                WarehouseActivityLine_PT."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    /// <summary>
    /// GetItemVariant_FN.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="SizeRunCode_P">Code[10].</param>
    /// <param name="SizeCode_P">Code[10].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
    begin
        // Fashion WHS...
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    /// <summary>
    /// GetSingleFashionAttributes_FN.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    procedure GetSingleFashionAttributes_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAss_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
    begin
        // Fashion WHS...
        if WarehouseActivityLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", WarehouseActivityLine_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            WarehouseActivityLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", WarehouseActivityLine_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                WarehouseActivityLine_PT.Validate("BET FN Colour", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", WarehouseActivityLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                WarehouseActivityLine_PT.Validate("BET FN Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    WarehouseActivityLine_PT.Validate("BET FN Size", SizesAss_LT.Size);
            end;
        end;
    end;

    /// <summary>
    /// LookUpModelCard_FN.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    procedure LookUpModelCard_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        Item_LT: Record Item;
        ModelCard_LP: Page "BET FN Model Card";
    begin
        // Fashion WHS...
        Clear(Item_LT);
        Item_LT.SetRange("No.", WarehouseActivityLine_PT."Item No.");
        Clear(ModelCard_LP);
        ModelCard_LP.SetTableView(Item_LT);
        ModelCard_LP.RunModal();
    end;

    /// <summary>
    /// GetEAN_FN.
    /// </summary>
    /// <param name="EAN_PT">VAR Record "BET FN EAN".</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    [Obsolete('#38558: replaced by GetGTIN. Switch to the new function immediately.', '26.3')]
#pragma warning disable AL0432
    procedure GetEAN_FN(var EAN_PT: Record "BET FN EAN"; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Boolean
#pragma warning restore AL0432
    begin
        // Fashion WHS...
        exit(EAN_PT.GetEAN_FN(ItemNo_P, VariantCode_P, EAN_PT));
    end;

    procedure GetGTIN(var ItemReference: Record "Item Reference"; ItemNo: Code[20]; VariantCode: Code[10]): Boolean
#pragma warning restore AL0432
    begin
        // Fashion WHS...
        exit(ItemReference.BETFNGetGTIN(ItemNo, VariantCode, ItemReference));
    end;

    /// <summary>
    /// VerifyFashionAttributesOnBeforeInsert.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    procedure VerifyFashionAttributesOnBeforeInsert(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    begin
        // Übernommen aus TAB5767 "Warehouse Activity Line" - OnInsert().
        // Fashion WHS
        VerifyFashionAttributes_FN(WarehouseActivityLine_PT, WarehouseActivityLine_PT.FieldNo("Variant Code"));
    end;

    /// <summary>
    /// SetProcessType.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    procedure SetProcessType(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // Übernommen aus TAB5767 "Warehouse Activity Line" - OnInsert().
        // Fashion WHS
        if WarehouseActivityHeader_LT.Get(WarehouseActivityLine_PT."Activity Type", WarehouseActivityLine_PT."No.") then
            WarehouseActivityLine_PT."BET FN Process Type" := WarehouseActivityHeader_LT."BET FN Process Type";
    end;

    /// <summary>
    /// OnValidateItemNoOnAfterValidateUoMCode_FN.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnValidateItemNoOnAfterValidateUoMCode_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var Item_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // Übernommen aus TAB5767 "Warehouse Activity Line" Item No. - OnValidate().
        // Fashion WHS
        WarehouseActivityLine_PT."BET FN Item No 2" := Item_PT."No. 2";

        if CurrFieldNo_P = WarehouseActivityLine_PT.FieldNo(WarehouseActivityLine_PT."Item No.") then
            GetSingleFashionAttributes_FN(WarehouseActivityLine_PT);

    end;

    /// <summary>
    /// FillZoneCode.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    /// <param name="Bin_PT">VAR Record Bin.</param>
    procedure FillZoneCode(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var Bin_PT: Record Bin)
    begin
        // Übernommen aus TAB5767 "Warehouse Activity Line" Bin Code - OnValidate().
        // Fashion WHS

        WarehouseActivityLine_PT."Zone Code" := Bin_PT."Zone Code";
    end;

    /// <summary>
    /// VerifyFashionAttributesOnAfterGetItemVariant.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure VerifyFashionAttributesOnAfterGetItemVariant(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var ItemVariant_PT: Record "Item Variant"; var IsHandled_P: Boolean)
    begin
        // Übernommen aus TAB5767 "Warehouse Activity Line" Variant Code - OnValidate().
        // Fashion WHS
        VerifyFashionAttributes_FN(WarehouseActivityLine_PT, WarehouseActivityLine_PT.FieldNo(WarehouseActivityLine_PT."Variant Code"));

        IsHandled_P := true;
    end;

    #region [pmde]

    /// <summary>
    /// OnBeforeWhseActivHeaderInsert2.
    /// </summary>
    /// <param name="FirstWhseDocNo">Code[20].</param>
    /// <param name="LastWhseDocNo">Code[20].</param>
    /// <param name="CreatePickParameters">Temporary Record "Create Pick Parameters".</param>
    procedure OnBeforeWhseActivHeaderInsert2(FirstWhseDocNo: Code[20]; LastWhseDocNo: Code[20]; CreatePickParameters: Record "Create Pick Parameters" temporary)
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        NoPickingDocumentErr: Label 'No picking document found. Please check internal.';
    begin
        if CreatePickParameters."Whse. Document Type" <> CreatePickParameters."Whse. Document Type"::Pick then
            exit;
        WarehouseActivityHeader_LT.Reset();
        WarehouseActivityHeader_LT.SetRange(Type, WarehouseActivityHeader_LT.Type::Pick);
        WarehouseActivityHeader_LT.SetRange("No.", FirstWhseDocNo, LastWhseDocNo);
        if not WarehouseActivityHeader_LT.FindSet(true) then
            Error(NoPickingDocumentErr);

        SetValuesFromLineOnHeaders(WarehouseActivityHeader_LT);
    end;

    local procedure SetValuesFromLineOnHeaders(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        Location: Record Location;
        LocationCode: Code[10];
        NotCheckPutawayPick: Boolean;
    begin
        WarehouseActivityHeader_PT.FindSet();
        repeat
            LocationCode := WarehouseActivityHeader_PT."Location Code";
            if LocationCode <> Location.Code then
                Location.Get(LocationCode);

            OnBeforeCheckDirectedPutawayPick(Location, WarehouseActivityHeader_PT, NotCheckPutawayPick);
            if Location."Directed Put-away and Pick" or NotCheckPutawayPick then
                SetValuesFromLineOnHeader(WarehouseActivityHeader_PT);
            OnAfterSetValuesPerWhseActivity(WarehouseActivityHeader_PT, Location);
        until WarehouseActivityHeader_PT.Next() = 0;
    end;

    local procedure SetValuesFromLineOnHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        FirstLine_P: Boolean;
        HeaderIsChanged_L: Boolean;
    begin
        FirstLine_P := true;
        Clear(HeaderIsChanged_L);
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        WarehouseActivityLine_LT.SetFilter("Action Type", '%1|%2', WarehouseActivityLine_LT."Action Type"::Take, WarehouseActivityLine_LT."Action Type"::" ");
        WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");

        OnSetValuesFromLineOnHeaderAfterSetFilters(WarehouseActivityHeader_PT, WarehouseActivityLine_LT);

        WarehouseActivityLine_LT.FindSet(false);
        repeat
            SetShipmentDateOnHeader(WarehouseActivityHeader_PT, WarehouseActivityLine_LT, HeaderIsChanged_L);
            SetWhsDocumentOnHeader(WarehouseActivityHeader_PT, WarehouseActivityLine_LT, FirstLine_P, HeaderIsChanged_L);
        until WarehouseActivityLine_LT.Next() = 0;

        if HeaderIsChanged_L then
            WarehouseActivityHeader_PT.Modify();
    end;

    local procedure SetShipmentDateOnHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var HeaderIsChanged_P: Boolean)
    begin
        if WarehouseActivityHeader_PT."Shipment Date" = 0D then begin
            WarehouseActivityHeader_PT."Shipment Date" := WarehouseActivityLine_PT."Starting Date";
            HeaderIsChanged_P := true;
        end;

        if WarehouseActivityLine_PT."Starting Date" < WarehouseActivityHeader_PT."Shipment Date" then begin
            WarehouseActivityHeader_PT."Shipment Date" := WarehouseActivityLine_PT."Starting Date";
            HeaderIsChanged_P := true;
        end;
    end;

    local procedure SetWhsDocumentOnHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var FirstLine_P: Boolean; var HeaderIsChanged_P: Boolean)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        //wenn nur ein Whse Docu dann auf Kopf schreiben, ansonsten leeren und Multiorder
        if not FirstLine_P and (WarehouseActivityHeader_PT."BET FN Whse Document No" = '') then
            exit;

        if FirstLine_P then begin
            if WarehouseActivityHeader_PT."BET FN Whse Document No" = '' then begin
                WarehouseShipmentHeader_LT.Get(WarehouseActivityLine_PT."Whse. Document No.");

                WarehouseActivityHeader_PT."BET FN Whse Document Type" := WarehouseActivityLine_PT."Whse. Document Type".AsInteger();
                WarehouseActivityHeader_PT."BET FN Whse Document No" := WarehouseActivityLine_PT."Whse. Document No.";
                WarehouseActivityHeader_PT."BET FN Picking Type" := WarehouseShipmentHeader_LT."BET FN Picking Type";
                HeaderIsChanged_P := true;
                OnAfterFirstLineSetWhsDocumentOnHeader(WarehouseActivityHeader_PT, WarehouseActivityLine_PT, WarehouseShipmentHeader_LT);
            end;
            FirstLine_P := false;
        end;

        if (WarehouseActivityHeader_PT."BET FN Whse Document No" <> WarehouseActivityLine_PT."Whse. Document No.") then begin

            WarehouseActivityHeader_PT."BET FN Whse Document Type" := WarehouseActivityHeader_PT."BET FN Whse Document Type"::" ";
            WarehouseActivityHeader_PT."BET FN Whse Document No" := '';

            //Multi und Ein EinzelAuftrag sollten nicht vermischt werden
            WarehouseActivityLine_PT.TestField("Whse. Document Type", WarehouseActivityLine_PT."Whse. Document Type"::Shipment);
            WarehouseShipmentHeader_LT.Get(WarehouseActivityLine_PT."Whse. Document No.");

            if WarehouseActivityHeader_PT."BET FN Picking Type" = WarehouseActivityHeader_PT."BET FN Picking Type"::"Single Order" then
                WarehouseActivityHeader_PT."BET FN Picking Type" := WarehouseShipmentHeader_LT."BET FN Picking Type";
            WarehouseActivityHeader_PT.TestField("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type");
            HeaderIsChanged_P := true;

        end;
        OnAfterSetWhsDocumentOnHeader(WarehouseActivityHeader_PT, WarehouseActivityLine_PT, WarehouseShipmentHeader_LT, HeaderIsChanged_P);
    end;

    /// <summary>
    /// FillPickWkshLine.
    /// </summary>
    /// <param name="WarehouseActivityLine_PT">VAR Record "Warehouse Activity Line".</param>
    /// <param name="WhseWorksheetLine_PT">Record "Whse. Worksheet Line".</param>
    procedure FillPickWkshLine(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; WhseWorksheetLine_PT: Record "Whse. Worksheet Line")
    begin
        WarehouseActivityLine_PT."Starting Date" := WhseWorksheetLine_PT."Shipment Date";
    end;

    /// <summary>
    /// OnBeforeRunWhseCreatePick.
    /// </summary>
    /// <param name="WhseWorksheetLine_PT">VAR Record "Whse. Worksheet Line".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure OnBeforeRunWhseCreatePick(var WhseWorksheetLine_PT: Record "Whse. Worksheet Line"; var IsHandled_P: Boolean)
    begin
        CreateWhsePick(WhseWorksheetLine_PT);
        IsHandled_P := true;
    end;

    local procedure CreateWhsePick(var WhseWorksheetLine_PT: Record "Whse. Worksheet Line")
    var
        WkshPickLine_LT: Record "Whse. Worksheet Line";
        WhseCreatePick_LR: Report "Create Pick";
        AssignedID2: Code[50];
        MaxNoOfLines2: Integer;
        MaxNoOfSourceDoc2: Integer;
        SortPick2: Enum "Whse. Activity Sorting Method";
        PerDestination2: Boolean;
        PerItem2: Boolean;
        PerZone2: Boolean;
        PerBin2: Boolean;
        PerWhseDoc2: Boolean;
        PerDate2: Boolean;
        PrintPick2: Boolean;
        DoNotFillQtytoHandle2: Boolean;
        BreakbulkFilter2: Boolean;
        SortWhseActivity: Enum "Whse. Activity Sorting Method";
    begin
        WkshPickLine_LT.Copy(WhseWorksheetLine_PT);
        WhseCreatePick_LR.SetWkshPickLine(WkshPickLine_LT);
        SortPick2 := SortWhseActivity::"Bin Ranking";

        OnBeforeSetDefaultValues(AssignedID2, MaxNoOfLines2, MaxNoOfSourceDoc2, SortPick2, PerDestination2, PerItem2, PerZone2, PerBin2, PerWhseDoc2, PerDate2, PrintPick2, DoNotFillQtytoHandle2, BreakbulkFilter2);

        WhseCreatePick_LR.InitializeReport(
          AssignedID2,
          MaxNoOfLines2,
          MaxNoOfSourceDoc2,
          SortPick2,
          PerDestination2,
          PerItem2,
          PerZone2,
          PerBin2,
          PerWhseDoc2,
          PerDate2,
          PrintPick2,
          DoNotFillQtytoHandle2,
          BreakbulkFilter2);

        WhseCreatePick_LR.RunModal();
        if WhseCreatePick_LR.GetResultMessage() then
            WhseWorksheetLine_PT.AutofillQtyToHandle(WhseWorksheetLine_PT);
        Clear(WhseCreatePick_LR);

        WhseWorksheetLine_PT.Reset();
        WhseWorksheetLine_PT.SetCurrentKey("Worksheet Template Name", Name, "Location Code", "Sorting Sequence No.");
        WhseWorksheetLine_PT.FilterGroup(2);
        WhseWorksheetLine_PT.SetRange("Worksheet Template Name", WhseWorksheetLine_PT."Worksheet Template Name");
        WhseWorksheetLine_PT.SetRange(Name, WhseWorksheetLine_PT.Name);
        WhseWorksheetLine_PT.SetRange("Location Code", WhseWorksheetLine_PT."Location Code");
        WhseWorksheetLine_PT.FilterGroup(0);
    end;

    #endregion [pmde]

    /// <summary>
    /// HideMessage.
    /// </summary>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    [Obsolete('#48403 Pending removal - No longer needed (29.5)', '27.5')]
    procedure HideMessage(var IsHandled_P: Boolean)
    begin
        IsHandled_P := true;
    end;

    procedure ValidateItemNo2_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if WarehouseActivityLine_PT."BET FN Item No 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", WarehouseActivityLine_PT."BET FN Item No 2");
            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                WarehouseActivityLine_PT.Validate("Item No.", Item_LT."No.")
            else
                Error(NoIsNotUniqueErr);
        end;
    end;

    procedure ValidateGTINCode(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var xWarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
        WarehouseActivityLineBuffer: Record "Warehouse Activity Line";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        if (WarehouseActivityLine_PT."BET FN GTIN Code" <> '') and (WarehouseActivityLine_PT."BET FN GTIN Code" <> xWarehouseActivityLine_PT."BET FN GTIN Code") then begin
            BETFNFashionCheckMgt.CheckGTINCode(WarehouseActivityLine_PT."BET FN GTIN Code", true);

            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", WarehouseActivityLine_PT."BET FN GTIN Code");
            ItemReference.FindFirst();  // must exist

            case ItemReference."Reference Type" of
                "Item Reference Type"::"BET FN GTIN":
                    begin
                        ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");
                        WarehouseActivityLineBuffer := WarehouseActivityLine_PT;
                        WarehouseActivityLine_PT.Validate("Item No.", ItemReference."Item No.");
                        WarehouseActivityLine_PT.Validate("Variant Code", ItemReference."Variant Code");
                        WarehouseActivityLine_PT."BET FN GTIN Code" := WarehouseActivityLineBuffer."BET FN GTIN Code";
                    end;
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFirstLineSetWhsDocumentOnHeader(var WarehouseActivityHeader: Record "Warehouse Activity Header"; WarehouseActivityLine: Record "Warehouse Activity Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnAfterSetWhsDocumentOnHeader(var WarehouseActivityHeader: Record "Warehouse Activity Header"; WarehouseActivityLine: Record "Warehouse Activity Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var HeaderIsChanged: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckDirectedPutawayPick(Location: Record Location; WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var NotCheckPutawayPick: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetValuesPerWhseActivity(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; Location: Record Location)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetDefaultValues(var AssignedID2: Code[50]; var MaxNoOfLines2: Integer; var MaxNoOfSourceDoc2: Integer; var SortPick2: Enum Microsoft.Warehouse.Activity."Whse. Activity Sorting Method"; var PerDestination2: Boolean; var PerItem2: Boolean; var PerZone2: Boolean; var PerBin2: Boolean; var PerWhseDoc2: Boolean; var PerDate2: Boolean; var PrintPick2: Boolean; var DoNotFillQtytoHandle2: Boolean; var BreakbulkFilter2: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetValuesFromLineOnHeaderAfterSetFilters(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line")
    begin
    end;

}


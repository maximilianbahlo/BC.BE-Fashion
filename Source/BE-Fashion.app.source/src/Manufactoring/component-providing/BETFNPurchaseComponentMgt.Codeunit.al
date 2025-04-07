/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407730 "BET FN Purchase Component Mgt"
{
    Access = Public;

    /// <summary>
    /// CreateOrUpdateProductionCompLine.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="RunTrigger_P">Boolean.</param>
    [Obsolete('Replaced by CreateOrUpdateProductionCompLine2()', '22.0')]
    procedure CreateOrUpdateProductionCompLine(var PurchaseLine_PT: Record "Purchase Line"; var xPurchaseLine_PT: Record "Purchase Line"; RunTrigger_P: Boolean)
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        Item_LT: Record Item;
        ProductionBOMHeader_LT: Record "Production BOM Header";
        ProductionBOMLine_LT: Record "Production BOM Line";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        CancelQtyChange_L: Boolean;
        OverShipQtyChange_L: Boolean;
        QtyChange_L: Boolean;
        LineNo_L: Integer;
    begin

        if PurchaseLine_PT."Document Type" <> PurchaseLine_PT."Document Type"::Order then
            exit;

        if (PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item) and (xPurchaseLine_PT.Type <> xPurchaseLine_PT.Type::Item) then
            exit;

        if not ProvidingSetup_LT.Get() then
            exit;

        if not ProvidingSetup_LT."Component Providing active" then
            exit;

        if (PurchaseLine_PT.Type <> xPurchaseLine_PT.Type) or
           (PurchaseLine_PT."No." <> xPurchaseLine_PT."No.") or
           (PurchaseLine_PT."Variant Code" <> xPurchaseLine_PT."Variant Code")
        then
            DeleteProductionCompLine(PurchaseLine_PT, true, true);

        if (PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item) or
           (PurchaseLine_PT."No." = '') or
           (PurchaseLine_PT."Variant Code" = '')
        then
            exit;

        Item_LT.Get(PurchaseLine_PT."No.");
        if Item_LT."Production BOM No." = '' then
            exit;

        ProductionBOMHeader_LT.Get(Item_LT."Production BOM No.");
        ProductionBOMHeader_LT.TestField("BET FN Model No", Item_LT."No.");
        ProductionBOMHeader_LT.TestField("Unit of Measure Code", PurchaseLine_PT."Unit of Measure Code");

        ProductionBOMLine_LT.Reset();
        ProductionBOMLine_LT.SetRange("Production BOM No.", ProductionBOMHeader_LT."No.");
        ProductionBOMLine_LT.SetRange("Version Code", '');   //Achtung
        ProductionBOMLine_LT.SetRange("BET FN Model No", PurchaseLine_PT."No.");
        ProductionBOMLine_LT.SetRange("BET FN Model Variant", PurchaseLine_PT."Variant Code");
        ProductionBOMLine_LT.SetRange("BET FN Will Be Provided", true);
        ProductionBOMLine_LT.SetRange("BET FN Base BOM", false);
        if not ProductionBOMLine_LT.FindSet(true) then
            exit;

        Clear(LineNo_L);
        PurchaseComponentLine_LT.Reset();
        PurchaseComponentLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseComponentLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseComponentLine_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        if PurchaseComponentLine_LT.FindLast() then
            LineNo_L := PurchaseComponentLine_LT."Line No.";

        repeat
            PurchaseComponentLine_LT.Reset();
            PurchaseComponentLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
            PurchaseComponentLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
            PurchaseComponentLine_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
            PurchaseComponentLine_LT.SetRange("Production BOM No.", ProductionBOMLine_LT."Production BOM No.");
            PurchaseComponentLine_LT.SetRange("Production BOM Version Code", ProductionBOMLine_LT."Version Code");
            PurchaseComponentLine_LT.SetRange("Production BOM Line No.", ProductionBOMLine_LT."Line No.");
            if not PurchaseComponentLine_LT.FindFirst() then begin
                LineNo_L += 10000;

                PurchaseComponentLine_LT.Reset();
                PurchaseComponentLine_LT.Init();
                PurchaseComponentLine_LT."Document Type" := PurchaseLine_PT."Document Type";
                PurchaseComponentLine_LT."Document No." := PurchaseLine_PT."Document No.";
                PurchaseComponentLine_LT."Document Line No." := PurchaseLine_PT."Line No.";
                PurchaseComponentLine_LT."Line No." := LineNo_L;
                PurchaseComponentLine_LT.Insert(true);

                PurchaseComponentLine_LT."Production BOM No." := ProductionBOMLine_LT."Production BOM No.";
                PurchaseComponentLine_LT."Production BOM Version Code" := ProductionBOMLine_LT."Version Code";
                PurchaseComponentLine_LT."Production BOM Line No." := ProductionBOMLine_LT."Line No.";

                PurchaseComponentLine_LT.Validate("Item No.", ProductionBOMLine_LT."No.");
                PurchaseComponentLine_LT.Validate("Variant Code", ProductionBOMLine_LT."Variant Code");
                PurchaseComponentLine_LT."Manual changed" := false;
                PurchaseComponentLine_LT."Component Quantity" := ProductionBOMLine_LT."Quantity per";
                PurchaseComponentLine_LT."Original Component Quantity" := PurchaseComponentLine_LT."Component Quantity";
                PurchaseComponentLine_LT.Validate("Component Quantity");
                PurchaseComponentLine_LT.Modify();
            end;

            Clear(QtyChange_L);
            Clear(CancelQtyChange_L);
            Clear(OverShipQtyChange_L);

            if not PurchaseComponentLine_LT."Manual changed" then
                QtyChange_L := PurchaseLine_PT.Quantity <> xPurchaseLine_PT.Quantity;

            if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                CancelQtyChange_L := PurchaseLine_PT."BET FN Canceled Quantity" <> xPurchaseLine_PT."BET FN Canceled Quantity"
            else
                CancelQtyChange_L := PurchaseLine_PT."BET FN Quantity Canceled" <> xPurchaseLine_PT."BET FN Quantity Canceled";

            if BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
                OverShipQtyChange_L := PurchaseLine_PT."Over-Receipt Quantity" <> xPurchaseLine_PT."Over-Receipt Quantity"
            else
                OverShipQtyChange_L := PurchaseLine_PT."BET FN Quantity To Overship" <> xPurchaseLine_PT."BET FN Quantity To Overship";

            if QtyChange_L or CancelQtyChange_L or OverShipQtyChange_L then begin
                if not (CancelQtyChange_L or OverShipQtyChange_L) then begin
                    PurchaseComponentLine_LT.TestField("Quantity Provided", 0);
                    PurchaseComponentLine_LT.TestField("Consumed Quantity", 0);
                end;
                PurchaseComponentLine_LT."Purchase Quantity" := PurchaseLine_PT.Quantity;
                PurchaseComponentLine_LT."Purchase Quantity (Base)" := PurchaseLine_PT."Quantity (Base)";
                PurchaseComponentLine_LT."Purchase Outstanding Qty." := PurchaseLine_PT."Outstanding Quantity";
                PurchaseComponentLine_LT."Purch. Outstanding Qty. (Base)" := PurchaseLine_PT."Outstanding Qty. (Base)";

                if CancelQtyChange_L then
                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                        PurchaseComponentLine_LT."Canceled Qty. to Provide" := PurchaseComponentLine_LT."Component Quantity" * PurchaseLine_PT."BET FN Canceled Quantity"
                    else
                        PurchaseComponentLine_LT."Canceled Qty. to Provide" := PurchaseComponentLine_LT."Component Quantity" * PurchaseLine_PT."BET FN Quantity Canceled";

                PurchaseComponentLine_LT.Validate("Component Quantity");
                PurchaseComponentLine_LT.Modify();
            end;
        until ProductionBOMLine_LT.Next() = 0;
    end;

    /// <summary>
    /// CreateOrUpdateProductionCompLine2.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="xPurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure CreateOrUpdateProductionCompLine2(var PurchaseLine_PT: Record "Purchase Line"; var xPurchaseLine_PT: Record "Purchase Line"; CurrFieldNo: Integer)
    var

        ProvidingSetup_LT: Record "BET FN Providing Setup";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        BomComponent: Record "BOM Component";
        Item_LT: Record Item;
        ProductionBOMHeader_LT: Record "Production BOM Header";
        ProductionBOMLine_LT: Record "Production BOM Line";
        ExistPurchCompLine: Boolean;
        IsHandled: Boolean;
        OnlyQtyIsChanged: Boolean;
    begin
        //Änderung erfolgt im falschen Mandanten, und muss nicht ausgeführt werden
        if (PurchaseLine_PT."BET FN Intercompany Dest No" <> '') and (PurchaseLine_PT."BET FN Intercompany Dest Co" = CompanyName()) then
            exit;

        if PurchaseLine_PT."Document Type" <> PurchaseLine_PT."Document Type"::Order then
            exit;

        if (PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item) and (xPurchaseLine_PT.Type <> xPurchaseLine_PT.Type::Item) then
            exit;

        if not ProvidingSetup_LT.Get() then
            exit;

        if not ProvidingSetup_LT."Component Providing active" then
            exit;

        //if Changed the Item Attributes, then delete the production bom line
        if CurrFieldNo in [PurchaseLine_PT.FieldNo("Variant Code"), PurchaseLine_PT.FieldNo("BET FN Colour"),
                           PurchaseLine_PT.FieldNo("BET FN Size"), PurchaseLine_PT.FieldNo("BET FN Size Run")
                           , PurchaseLine_PT.FieldNo("No.")]
        then
            if PurchaseLine_PT."Variant Code" <> xPurchaseLine_PT."Variant Code" then
                DeleteProductionCompLine(PurchaseLine_PT, true, false);

        if (PurchaseLine_PT."No." = '') or (PurchaseLine_PT."Variant Code" = '') then
            exit;

        //exists Purchase component lines, then only updated the qty. values 
        PurchaseComponentLine_LT.Reset();
        PurchaseComponentLine_LT.SetCurrentKey("Document Type", "Document No.", "Document Line No.", "Line No.");
        PurchaseComponentLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseComponentLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseComponentLine_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        ExistPurchCompLine := not PurchaseComponentLine_LT.IsEmpty();

        if (PurchaseLine_PT.Type = xPurchaseLine_PT.Type) and
            (PurchaseLine_PT."No." = xPurchaseLine_PT."No.") and
            (PurchaseLine_PT."Variant Code" = xPurchaseLine_PT."Variant Code") and
            (PurchaseLine_PT.Quantity = xPurchaseLine_PT.Quantity) and
            (ExistPurchCompLine)
        then
            exit;

        OnlyQtyIsChanged := (PurchaseLine_PT.Type = xPurchaseLine_PT.Type) and
                         (PurchaseLine_PT."No." = xPurchaseLine_PT."No.") and
                         (PurchaseLine_PT."Variant Code" = xPurchaseLine_PT."Variant Code") and
                         (PurchaseLine_PT.Quantity <> xPurchaseLine_PT.Quantity) and
                         (ExistPurchCompLine);

        if OnlyQtyIsChanged then begin
            UpdateValuesPerPurchaseLineOnPurchCompLine(PurchaseLine_PT, xPurchaseLine_PT);
            exit;
        end;

        if (PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item) or
           (PurchaseLine_PT."No." = '') or
           (PurchaseLine_PT."Variant Code" = '')
        then
            exit;

        Item_LT.Get(PurchaseLine_PT."No.");

        if not ProvidingSetup_LT."Enable Standard Bom Component" then
            if Item_LT."Production BOM No." = '' then
                exit;

        IsHandled := false;
        OnAfterCheckBeforeStart(PurchaseLine_PT, IsHandled);
        if IsHandled then
            exit;

        if ProvidingSetup_LT."Enable Standard Bom Component" then
            CreatePurchCompFromBomComponent(BomComponent, PurchaseLine_PT, xPurchaseLine_PT)
        else
            CreatePurchCompFromProductionBOMHeader(ProductionBOMHeader_LT, ProductionBOMLine_LT, PurchaseLine_PT, xPurchaseLine_PT, Item_LT)

    end;

    /// <summary>
    /// DeleteProductionCompLine.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CheckProviding_P">Boolean.</param>
    /// <param name="RunTrigger_P">Boolean.</param>
    procedure DeleteProductionCompLine(var PurchaseLine_PT: Record "Purchase Line"; CheckProviding_P: Boolean; RunTrigger_P: Boolean)
    var
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        CannotDeleteErr: Label 'There is at least one component provided. It is not possible to delete.';
    begin

        PurchaseComponentLine_LT.Reset();
        PurchaseComponentLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseComponentLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseComponentLine_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        if CheckProviding_P and (PurchaseLine_PT.Quantity <> 0) then begin
            PurchaseComponentLine_LT.SetFilter("Quantity Provided", '<>%1', 0);
            if not PurchaseComponentLine_LT.IsEmpty() then begin
                PurchaseComponentLine_LT.FindFirst();
                Error(CannotDeleteErr);
            end;
            PurchaseComponentLine_LT.SetRange("Quantity Provided");
        end;
        if not PurchaseComponentLine_LT.IsEmpty() then
            PurchaseComponentLine_LT.DeleteAll(RunTrigger_P);
    end;

    /// <summary>
    /// CopyComponentLine.
    /// </summary>
    /// <param name="PurchaseComponentLine_PT">Record "BET FN Purchase Component Line".</param>
    /// <param name="AskConfirm_P">Boolean.</param>
    procedure CopyComponentLine(PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; AskConfirm_P: Boolean)
    var
        NEWPurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        PurchaseLine_LT: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        LineNo_L: Integer;
        CopyComponentQst: Label 'Do You really want to copy the component "%1" to all other lines of purchase order "%2"?', Comment = '%1, %2';
    begin

        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(CopyComponentQst, PurchaseComponentLine_PT."Item No.", PurchaseComponentLine_PT."Document No."), false) then
                exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseComponentLine_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseComponentLine_PT."Document No.");
        PurchaseLine_LT.SetFilter("Line No.", '<>%1', PurchaseComponentLine_PT."Document Line No.");
        PurchaseLine_LT.FindSet(true);
        repeat
            Clear(LineNo_L);
            NEWPurchaseComponentLine_LT.Reset();
            NEWPurchaseComponentLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type");
            NEWPurchaseComponentLine_LT.SetRange("Document No.", PurchaseLine_LT."Document No.");
            NEWPurchaseComponentLine_LT.SetRange("Document Line No.", PurchaseLine_LT."Line No.");
            if NEWPurchaseComponentLine_LT.FindLast() then
                LineNo_L := NEWPurchaseComponentLine_LT."Line No.";

            NEWPurchaseComponentLine_LT.Reset();

            LineNo_L += 10000;

            NEWPurchaseComponentLine_LT.Init();
            NEWPurchaseComponentLine_LT := PurchaseComponentLine_PT;
            NEWPurchaseComponentLine_LT."Document Line No." := PurchaseLine_LT."Line No.";
            NEWPurchaseComponentLine_LT."Line No." := LineNo_L;
            NEWPurchaseComponentLine_LT."Manual Created" := false;
            NEWPurchaseComponentLine_LT.Insert(true);

            NEWPurchaseComponentLine_LT."Quantity Provided" := 0;
            NEWPurchaseComponentLine_LT."Consumed Quantity" := 0;
            NEWPurchaseComponentLine_LT."Quantity Provided not Consumed" := 0;
            if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                NEWPurchaseComponentLine_LT."Canceled Qty. to Provide" := NEWPurchaseComponentLine_LT."Component Quantity" * PurchaseLine_LT."BET FN Canceled Quantity"
            else
                NEWPurchaseComponentLine_LT."Canceled Qty. to Provide" := NEWPurchaseComponentLine_LT."Component Quantity" * PurchaseLine_LT."BET FN Quantity Canceled";

            NEWPurchaseComponentLine_LT."Original Component Quantity" := NEWPurchaseComponentLine_LT."Component Quantity";
            NEWPurchaseComponentLine_LT.Validate("Component Quantity");
            NEWPurchaseComponentLine_LT.Modify();

        until PurchaseLine_LT.Next() = 0;
    end;

    /// <summary>
    /// GetComponentProvidings.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure GetComponentProvidings(PurchaseHeader_PT: Record "Purchase Header")
    var
        BETFNComponentProvDtlLn: Record "BET FN Component Prov Dtl Ln";
        BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr";
    begin

        Clear(BETFNComponentProvidingHdr);

        BETFNComponentProvDtlLn.Reset();
#pragma warning disable AA0210
        BETFNComponentProvDtlLn.SetRange("Purch. Comp. Document Type", PurchaseHeader_PT."Document Type");
        BETFNComponentProvDtlLn.SetRange("Purch. Comp. Document No.", PurchaseHeader_PT."No.");
#pragma warning restore AA0210
        BETFNComponentProvDtlLn.FindSet(false);
        repeat
            BETFNComponentProvDtlLn.SetRange("Document No.", BETFNComponentProvDtlLn."Document No.");

            BETFNComponentProvidingHdr.Get(BETFNComponentProvDtlLn."Document No.");
            BETFNComponentProvidingHdr.Mark(true);

            BETFNComponentProvDtlLn.FindLast();
            BETFNComponentProvDtlLn.SetRange("Document No.");

        until BETFNComponentProvDtlLn.Next() = 0;

        BETFNComponentProvidingHdr.MarkedOnly(true);

        Page.RunModal(0, BETFNComponentProvidingHdr);
    end;

    /// <summary>
    /// GetPurchPrice.
    /// </summary>
    /// <param name="PurchOrderComponent_PT">VAR Record "BET FN Purchase Component Line".</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetPurchPrice(var PurchOrderComponent_PT: Record "BET FN Purchase Component Line"): Decimal
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        KeyDataCalcMgt_LC: Codeunit "BET FN Key Data Calculate Mgt";
        DecimalBuffer_L: Decimal;
    begin
        ItemJournalLine_LT.Init();
        ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::"Positive Adjmt.";
        ItemJournalLine_LT."Item No." := PurchOrderComponent_PT."Item No.";
        ItemJournalLine_LT."Variant Code" := PurchOrderComponent_PT."Variant Code";
        ItemJournalLine_LT."Location Code" := PurchOrderComponent_PT."Component Location Code";

        Clear(KeyDataCalcMgt_LC);
        Clear(DecimalBuffer_L);
        KeyDataCalcMgt_LC.GetAverageUnitCostForItemJnlLine(ItemJournalLine_LT, 0, DecimalBuffer_L);
        /*
        ItemVariant_LT.Get("Item No.","Variant Code");

        PurchaseLine2_LT.Get(PurchOrderComponent_PT."Document Type",PurchOrderComponent_PT."Document No.",PurchOrderComponent_PT."Document Line No.");
        Vendor_LT.Get("Component Buy-from Vendor No.");
        PurchPriceCalcMgt_LC.GetPurchPrice_FN(PurchaseLine_LT,
                                               "Component Buy-from Vendor No.",
                                               "Item No.",
                                               ItemVariant_LT,
                                               Vendor_LT."Currency Code",
                                               "Providing Date",
                                               "Unit of Measure Code",
                                               PurchaseLine2_LT.Season);
        DecimalBuffer_L := PurchaseLine_LT."Direct Unit Cost";
        */
        PurchOrderComponent_PT.Validate(PurchOrderComponent_PT."Unit Cost (LCY)", DecimalBuffer_L);

        exit(PurchOrderComponent_PT."Unit Cost (LCY)");


    end;

    /// <summary>
    /// UnitCostDeployBom.
    /// </summary>
    /// <param name="PurchOrderComponent_PT">VAR Record "BET FN Purchase Component Line".</param>
    /// <returns>Return variable UnitCostLCY_R of type Decimal.</returns>
    procedure UnitCostDeployBom(var PurchOrderComponent_PT: Record "BET FN Purchase Component Line") UnitCostLCY_R: Decimal
    var
        Item_LT: Record Item;
        UpperLevelItem_LT: Record Item;
        ProductionBOMHeader_LT: Record "Production BOM Header";
        ProductionBOMLine_LT: array[99] of Record "Production BOM Line";
        VersionMgt_LC: Codeunit VersionManagement;
        NoList_L: array[99] of Code[20];
        VersionCode_L: array[99] of Code[20];
        Quantity_L: array[99] of Decimal;
        Level_L: Integer;
        NoListType_L: array[99] of Option Item,"Production BOM";
    begin
        Item_LT.Get(PurchOrderComponent_PT."Item No.");

        Level_L := 1;
        UnitCostLCY_R := 0;
        if Item_LT."Production BOM No." <> '' then begin
            ProductionBOMHeader_LT.Get(Item_LT."Production BOM No.");
            VersionCode_L[Level_L] :=
              VersionMgt_LC.GetBOMVersion(Item_LT."Production BOM No.", PurchOrderComponent_PT."Providing Date", false);
            Clear(ProductionBOMLine_LT);
            ProductionBOMLine_LT[Level_L]."Production BOM No." := Item_LT."Production BOM No.";
            ProductionBOMLine_LT[Level_L].SetRange("Production BOM No.", Item_LT."Production BOM No.");
            ProductionBOMLine_LT[Level_L].SetRange("Version Code", VersionCode_L[Level_L]);
            ProductionBOMLine_LT[Level_L].SetRange("BET FN Base BOM", false);
            ProductionBOMLine_LT[Level_L].SetRange("BET FN Model Variant", PurchOrderComponent_PT."Variant Code");
            ProductionBOMLine_LT[Level_L].SetFilter("Starting Date", '%1|..%2', 0D, PurchOrderComponent_PT."Providing Date");
            ProductionBOMLine_LT[Level_L].SetFilter("Ending Date", '%1|%2..', 0D, PurchOrderComponent_PT."Providing Date");
            NoList_L[Level_L] := Item_LT."No.";
            NoListType_L[Level_L] := NoListType_L[Level_L] ::Item;
            Quantity_L[Level_L] := GetQtyPerLevel(Item_LT, VersionCode_L[Level_L]);
            UpperLevelItem_LT := Item_LT;
            UnitCostLCY_R := GetPurchPrice(PurchOrderComponent_PT) * PurchOrderComponent_PT."Component Quantity";
            while UnitCostBOMLoop(Level_L, ProductionBOMLine_LT, NoListType_L, UpperLevelItem_LT, NoList_L,
                                  VersionCode_L, PurchOrderComponent_PT, Item_LT, Quantity_L, UnitCostLCY_R) do;
        end else
            UnitCostLCY_R := GetPurchPrice(PurchOrderComponent_PT);
    end;

    local procedure UnitCostBOMLoop(var Level_P: Integer; var ProductionBOMLine_PT: array[99] of Record "Production BOM Line"; var NoListType_P: array[99] of Option Item,"Production BOM"; var UpperLevelItem_PT: Record Item; var NoList_P: array[99] of Code[20]; var VersionCode_P: array[99] of Code[20]; PurchOrderComponent_PT: Record "BET FN Purchase Component Line"; Item_PT: Record Item; var Quantity_P: array[99] of Decimal; var UnitCostLCY_P: Decimal): Boolean
    var
        CompItem_LT: Record Item;
        UOMMgt_LC: Codeunit "Unit of Measure Management";
        VersionMgt_LC: Codeunit VersionManagement;
        UoM_L: Code[10];
        BOMQty_L: Decimal;
        QtyPerUnitOfMeasure_L: Decimal;
        NextLevel_L: Integer;
    begin
        while ProductionBOMLine_PT[Level_P].Next() = 0 do begin
            Level_P -= 1;
            if Level_P < 1 then
                exit(false);
            if NoListType_P[Level_P] = NoListType_P[Level_P] ::Item then
                UpperLevelItem_PT.Get(NoList_P[Level_P])
            else
                UpperLevelItem_PT."Production BOM No." := NoList_P[Level_P];
            ProductionBOMLine_PT[Level_P].SetRange("Production BOM No.", UpperLevelItem_PT."Production BOM No.");
            ProductionBOMLine_PT[Level_P].SetRange("Version Code", VersionCode_P[Level_P]);
        end;

        NextLevel_L := Level_P;
        Clear(CompItem_LT);
        QtyPerUnitOfMeasure_L := 1;
        UoM_L := '';
        case ProductionBOMLine_PT[Level_P].Type of
            ProductionBOMLine_PT[Level_P].Type::Item:
                begin
                    CompItem_LT.Get(ProductionBOMLine_PT[Level_P]."No.");
                    if CompItem_LT."Production BOM No." <> '' then begin
                        NextLevel_L := Level_P + 1;
                        Clear(ProductionBOMLine_PT[NextLevel_L]);
                        NoList_P[NextLevel_L] := CompItem_LT."No.";
                        VersionCode_P[NextLevel_L] :=
                          VersionMgt_LC.GetBOMVersion(CompItem_LT."Production BOM No.",
                          PurchOrderComponent_PT."Providing Date", false);
                        ProductionBOMLine_PT[NextLevel_L].SetRange("Production BOM No.", CompItem_LT."Production BOM No.");
                        ProductionBOMLine_PT[NextLevel_L].SetRange("Version Code", VersionCode_P[NextLevel_L]);
                        ProductionBOMLine_PT[NextLevel_L].SetRange("BET FN Base BOM", false);
                        ProductionBOMLine_PT[NextLevel_L].SetRange("BET FN Model Variant", PurchOrderComponent_PT."Variant Code");
                        UoM_L := VersionMgt_LC.GetBOMUnitOfMeasure(CompItem_LT."Production BOM No.", VersionCode_P[NextLevel_L]);
                        QtyPerUnitOfMeasure_L :=
                          UOMMgt_LC.GetQtyPerUnitOfMeasure(Item_PT, Item_PT."Base Unit of Measure") /
                          UOMMgt_LC.GetQtyPerUnitOfMeasure(CompItem_LT, UoM_L);
                    end else
                        UoM_L := ProductionBOMLine_PT[NextLevel_L]."Unit of Measure Code";  //!!!
                end;
            ProductionBOMLine_PT[Level_P].Type::"Production BOM":
                begin
                    NextLevel_L := Level_P + 1;
                    Clear(ProductionBOMLine_PT[NextLevel_L]);
                    NoListType_P[NextLevel_L] := NoListType_P[NextLevel_L] ::"Production BOM";
                    NoList_P[NextLevel_L] := ProductionBOMLine_PT[Level_P]."No.";
                    VersionCode_P[NextLevel_L] := VersionMgt_LC.GetBOMVersion(ProductionBOMLine_PT[Level_P]."No.",
                                                                              PurchOrderComponent_PT."Providing Date", false);
                    ProductionBOMLine_PT[NextLevel_L].SetRange("Production BOM No.", NoList_P[NextLevel_L]);
                    ProductionBOMLine_PT[NextLevel_L].SetRange("Version Code", VersionCode_P[NextLevel_L]);
                end;
        end;

        if NextLevel_L <> Level_P then
            Quantity_P[NextLevel_L] := ProductionBOMLine_PT[NextLevel_L - 1].Quantity * QtyPerUnitOfMeasure_L * Quantity_P[Level_P];

        BOMQty_L := Quantity_P[Level_P] * QtyPerUnitOfMeasure_L * ProductionBOMLine_PT[Level_P].Quantity;

        if (ProductionBOMLine_PT[Level_P].Type = ProductionBOMLine_PT[Level_P].Type::Item) and
           (ProductionBOMLine_PT[Level_P]."BET FN Will Be Provided") then begin

            PurchOrderComponent_PT."Component Buy-from Vendor No." := CompItem_LT."Vendor No.";
            PurchOrderComponent_PT."Item No." := CompItem_LT."No.";
            PurchOrderComponent_PT."Variant Code" := ProductionBOMLine_PT[Level_P]."Variant Code";
            PurchOrderComponent_PT."Unit of Measure Code" := UoM_L;
            PurchOrderComponent_PT.Quantity := BOMQty_L;
            PurchOrderComponent_PT."Quantity (Base)" := ProductionBOMLine_PT[Level_P].Quantity * Quantity_P[Level_P];
            PurchOrderComponent_PT."Qty. per Unit of Measure" := QtyPerUnitOfMeasure_L;
            PurchOrderComponent_PT."Production BOM No." := CompItem_LT."Production BOM No.";
            UnitCostLCY_P += (GetPurchPrice(PurchOrderComponent_PT) * ProductionBOMLine_PT[Level_P]."Quantity per");
        end;

        Level_P := NextLevel_L;
        if CompItem_LT."Production BOM No." <> '' then
            UpperLevelItem_PT := CompItem_LT;
        exit(true);
    end;

    local procedure GetQtyPerLevel(Item_PT: Record Item; VersionCodePerLevel_P: Code[10]): Decimal
    var
        UOMMgt_LC: Codeunit "Unit of Measure Management";
        VersionMgt_LC: Codeunit VersionManagement;
    begin
        exit(UOMMgt_LC.GetQtyPerUnitOfMeasure(Item_PT, Item_PT."Base Unit of Measure") /
             UOMMgt_LC.GetQtyPerUnitOfMeasure(Item_PT,
               VersionMgt_LC.GetBOMUnitOfMeasure(Item_PT."Production BOM No.", VersionCodePerLevel_P)));
    end;

    /// <summary>
    /// UpdatePurchHeaderComponentCost.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="CalledFromRelease_P">Boolean.</param>
    procedure UpdatePurchHeaderComponentCost(PurchaseHeader_PT: Record "Purchase Header"; CalledFromRelease_P: Boolean)
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        PurchaseLine_LT: Record "Purchase Line";
    begin
        if not ProvidingSetup_LT.Get() then
            exit;
        if not ProvidingSetup_LT."Component Providing active" then
            exit;

        if CalledFromRelease_P then
            if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice then
                exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        if PurchaseLine_LT.FindSet(true) then
            repeat
                UpdatePurchLineComponentCost(PurchaseLine_LT);
            until PurchaseLine_LT.Next() = 0;
    end;

    /// <summary>
    /// UpdatePurchLineComponentCost.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure UpdatePurchLineComponentCost(var PurchaseLine_PT: Record "Purchase Line")
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        PurchOrderComponent_LT: Record "BET FN Purchase Component Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        OrderLine_LT: Record "Purchase Line";
        CompCost_L: Decimal;
    begin

        if not ProvidingSetup_LT.Get() then
            exit;

        if not ProvidingSetup_LT."Component Providing active" then
            exit;

        if PurchaseLine_PT.Quantity = 0 then
            exit;

        CompCost_L := 0;

        PurchOrderComponent_LT.Reset();
        if PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice then begin
            if PurchaseLine_PT."Receipt No." <> '' then begin
                PurchRcptLine_LT.Get(PurchaseLine_PT."Receipt No.", PurchaseLine_PT."Receipt Line No.");
                OrderLine_LT.Get(OrderLine_LT."Document Type"::Order,
                                  PurchRcptLine_LT."Order No.",
                                  PurchRcptLine_LT."Order Line No.");
                PurchOrderComponent_LT.SetRange("Document Type", OrderLine_LT."Document Type");
                PurchOrderComponent_LT.SetRange("Document No.", OrderLine_LT."Document No.");
                PurchOrderComponent_LT.SetRange("Document Line No.", OrderLine_LT."Line No.");
            end else
                exit;
        end else begin
            PurchOrderComponent_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
            PurchOrderComponent_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
            PurchOrderComponent_LT.SetRange("Document Line No.", PurchaseLine_PT."Line No.");
        end;

        if PurchOrderComponent_LT.FindSet() then
            repeat
                PurchOrderComponent_LT.TestField("Item No.");
                PurchOrderComponent_LT.TestField("Variant Code");

                //noch einmal Preisfindung
                PurchOrderComponent_LT."Unit Cost last Invoice (LCY)" := UnitCostDeployBom(PurchOrderComponent_LT);
                // statt: PurchOrderComponent_LT."Unit Amount last Invoice (LCY)" := PurchOrderComponent_LT."Component Quantity" * PurchaseLine_PT.Quantity * PurchOrderComponent_LT."Unit Cost last Invoice (LCY)";
                PurchOrderComponent_LT."Unit Amount last Invoice (LCY)" := PurchOrderComponent_LT."Component Quantity" * PurchOrderComponent_LT."Unit Cost last Invoice (LCY)";
                if PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice then
                    PurchOrderComponent_LT.Modify();

                CompCost_L += PurchOrderComponent_LT."Unit Amount last Invoice (LCY)";
            until PurchOrderComponent_LT.Next() = 0;

        if CompCost_L <> 0 then begin
            PurchaseLine_PT.Validate("BET FN Component Price LCY", CompCost_L);
            PurchaseLine_PT.Modify();
        end;
    end;

    /// <summary>
    /// InitValuesFromPurchaseLine.
    /// </summary>
    /// <param name="BETFNPurchaseComponentLine">VAR Record "BET FN Purchase Component Line".</param>
    /// <param name="PurchaseLine">Record "Purchase Line".</param>
    /// <param name="RunTrigger">Boolean.</param>
    procedure InitValuesFromPurchaseLine(var BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; PurchaseLine: Record "Purchase Line"; RunTrigger: Boolean)
    var
        ProvidingSetup: Record "BET FN Providing Setup";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        Vendor: Record Vendor;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin

        ProvidingSetup.Get();
        if ProvidingSetup."Prod. Component Location Code" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup.FieldNo("Prod. Component Location Code"));

        if BETFNPurchaseComponentLine."Manual Created" then
            PurchaseLine.Get(BETFNPurchaseComponentLine."Document Type", BETFNPurchaseComponentLine."Document No.", BETFNPurchaseComponentLine."Document Line No."); //Line are exists

        Vendor.Get(PurchaseLine."Buy-from Vendor No.");
        Vendor.TestField("BET FN Prodctn Comp Loc Code");

        BETFNPurchaseComponentLine."Purchase Quantity" := PurchaseLine.Quantity;
        BETFNPurchaseComponentLine."Purchase Quantity (Base)" := PurchaseLine."Quantity (Base)";
        BETFNPurchaseComponentLine."Purchase Outstanding Qty." := PurchaseLine."Outstanding Quantity";
        BETFNPurchaseComponentLine."Purch. Outstanding Qty. (Base)" := PurchaseLine."Outstanding Qty. (Base)";
        BETFNPurchaseComponentLine."Providing Date" := PurchaseLine."BET FN Component Providing D";
        BETFNPurchaseComponentLine."Component Location Code" := ProvidingSetup."Prod. Component Location Code";
        BETFNPurchaseComponentLine."Vendor Component Location Code" := Vendor."BET FN Prodctn Comp Loc Code";
        BETFNPurchaseComponentLine."Model No." := PurchaseLine."No.";
        BETFNPurchaseComponentLine."Model Variant Code" := PurchaseLine."Variant Code";

        if BETFNPurchaseComponentLine."Manual Created" then begin
            PurchaseComponentLine_LT.Reset();
            PurchaseComponentLine_LT.SetRange("Document Type", BETFNPurchaseComponentLine."Document Type");
            PurchaseComponentLine_LT.SetRange("Document No.", BETFNPurchaseComponentLine."Document No.");
            PurchaseComponentLine_LT.SetRange("Document Line No.", BETFNPurchaseComponentLine."Document Line No.");
            if not PurchaseComponentLine_LT.FindLast() then
                Clear(PurchaseComponentLine_LT);

            BETFNPurchaseComponentLine."Line No." := PurchaseComponentLine_LT."Line No." + 10000;
        end;
    end;

    local procedure UpdateValuesPerPurchaseLineOnPurchCompLine(PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line")
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
    begin
        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetCurrentKey("Document Type", "Document No.", "Document Line No.", "Line No.");
        BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseLine."Document Type");
        BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseLine."Document No.");
        BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchaseLine."Line No.");
        BETFNPurchaseComponentLine.FindSet(); //kann auch mit if, abwarten ;)
        repeat
            UpdatePurchaseComponentValue(BETFNPurchaseComponentLine, PurchaseLine, xPurchaseLine);
        until BETFNPurchaseComponentLine.Next() = 0;
    end;

    local procedure UpdatePurchaseComponentValue(var BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line")
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        CancelQtyChange: Boolean;
        OverShipQtyChange: Boolean;
        QtyChange: Boolean;
        IsHandled: Boolean;
    begin
        Clear(QtyChange);
        Clear(CancelQtyChange);
        Clear(OverShipQtyChange);

        QtyChange := PurchaseLine.Quantity <> xPurchaseLine.Quantity;
        if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
            CancelQtyChange := PurchaseLine."BET FN Canceled Quantity" <> xPurchaseLine."BET FN Canceled Quantity"
        else
            CancelQtyChange := PurchaseLine."BET FN Quantity Canceled" <> xPurchaseLine."BET FN Quantity Canceled";

        if BETFNFeatureKeyMgt.IsCronusOverReceiptHandlingEnabled() then
            OverShipQtyChange := PurchaseLine."Over-Receipt Quantity" <> xPurchaseLine."Over-Receipt Quantity"
        else
#pragma warning disable AL0432
            OverShipQtyChange := PurchaseLine."BET FN Quantity To Overship" <> xPurchaseLine."BET FN Quantity To Overship";
#pragma warning restore AL0432
        IsHandled := false;
        OnBeforeUpdatePurchaseComponentValue(BETFNPurchaseComponentLine, PurchaseLine, xPurchaseLine, IsHandled);
        if IsHandled then
            exit;

        if QtyChange or CancelQtyChange or OverShipQtyChange then begin
            if not (CancelQtyChange or OverShipQtyChange) then begin
                BETFNPurchaseComponentLine.TestField("Quantity Provided", 0);
                BETFNPurchaseComponentLine.TestField("Consumed Quantity", 0);
            end;
            BETFNPurchaseComponentLine."Purchase Quantity" := PurchaseLine.Quantity;
            BETFNPurchaseComponentLine."Purchase Quantity (Base)" := PurchaseLine."Quantity (Base)";
            BETFNPurchaseComponentLine."Purchase Outstanding Qty." := PurchaseLine."Outstanding Quantity";
            BETFNPurchaseComponentLine."Purch. Outstanding Qty. (Base)" := PurchaseLine."Outstanding Qty. (Base)";

            if CancelQtyChange then
                if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                    BETFNPurchaseComponentLine."Canceled Qty. to Provide" := BETFNPurchaseComponentLine."Component Quantity" * PurchaseLine."BET FN Canceled Quantity"
                else
                    BETFNPurchaseComponentLine."Canceled Qty. to Provide" := BETFNPurchaseComponentLine."Component Quantity" * PurchaseLine."BET FN Quantity Canceled";

            if OverShipQtyChange then //dont change Quantity, because the Quantity was shipped to the producer , only reduce the component quantity for the Consumpation..
                BETFNPurchaseComponentLine.Validate(Quantity)
            else
                BETFNPurchaseComponentLine.Validate("Component Quantity");
            BETFNPurchaseComponentLine.Modify();
        end;

    end;

    /// <summary>
    /// UpdatePurchaseComponentFromT38.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    /// <param name="AskConfirm">Boolean.</param>
    procedure UpdatePurchaseComponentFromT38(var PurchaseHeader: Record "Purchase Header"; AskConfirm: Boolean)
    var
        PurchaseLine: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        BomListWasUpdatedMsg: Label 'Purchase Components was updated';
        CanceledbyUserErr: Label 'Canceled by User.';
        ConfirmUpdatePurchCompQst: Label 'Do you want to update the purchase components?';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdatePurchaseComponentFromT38(PurchaseHeader, IsHandled);
        if IsHandled then
            exit;

        //Called from Purchase Header

        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Open);
        if AskConfirm then
            if not ConfirmManagement.GetResponse(ConfirmUpdatePurchCompQst, true) then
                Error(CanceledbyUserErr);

        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet(true);
        repeat
            UpdatePurchaseComponentLines(PurchaseLine, false);
        until PurchaseLine.Next() = 0;

        if AskConfirm then
            Message(BomListWasUpdatedMsg);
    end;

    /// <summary>
    /// UpdatePurchaseComponentLines.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="AskConfirm">Boolean.</param>
    procedure UpdatePurchaseComponentLines(var PurchaseLine: Record "Purchase Line"; AskConfirm: Boolean)
    var
        xPurchaseLine: Record "Purchase Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        BomListWasUpdatedMsg: Label 'Purchase Components was updated';
        CanceledbyUserErr: Label 'Canceled by User.';
        ConfirmUpdatePurchCompQst: Label 'Do you want to update the purchase components?';
        UpdateBomListLbl: Label 'Update Bom List.';
    begin
        //Called from Purchase Header or possible from Purchase line
        if AskConfirm then
            if not ConfirmManagement.GetResponse(ConfirmUpdatePurchCompQst, true) then
                Error(CanceledbyUserErr);

        PurchaseLine.FindSet(true);
        BETFNDialogMgt.OpenDialog(PurchaseLine.Count(), UpdateBomListLbl);
        repeat
            BETFNDialogMgt.UpdateDialog(0);
            PurchaseLine.TestField("Document Type", PurchaseLine."Document Type"::Order);
            PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
            DeleteProductionCompLine(PurchaseLine, true, false);
            CreateOrUpdateProductionCompLine2(PurchaseLine, xPurchaseLine, 0);
        until PurchaseLine.Next() = 0;
        BETFNDialogMgt.CloseDialog();

        if AskConfirm then
            Message(BomListWasUpdatedMsg);
    end;

    /// <summary>
    /// UpdateQuantityOnPurchaseComponentLine.
    /// </summary>
    /// <param name="BETFNPurchaseComponentLine">Record "BET FN Purchase Component Line".</param>
    /// <param name="AskConfirm">Boolean.</param>
    /// <param name="NewValueByExternalCall">Decimal.</param>
    procedure UpdateQuantityOnPurchaseComponentLine(BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; AskConfirm: Boolean; NewValueByExternalCall: Decimal)
    var
        BETFNPurchaseComponentLine2: Record "BET FN Purchase Component Line";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNPurchCompDialog: Page "BET FN Purch.Comp.Dialog";
        MyDecimal: Decimal;
        NewComponentQty: Decimal;
        NewTotalComponentQty: Decimal;
        OutstandingQty: Decimal;
        Percent: Decimal;
        TotalOriginalComponentQty: Decimal;
        AllocateQtyOnPurchCompQst: Label 'Do you want to distribute the new quantity %1 in %2 now?\Continue?', Comment = '%1: New Quantity, %2: Unit of Measure Code';
        CanceledByUserErr: Label 'Canceled by User.';
        DialogPageLbl: Label 'Input Dialog';
        QtyProvidedNotZeroErr: Label 'Quantity Provided must be zero.';
        WrongInputErr: Label 'The input was incorrect. Please enter a decimal value.';

    //Bitte geben Sie ein neue Menge (in %4) für Artikelvariante an: \%1 - %2 - %3:\Alte Menge beträgt %5 %6
    begin
        //User stands on a material variant, he gets the quantities displayed, these are then distributed proportionally to the other purchase component lines
        //focus here are outer fabrics that get a new amount for these models
        BETFNPurchaseComponentLine2.Reset();
        BETFNPurchaseComponentLine2.SetRange("Document Type", BETFNPurchaseComponentLine."Document Type");
        BETFNPurchaseComponentLine2.SetRange("Document No.", BETFNPurchaseComponentLine."Document No.");
        BETFNPurchaseComponentLine2.SetRange("Item No.", BETFNPurchaseComponentLine."Item No.");
#pragma warning disable AA0210
        BETFNPurchaseComponentLine2.SetRange("Colour Code", BETFNPurchaseComponentLine."Colour Code");
        BETFNPurchaseComponentLine2.SetRange("Size Run", BETFNPurchaseComponentLine."Size Run");
        BETFNPurchaseComponentLine2.SetRange(Size, BETFNPurchaseComponentLine.Size);
#pragma warning restore AA0210
        BETFNPurchaseComponentLine2.CalcSums(Quantity, "Quantity Provided");

        //check that nothing ist provided
        if BETFNPurchaseComponentLine2."Quantity Provided" > 0 then
            Error(QtyProvidedNotZeroErr);

        TotalOriginalComponentQty := Round(BETFNPurchaseComponentLine2.Quantity, 0.01);
        if AskConfirm then begin
            Clear(BETFNPurchCompDialog);
            BETFNPurchCompDialog.SetQuantity(TotalOriginalComponentQty);
            BETFNPurchCompDialog.LookupMode := true;
            BETFNPurchCompDialog.Caption(DialogPageLbl);
            if BETFNPurchCompDialog.RunModal() <> Action::LookupOK then
                Error(CanceledByUserErr);

            BETFNPurchCompDialog.GetQuantityFromUser(MyDecimal);
        end else
            MyDecimal := NewValueByExternalCall;

        if MyDecimal < 0 then
            Error(WrongInputErr);

        if AskConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(AllocateQtyOnPurchCompQst, MyDecimal, BETFNPurchaseComponentLine."Unit of Measure Code"), true) then
                Error(CanceledByUserErr);

        //now allocate 
        Clear(NewComponentQty);
        Clear(NewTotalComponentQty);
        BETFNPurchaseComponentLine2.FindSet(true);
        repeat
            Percent := BETFNPurchaseComponentLine2.Quantity / TotalOriginalComponentQty;
            NewComponentQty := Round(Percent * MyDecimal, 0.01);

            BETFNPurchaseComponentLine2.Validate(Quantity, NewComponentQty);
            BETFNPurchaseComponentLine2.Modify();
            NewTotalComponentQty += BETFNPurchaseComponentLine2.Quantity;

        until BETFNPurchaseComponentLine2.Next() = 0;

        //Outstanding qty after allocate because the rounding (negativ and positiv)
        OutstandingQty := MyDecimal - NewTotalComponentQty;
        if OutstandingQty = 0 then
            exit;

        //sort by the largest quantity
        BETFNPurchaseComponentLine2.SetCurrentKey(Quantity);
        BETFNPurchaseComponentLine2.SetAscending(Quantity, false);
        BETFNPurchaseComponentLine2.FindSet(true);
        BETFNPurchaseComponentLine2.Validate(Quantity, BETFNPurchaseComponentLine2.Quantity + OutstandingQty);

        BETFNPurchaseComponentLine2.Modify();
    end;

    local procedure CreatePurchCompFromProductionBOMHeader(ProductionBOMHeader: Record "Production BOM Header"; ProductionBOMLine: Record "Production BOM Line"; PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; Item: Record Item)
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        IsHandled: Boolean;
        LineNo_L: Integer;
    begin

#pragma warning disable AL0432
        OnBeforeGetProductionBomHeader(ProductionBOMHeader, PurchaseLine, IsHandled);
#pragma warning restore AL0432
        OnBeforeGetProdBomHdr(ProductionBOMHeader, PurchaseLine, IsHandled);
        if not IsHandled then begin
            ProductionBOMHeader.Get(Item."Production BOM No.");
            ProductionBOMHeader.TestField("BET FN Model No", Item."No.");
            ProductionBOMHeader.TestField("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
            ProductionBOMHeader.TestField(Status, ProductionBOMHeader.Status::Certified);
        end;

        ProductionBOMHeader.TestField("No.");

        ProductionBOMLine.Reset();
        ProductionBOMLine.SetRange("Production BOM No.", ProductionBOMHeader."No.");
        ProductionBOMLine.SetRange("Version Code", '');   //Achtung
        ProductionBOMLine.SetRange("BET FN Model No", PurchaseLine."No.");
        ProductionBOMLine.SetRange("BET FN Model Variant", PurchaseLine."Variant Code");
        ProductionBOMLine.SetRange("BET FN Will Be Provided", true);
        ProductionBOMLine.SetRange("BET FN Base BOM", false);
        OnAfterFilterProductionBOMLine2(ProductionBOMLine, PurchaseLine, ProductionBOMHeader);
        if ProductionBOMLine.IsEmpty() then
            exit;
        ProductionBOMLine.FindSet(true);

        Clear(LineNo_L);
        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseLine."Document Type");
        BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseLine."Document No.");
        BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchaseLine."Line No.");
        OnAfterFilterPurchaseComponentLine(BETFNPurchaseComponentLine, PurchaseLine);
        if BETFNPurchaseComponentLine.FindLast() then
            LineNo_L := BETFNPurchaseComponentLine."Line No.";

        repeat
            BETFNPurchaseComponentLine.Reset();
            BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseLine."Document Type");
            BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseLine."Document No.");
            BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchaseLine."Line No.");
            BETFNPurchaseComponentLine.SetRange("Production BOM No.", ProductionBOMLine."Production BOM No.");
            BETFNPurchaseComponentLine.SetRange("Production BOM Version Code", ProductionBOMLine."Version Code");
            BETFNPurchaseComponentLine.SetRange("Production BOM Line No.", ProductionBOMLine."Line No.");
            OnAfterFilterPurchaseComponentLine(BETFNPurchaseComponentLine, PurchaseLine);

            if not BETFNPurchaseComponentLine.FindFirst() then begin
                LineNo_L += 10000;

                BETFNPurchaseComponentLine.Reset();
                BETFNPurchaseComponentLine.Init();
                BETFNPurchaseComponentLine."Document Type" := PurchaseLine."Document Type";
                BETFNPurchaseComponentLine."Document No." := PurchaseLine."Document No.";
                BETFNPurchaseComponentLine."Document Line No." := PurchaseLine."Line No.";
                BETFNPurchaseComponentLine."Line No." := LineNo_L;
                InitValuesFromPurchaseLine(BETFNPurchaseComponentLine, PurchaseLine, false);
                BETFNPurchaseComponentLine.Insert(); //not true, because the double call of fct. InitValuesFromPurchaseLine, only for manualy lines

                BETFNPurchaseComponentLine."Production BOM No." := ProductionBOMLine."Production BOM No.";
                BETFNPurchaseComponentLine."Production BOM Version Code" := ProductionBOMLine."Version Code";
                BETFNPurchaseComponentLine."Production BOM Line No." := ProductionBOMLine."Line No.";

                BETFNPurchaseComponentLine.Validate("Item No.", ProductionBOMLine."No.");
                BETFNPurchaseComponentLine.Validate("Variant Code", ProductionBOMLine."Variant Code");
                BETFNPurchaseComponentLine."Manual changed" := false;
                BETFNPurchaseComponentLine."Component Quantity" := ProductionBOMLine."Quantity per";
                BETFNPurchaseComponentLine."Original Component Quantity" := BETFNPurchaseComponentLine."Component Quantity";
                BETFNPurchaseComponentLine.Validate("Component Quantity");
                OnBeforeModifyPurchaseComponentLine2(BETFNPurchaseComponentLine, ProductionBOMLine, ProductionBOMHeader, PurchaseLine);
                BETFNPurchaseComponentLine.Modify();
            end;

            UpdatePurchaseComponentValue(BETFNPurchaseComponentLine, PurchaseLine, xPurchaseLine);
        until ProductionBOMLine.Next() = 0;
    end;

    local procedure CreatePurchCompFromBomComponent(var BOMComponent: Record "BOM Component"; PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line")
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        LineNo_L: Integer;
    begin

        BOMComponent.Reset();
        BOMComponent.SetRange("Parent Item No.", PurchaseLine."No.");
        BOMComponent.SetRange("BET FN Parent Variant Code", PurchaseLine."Variant Code");
        OnAfterFilterBomComponent2(BOMComponent, PurchaseLine);
        if BOMComponent.IsEmpty() then
            exit;
        BOMComponent.FindSet(true);

        Clear(LineNo_L);
        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseLine."Document Type");
        BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseLine."Document No.");
        BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchaseLine."Line No.");
        OnAfterFilterPurchaseComponentLine(BETFNPurchaseComponentLine, PurchaseLine);
        if BETFNPurchaseComponentLine.FindLast() then
            LineNo_L := BETFNPurchaseComponentLine."Line No.";

        repeat
            BETFNPurchaseComponentLine.Reset();
            BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseLine."Document Type");
            BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseLine."Document No.");
            BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchaseLine."Line No.");
            //BETFNPurchaseComponentLine.SetRange("Production BOM No.", BOMComponent."No.");
            //BETFNPurchaseComponentLine.SetRange("Production BOM Version Code", BOMComponent."Line No.");
            BETFNPurchaseComponentLine.SetRange("Production BOM Line No.", BOMComponent."Line No.");
            BETFNPurchaseComponentLine.SetRange("Item No.", BOMComponent."No.");
            BETFNPurchaseComponentLine.SetRange("Variant Code", BOMComponent."Variant Code");
            OnAfterFilterPurchaseComponentLine(BETFNPurchaseComponentLine, PurchaseLine);

            if not BETFNPurchaseComponentLine.FindFirst() then begin
                LineNo_L += 10000;

                BETFNPurchaseComponentLine.Reset();
                BETFNPurchaseComponentLine.Init();
                BETFNPurchaseComponentLine."Document Type" := PurchaseLine."Document Type";
                BETFNPurchaseComponentLine."Document No." := PurchaseLine."Document No.";
                BETFNPurchaseComponentLine."Document Line No." := PurchaseLine."Line No.";
                BETFNPurchaseComponentLine."Line No." := LineNo_L;
                InitValuesFromPurchaseLine(BETFNPurchaseComponentLine, PurchaseLine, false);
                BETFNPurchaseComponentLine.Insert(); //not true, because the double call of fct. InitValuesFromPurchaseLine, only for manualy lines

                //BETFNPurchaseComponentLine."Production BOM No." := ProductionBOMLine."Production BOM No.";
                //BETFNPurchaseComponentLine."Production BOM Version Code" := ProductionBOMLine."Version Code";
                BETFNPurchaseComponentLine."Production BOM Line No." := BOMComponent."Line No.";

                BETFNPurchaseComponentLine.Validate("Item No.", BOMComponent."No.");
                BETFNPurchaseComponentLine.Validate("Variant Code", BOMComponent."Variant Code");
                BETFNPurchaseComponentLine."Manual changed" := false;
                BETFNPurchaseComponentLine."Component Quantity" := BOMComponent."Quantity per";
                BETFNPurchaseComponentLine."Original Component Quantity" := BETFNPurchaseComponentLine."Component Quantity";
                BETFNPurchaseComponentLine.Validate("Component Quantity");
                OnBeforeModifyPurchaseComponentLineWithBomComponent2(BETFNPurchaseComponentLine, BOMComponent, PurchaseLine);
                BETFNPurchaseComponentLine.Modify();
            end;

            UpdatePurchaseComponentValue(BETFNPurchaseComponentLine, PurchaseLine, xPurchaseLine);
        until BOMComponent.Next() = 0;
    end;
    //Integrationsevents
    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckBeforeStart(PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Replaced by OnAfterFilterProductionBOMLine2. Parameter purchase line is missing', '23.0')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterProductionBOMLine(var ProductionBOMLine: Record "Production BOM Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterProductionBOMLine2(var ProductionBOMLine: Record "Production BOM Line"; PurchaseLine: Record "Purchase Line"; ProductionBOMHeader: Record "Production BOM Header")
    begin
    end;

    [Obsolete('Replaced by OnAfterFilterBomComponent2. Parameter purchase line is missing', '23.0')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterBomComponent(var BomComponent: Record "BOM Component")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterBomComponent2(var BomComponent: Record "BOM Component"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPurchaseComponentLine(var PurchaseComponentLine: Record "BET FN Purchase Component Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [Obsolete('35713 - Replaced by OnBeforeGetProdBomHdr - Parameter var is missing', '25.2')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetProductionBomHeader(var ProductionBOMHeader: Record "Production BOM Header"; PurchaseLine: Record "Purchase Line"; IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetProdBomHdr(var ProductionBOMHeader: Record "Production BOM Header"; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('Replaced by OnBeforeModifyPurchaseComponentLine2. Parameter var is missing', '23.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseComponentLine(PurchaseComponentLine: Record "BET FN Purchase Component Line"; var ProductionBOMLine: Record "Production BOM Line"; ProductionBOMHeader: Record "Production BOM Header"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseComponentLine2(var PurchaseComponentLine: Record "BET FN Purchase Component Line"; var ProductionBOMLine: Record "Production BOM Line"; ProductionBOMHeader: Record "Production BOM Header"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [Obsolete('Replaced by OnBeforeModifyPurchaseComponentLineWithBomComponent2. Parameter missing VAR', '23.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseComponentLineWithBomComponent(PurchaseComponentLine: Record "BET FN Purchase Component Line"; BomComponent: Record "BOM Component"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseComponentLineWithBomComponent2(var PurchaseComponentLine: Record "BET FN Purchase Component Line"; BomComponent: Record "BOM Component"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePurchaseComponentFromT38(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePurchaseComponentValue(var BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

}
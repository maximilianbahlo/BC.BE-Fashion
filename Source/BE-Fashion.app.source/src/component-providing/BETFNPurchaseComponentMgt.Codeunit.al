/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407730 "BET FN Purchase Component Mgt"
{
    // beterna MTH 25.07.18 erstellt für Komponentenbeistellung (KBS)
    // beterna CLI 09.07.2019 #1304 Berechnung Einstandspreis in Fkt. UpdatePurchLineComponentCost angepasst


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CreateOrUpdateProductionCompLine(var PurchaseLine_PT: Record "Purchase Line"; var xPurchaseLine_PT: Record "Purchase Line"; RunTrigger_P: Boolean)
    var
        Item_LT: Record Item;
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        ProductionBOMHeader_LT: Record "Production BOM Header";
        ProductionBOMLine_LT: Record "Production BOM Line";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        LineNo_L: Integer;
        QtyChange_L: Boolean;
        CancelQtyChange_L: Boolean;
        OverShipQtyChange_L: Boolean;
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
        if not ProductionBOMLine_LT.FindSet(true, false) then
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

            CancelQtyChange_L := PurchaseLine_PT."BET FN Canceled Quantity" <> xPurchaseLine_PT."BET FN Canceled Quantity";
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
                    PurchaseComponentLine_LT."Canceled Qty. to Provide" := PurchaseComponentLine_LT."Component Quantity" * PurchaseLine_PT."BET FN Canceled Quantity";
                PurchaseComponentLine_LT.Validate("Component Quantity");
                PurchaseComponentLine_LT.Modify();
            end;
        until ProductionBOMLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure CopyComponentLine(PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; AskConfirm_P: Boolean)
    var
        PurchaseLine_LT: Record "Purchase Line";
        NEWPurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        LineNo_L: Integer;
        CopyComponentQst: Label 'Do You really want to copy the component "%1" to all other lines of purchase order "%2"?', Comment = '%1, %2';
    begin

        if AskConfirm_P then
            if not Confirm(CopyComponentQst, false, PurchaseComponentLine_PT."Item No.", PurchaseComponentLine_PT."Document No.") then
                exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseComponentLine_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseComponentLine_PT."Document No.");
        PurchaseLine_LT.SetFilter("Line No.", '<>%1', PurchaseComponentLine_PT."Document Line No.");
        PurchaseLine_LT.FindSet(true, false);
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
            NEWPurchaseComponentLine_LT."Canceled Qty. to Provide" := NEWPurchaseComponentLine_LT."Component Quantity" * PurchaseLine_LT."BET FN Canceled Quantity";
            NEWPurchaseComponentLine_LT."Original Component Quantity" := NEWPurchaseComponentLine_LT."Component Quantity";
            NEWPurchaseComponentLine_LT.Validate("Component Quantity");
            NEWPurchaseComponentLine_LT.Modify();

        until PurchaseLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure GetComponentProvidings(PurchaseHeader_PT: Record "Purchase Header")
    var
        ComponentProvidingHeader_LT: Record "BET FN Component Providing Hdr";
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
    begin

        Clear(ComponentProvidingHeader_LT);

        CompProvidingDetailLine_LT.Reset();
        CompProvidingDetailLine_LT.SetCurrentKey("Document No.");
        CompProvidingDetailLine_LT.SetRange("Purch. Comp. Document Type", PurchaseHeader_PT."Document Type");
        CompProvidingDetailLine_LT.SetRange("Purch. Comp. Document No.", PurchaseHeader_PT."No.");
        CompProvidingDetailLine_LT.FindSet(false, false);
        repeat
            CompProvidingDetailLine_LT.SetRange("Document No.", CompProvidingDetailLine_LT."Document No.");

            ComponentProvidingHeader_LT.Get(CompProvidingDetailLine_LT."Document No.");
            ComponentProvidingHeader_LT.Mark(true);

            CompProvidingDetailLine_LT.FindLast();
            CompProvidingDetailLine_LT.SetRange("Document No.");

        until CompProvidingDetailLine_LT.Next() = 0;

        ComponentProvidingHeader_LT.MarkedOnly(true);

        Page.RunModal(0, ComponentProvidingHeader_LT);
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure UnitCostDeployBom(var PurchOrderComponent_PT: Record "BET FN Purchase Component Line") UnitCostLCY_R: Decimal
    var
        Item_LT: Record Item;
        ProductionBOMHeader_LT: Record "Production BOM Header";
        UpperLevelItem_LT: Record Item;
        ProductionBOMLine_LT: array[99] of Record "Production BOM Line";
        VersionMgt_LC: Codeunit VersionManagement;
        Quantity_L: array[99] of Decimal;
        Level_L: Integer;
        NoListType_L: array[99] of Option Item,"Production BOM";
        VersionCode_L: array[99] of Code[10];
        NoList_L: array[99] of Code[20];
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

    local procedure UnitCostBOMLoop(var Level_P: Integer; var ProductionBOMLine_PT: array[99] of Record "Production BOM Line"; var NoListType_P: array[99] of Option Item,"Production BOM"; var UpperLevelItem_PT: Record Item; var NoList_P: array[99] of Code[20]; var VersionCode_P: array[99] of Code[10]; PurchOrderComponent_PT: Record "BET FN Purchase Component Line"; Item_PT: Record Item; var Quantity_P: array[99] of Decimal; var UnitCostLCY_P: Decimal): Boolean
    var
        CompItem_LT: Record Item;
        VersionMgt_LC: Codeunit VersionManagement;
        UOMMgt_LC: Codeunit "Unit of Measure Management";
        NextLevel_L: Integer;
        QtyPerUnitOfMeasure_L: Decimal;
        BOMQty_L: Decimal;
        UoM_L: Code[10];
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

    [Scope('OnPrem')]
    procedure UpdatePurchHeaderComponentCost(PurchaseHeader_PT: Record "Purchase Header"; CalledFromRelease_P: Boolean)
    var
        PurchaseLine_LT: Record "Purchase Line";
        ProvidingSetup_LT: Record "BET FN Providing Setup";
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
        if PurchaseLine_LT.FindSet(true, false) then
            repeat
                UpdatePurchLineComponentCost(PurchaseLine_LT);
            until PurchaseLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure UpdatePurchLineComponentCost(var PurchaseLine_PT: Record "Purchase Line")
    var
        PurchOrderComponent_LT: Record "BET FN Purchase Component Line";
        OrderLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        ProvidingSetup_LT: Record "BET FN Providing Setup";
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
                // beterna CLI 09.07.2019 #1304...
                // statt: PurchOrderComponent_LT."Unit Amount last Invoice (LCY)" := PurchOrderComponent_LT."Component Quantity" * PurchaseLine_PT.Quantity * PurchOrderComponent_LT."Unit Cost last Invoice (LCY)";
                PurchOrderComponent_LT."Unit Amount last Invoice (LCY)" := PurchOrderComponent_LT."Component Quantity" * PurchOrderComponent_LT."Unit Cost last Invoice (LCY)";
                // ...beterna CLI 09.07.2019
                if PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice then
                    PurchOrderComponent_LT.Modify();

                CompCost_L += PurchOrderComponent_LT."Unit Amount last Invoice (LCY)";
            until PurchOrderComponent_LT.Next() = 0;

        if CompCost_L <> 0 then begin
            PurchaseLine_PT.Validate("BET FN Component Price LCY", CompCost_L);
            PurchaseLine_PT.Modify();
        end;
    end;
}


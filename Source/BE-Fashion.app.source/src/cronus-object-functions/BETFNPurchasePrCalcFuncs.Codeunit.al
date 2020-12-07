/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232575 "BET FN Purchase Pr Calc Funcs"
{
    // beterna SKe 07.08.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    var
        PurchHeader_GT: Record "Purchase Header";

    [Scope('OnPrem')]
    procedure SetPurchHeader_FN(PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 07.08.2019
        // aus COD Purch. Price Calc. Mgt.
        PurchHeader_GT := PurchHeader_PT;
    end;

    [Scope('OnPrem')]
    procedure GetPurchPrice_FN(var PurchaseLine_PT: Record "Purchase Line"; VendorCode_P: Code[20]; ItemNo_P: Code[20]; ItemVariant_PT: Record "Item Variant"; CurrencyCode_P: Code[10]; Date_P: Date; UOMCode_P: Code[10]; SeasonCode_P: Code[10])
    var
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
        PurchPriceCalcMgt_LC: Codeunit "Purch. Price Calc. Mgt.";
    begin
        // beterna SKe 07.08.2019
        // aus COD Purch. Price Calc. Mgt.
        Clear(PurchaseLine_PT);
        PurchaseLine_PT.Reset();

        PurchaseLine_PT.Reset();
        PurchaseLine_PT.Init();
        PurchaseLine_PT."Buy-from Vendor No." := VendorCode_P;
        PurchaseLine_PT."Pay-to Vendor No." := VendorCode_P;
        PurchaseLine_PT.Type := PurchaseLine_PT.Type::Item;
        PurchaseLine_PT."No." := ItemNo_P;
        PurchaseLine_PT."Variant Code" := ItemVariant_PT.Code;
        PurchaseLine_PT."BET FN Size Run" := ItemVariant_PT."BET FN Size Run";
        PurchaseLine_PT."BET FN Size" := ItemVariant_PT."BET FN Size";
        PurchaseLine_PT."BET FN Colour" := ItemVariant_PT."BET FN Colour";
        PurchaseLine_PT."BET FN Statistic Colour Code" := ItemVariant_PT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
        PurchaseLine_PT."Unit of Measure Code" := UOMCode_P;
        PurchaseLine_PT."BET FN Order Season" := SeasonCode_P;

        TempPurchaseHeader_LTT.Reset();
        TempPurchaseHeader_LTT.Init();
        TempPurchaseHeader_LTT."No." := '0'; // skip no. series finding in "Buy-from Vendor No."-OnValidate() FN ticket #447.
        TempPurchaseHeader_LTT."Document Type" := TempPurchaseHeader_LTT."Document Type"::Order;
        TempPurchaseHeader_LTT."Posting Date" := Date_P;
        TempPurchaseHeader_LTT."Order Date" := Date_P;

        if VendorCode_P <> '' then
            TempPurchaseHeader_LTT.Validate("Buy-from Vendor No.", VendorCode_P);

        TempPurchaseHeader_LTT.Validate("Currency Code", CurrencyCode_P);
        TempPurchaseHeader_LTT."Expected Receipt Date" := Date_P;

        TempPurchaseHeader_LTT."BET FN Order Type Variable" := PurchHeader_GT."BET FN Order Type Variable";

        PurchPriceCalcMgt_LC.FindPurchLinePrice(TempPurchaseHeader_LTT, PurchaseLine_PT, 0);
    end;

    [Scope('OnPrem')]
    procedure GetAverageUnitCost_FN(ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Code[10]; DateFilter_P: Text[50]): Decimal
    var
        Item_LT: Record Item;
        ItemCostMgt_LC: Codeunit ItemCostManagement;
        AverageCostLCY_L: Decimal;
        AverageCostACY_L: Decimal;
    begin
        // beterna SKe 07.08.2019
        // aus COD Purch. Price Calc. Mgt.
        Clear(Item_LT);
        Item_LT.Get(ItemNo_P);
        Item_LT.SetFilter("Variant Filter", VariantCode_P);
        Item_LT.SetFilter("Location Filter", Location_P);

        if DateFilter_P <> '' then
            Item_LT.SetFilter("Date Filter", DateFilter_P);

        Clear(ItemCostMgt_LC);
        ItemCostMgt_LC.CalculateAverageCost(Item_LT, AverageCostLCY_L, AverageCostACY_L);
        exit(AverageCostLCY_L);
    end;

    [Scope('OnPrem')]
    procedure FindPurchPrice_FN(var ItemJournalLine: Record "Item Journal Line"; var TempPurchasePrice: Record "Purchase Price" temporary)
    var
        Vendor_LT: Record Vendor;
        Item_LT: Record Item;
        PurchPriceCalcMgt_LC: Codeunit "Purch. Price Calc. Mgt.";
        Currency_L: Code[10];
    begin
        // beterna KWE 24.01.2020
        // Übernommen aus COD7010 FindItemJnlLinePrice().
        // Fashion BEDAV SF 27.07.16
        Item_LT.Get(ItemJournalLine."Item No.");
        Currency_L := '';
        if Vendor_LT.Get(Item_LT."Vendor No.") then
            Currency_L := Vendor_LT."Currency Code";

        PurchPriceCalcMgt_LC.FindPurchPrice(
            TempPurchasePrice, Item_LT."Vendor No.", ItemJournalLine."Item No.", ItemJournalLine."Variant Code",
            ItemJournalLine."Unit of Measure Code", Currency_L, ItemJournalLine."Posting Date", false);

    end;
}


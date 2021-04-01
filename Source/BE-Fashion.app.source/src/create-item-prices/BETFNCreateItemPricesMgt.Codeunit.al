/// <summary>
/// [create-item-prices]
/// Modules: 
/// </summary>
codeunit 5079217 "BET FN Create Item Prices Mgt"
{

    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
    ObsoleteTag = '16.0';

    trigger OnRun()
    begin
    end;

    procedure SetNewItemPrices(ItemVariant_PT: Record "Item Variant"; StartingDate_P: Date; SalesPrice_PT: Record "Sales Price"; PurchasePrice_PT: Record "Purchase Price")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        NewPurchasePrice_LT: Record "Purchase Price";
        NewSalesPrice_LT: Record "Sales Price";
        VendorNo_L: Code[20];
        NoItemVariantsFoundErr: Label 'No item variants found.';
        NoStartingDateSetErr: Label 'No starting date set.';
        NoNewPricesSetErr: Label 'No new prices set.';
        PastStartingDateQst: Label 'The starting date is past. Continue?';
    begin
        Item_LT.Get(ItemVariant_PT."Item No.");

        if PurchasePrice_PT."Vendor No." <> '' then
            VendorNo_L := PurchasePrice_PT."Vendor No."
        else begin
            Item_LT.TestField("Vendor No.");
            VendorNo_L := Item_LT."Vendor No.";
        end;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        if ItemVariant_PT."BET FN Colour" <> '' then begin
            ColoursAssigned_LT.Get(Item_LT."No.", ItemVariant_PT."BET FN Colour");
            ItemVariant_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
        end;
        if ItemVariant_PT."BET FN Size" <> '' then begin
            ItemVariant_LT.SetRange("BET FN Size Run", ItemVariant_PT."BET FN Size Run");
            ItemVariant_LT.SetRange("BET FN Size", ItemVariant_PT."BET FN Size");
        end;

        if StartingDate_P = 0D then
            Error(NoStartingDateSetErr);
        if (PurchasePrice_PT."Direct Unit Cost" = 0) and (SalesPrice_PT."Unit Price" = 0) then
            Error(NoNewPricesSetErr);

        if StartingDate_P < WorkDate() then
            if not Confirm(PastStartingDateQst, false) then
                Error('');

        if not ItemVariant_LT.IsEmpty() then begin
            ItemVariant_LT.FindSet(true, false);
            repeat
                if PurchasePrice_PT."Direct Unit Cost" <> 0 then begin
                    Clear(NewPurchasePrice_LT);
                    CreatePurchasePrice(NewPurchasePrice_LT,
                                        VendorNo_L,
                                        ItemVariant_LT."Item No.",
                                        ItemVariant_LT.Code,
                                        StartingDate_P,
                                        PurchasePrice_PT."Direct Unit Cost");
                    ClosePurchasePrices(NewPurchasePrice_LT);
                end;
                if SalesPrice_PT."Unit Price" <> 0 then begin
                    SalesPrice_PT."Item No." := ItemVariant_LT."Item No.";
                    SalesPrice_PT."Variant Code" := ItemVariant_LT.Code;
                    SalesPrice_PT."Starting Date" := StartingDate_P;
                    Clear(NewSalesPrice_LT);
                    CreateSalesPrice(NewSalesPrice_LT,
                                     SalesPrice_PT,
                                     false);
                    CloseSalesPrices(NewSalesPrice_LT);
                end;
            until ItemVariant_LT.Next() = 0;
        end else
            Message(NoItemVariantsFoundErr);
    end;

    local procedure ClosePurchasePrices(BasePurchasePrice_PT: Record "Purchase Price")
    var
        PurchasePrice_LT: Record "Purchase Price";
    begin
        // Set ending date on purchase prices for given parameters
        BasePurchasePrice_PT.TestField("Item No.");
        BasePurchasePrice_PT.TestField("Vendor No.");
        BasePurchasePrice_PT.TestField("Starting Date");

        PurchasePrice_LT.Reset();
        PurchasePrice_LT.SetRange("Item No.", BasePurchasePrice_PT."Item No.");
        PurchasePrice_LT.SetRange("Vendor No.", BasePurchasePrice_PT."Vendor No.");
        PurchasePrice_LT.SetFilter("Starting Date", '<%1', BasePurchasePrice_PT."Starting Date");
        PurchasePrice_LT.SetRange("Currency Code", BasePurchasePrice_PT."Currency Code");
        PurchasePrice_LT.SetRange("Variant Code", BasePurchasePrice_PT."Variant Code");
        PurchasePrice_LT.SetRange("Unit of Measure Code", BasePurchasePrice_PT."Unit of Measure Code");
        PurchasePrice_LT.SetRange("Minimum Quantity", BasePurchasePrice_PT."Minimum Quantity");
        PurchasePrice_LT.SetRange("Ending Date", 0D);
        if not PurchasePrice_LT.IsEmpty() then
            PurchasePrice_LT.ModifyAll("Ending Date", CalcDate('<-1D>', BasePurchasePrice_PT."Starting Date"));
    end;

    local procedure CloseSalesPrices(BaseSalesPrice_PT: Record "Sales Price")
    var
        SalesPrice_LT: Record "Sales Price";
    begin
        // Set ending date on sales prices for given parameters
        BaseSalesPrice_PT.TestField("Item No.");
        BaseSalesPrice_PT.TestField("Starting Date");

        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Item No.", BaseSalesPrice_PT."Item No.");
        SalesPrice_LT.SetRange("Sales Type", BaseSalesPrice_PT."Sales Type");
        SalesPrice_LT.SetRange("Sales Code", BaseSalesPrice_PT."Sales Code");
        SalesPrice_LT.SetFilter("Starting Date", '<%1', BaseSalesPrice_PT."Starting Date");
        SalesPrice_LT.SetRange("Currency Code", BaseSalesPrice_PT."Currency Code");
        SalesPrice_LT.SetRange("Variant Code", BaseSalesPrice_PT."Variant Code");
        SalesPrice_LT.SetRange("Unit of Measure Code", BaseSalesPrice_PT."Unit of Measure Code");
        SalesPrice_LT.SetRange("Minimum Quantity", BaseSalesPrice_PT."Minimum Quantity");
        SalesPrice_LT.SetRange("Ending Date", 0D);
        if not SalesPrice_LT.IsEmpty() then
            SalesPrice_LT.ModifyAll("Ending Date", CalcDate('<-1D>', BaseSalesPrice_PT."Starting Date"));
    end;

    local procedure CreatePurchasePrice(var NewPurchasePrice_PT: Record "Purchase Price"; VendorNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; StartingDate_P: Date; PurchasePrice_P: Decimal)
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Vendor_LT: Record Vendor;
    begin
        // Create Purchase Price for given parameters
        Item_LT.Get(ItemNo_P);
        Clear(ItemVariant_LT);
        if VariantCode_P <> '' then
            ItemVariant_LT.Get(Item_LT."No.", VariantCode_P);
        Vendor_LT.Get(VendorNo_P);

        if not NewPurchasePrice_PT.Get(Item_LT."No.",
                                       Vendor_LT."No.",
                                       StartingDate_P,
                                       Vendor_LT."Currency Code",
                                       ItemVariant_LT.Code,
                                       '',
                                       0)
        then begin
            NewPurchasePrice_PT.Init();

            // PK
            NewPurchasePrice_PT."Item No." := Item_LT."No.";
            NewPurchasePrice_PT."Vendor No." := Vendor_LT."No.";
            NewPurchasePrice_PT."Starting Date" := StartingDate_P;
            NewPurchasePrice_PT."Currency Code" := Vendor_LT."Currency Code";
            NewPurchasePrice_PT."Variant Code" := ItemVariant_LT.Code;
            NewPurchasePrice_PT."Unit of Measure Code" := '';
            NewPurchasePrice_PT."Minimum Quantity" := 0;
            NewPurchasePrice_PT.Insert(true);
        end;

        NewPurchasePrice_PT."Direct Unit Cost" := PurchasePrice_P;
        NewPurchasePrice_PT."Ending Date" := 0D;
        NewPurchasePrice_PT.Modify(true);
    end;

    local procedure CreateSalesPrice(var NewSalesPrice_PT: Record "Sales Price"; ToCreateSalesPrice_PT: Record "Sales Price"; NoEntryCheck_P: Boolean)
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemHasEntriesErr: Label 'Item %1 already has item ledger entries. The sales prices have to be changed with a price management document.', Comment = '%1';
        VariantFromItemHasEntriesErr: Label 'Variant %1 of item %2 already has item ledger entries. The sales prices have to be changed with a price management document.', Comment = '%1 %2';
    begin
        // Create Sales Price for given parameters
        Item_LT.Get(ToCreateSalesPrice_PT."Item No.");

        Clear(ItemVariant_LT);
        if ToCreateSalesPrice_PT."Variant Code" <> '' then
            ItemVariant_LT.Get(Item_LT."No.", ToCreateSalesPrice_PT."Variant Code");

        if not NoEntryCheck_P then
            if ItemHasItemLedgerEntries(Item_LT, ItemVariant_LT, false) then
                if ItemVariant_LT.Code = '' then
                    Error(ItemHasEntriesErr, Item_LT."No.")
                else
                    Error(VariantFromItemHasEntriesErr, ItemVariant_LT.Code, Item_LT."No.");

        if not NewSalesPrice_PT.Get(Item_LT."No.",
                                    ToCreateSalesPrice_PT."Sales Type",
                                    ToCreateSalesPrice_PT."Sales Code",
                                    ToCreateSalesPrice_PT."Starting Date",
                                    ToCreateSalesPrice_PT."Currency Code",
                                    ItemVariant_LT.Code,
                                    Item_LT."Sales Unit of Measure",
                                    0)
        then begin
            NewSalesPrice_PT.Init();

            // PK
            NewSalesPrice_PT.Validate("Item No.", Item_LT."No.");
            NewSalesPrice_PT."Sales Type" := ToCreateSalesPrice_PT."Sales Type";
            NewSalesPrice_PT.Validate("Sales Code", ToCreateSalesPrice_PT."Sales Code");
            NewSalesPrice_PT.Validate("Starting Date", ToCreateSalesPrice_PT."Starting Date");
            NewSalesPrice_PT.Validate("Currency Code", ToCreateSalesPrice_PT."Currency Code");
            NewSalesPrice_PT."Variant Code" := ItemVariant_LT.Code;
            NewSalesPrice_PT."Minimum Quantity" := 0;
            NewSalesPrice_PT.Insert(true);
        end;

        NewSalesPrice_PT."Price Includes VAT" := ToCreateSalesPrice_PT."Price Includes VAT";
        NewSalesPrice_PT."Allow Invoice Disc." := true;
        NewSalesPrice_PT."Allow Line Disc." := true;
        NewSalesPrice_PT."Unit Price" := ToCreateSalesPrice_PT."Unit Price";
        NewSalesPrice_PT."BET FN Suggested Retail Price" := NewSalesPrice_PT."Unit Price";
        NewSalesPrice_PT."BET FN Origin Price Incl VAT" := NewSalesPrice_PT."Unit Price";
        NewSalesPrice_PT.Modify(true);
    end;

    local procedure ItemHasItemLedgerEntries(Item_PT: Record Item; ItemVariant_PT: Record "Item Variant"; ShowError_P: Boolean): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ItemHasEntriesErr: Label 'Item %1 already has item ledger entries.', Comment = '%1';
        VariantOfItemHasEntriesErr: Label 'Variant %1 of item %2 already has item ledger entries.', Comment = '%1 %2';
    begin
        // Check if ILE exist for item
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.");
        ItemLedgerEntry_LT.SetRange("Item No.", Item_PT."No.");
        if ItemVariant_PT.Code <> '' then
            ItemLedgerEntry_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        if ShowError_P then
            if not ItemLedgerEntry_LT.IsEmpty() then
                if ItemVariant_PT.Code = '' then
                    Error(ItemHasEntriesErr, Item_PT."No.")
                else
                    Error(VariantOfItemHasEntriesErr, ItemVariant_PT.Code, Item_PT."No.");

        exit(not ItemLedgerEntry_LT.IsEmpty());
    end;

}

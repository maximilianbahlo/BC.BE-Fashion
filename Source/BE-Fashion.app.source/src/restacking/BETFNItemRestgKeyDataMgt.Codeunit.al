/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
codeunit 5581071 "BET FN Item Restg Key Data Mgt"
{
    // HB SKe 07.04.16 IsRetailCompany().

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetSourceTypeAsText(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"): Text[1024]
    var
        PurchOrder_Txt: Label 'Purchase Order';
        TransOrder_Txt: Label 'Transfer Order';
    begin
        case WarehouseReceiptHeader_PT."BET FN Source Type" of
            DATABASE::"Purchase Line":
                exit(PurchOrder_Txt);
            DATABASE::"Transfer Line":
                exit(TransOrder_Txt);
            else
                exit('');
        end;
    end;

    [Scope('OnPrem')]
    procedure GetItemLedgerQty(Company_P: Text[30]; LocationFilter_P: Text[1024]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Colour_P: Code[35]; SizeRun_P: Code[10]; Size_P: Code[10]; EntryType_P: Option " ",Sale; StartDate_P: Date; EndDate_P: Date): Decimal
    var
        ValueEntry_LT: Record "Value Entry";
    begin
        ValueEntry_LT.Reset();
        ValueEntry_LT.ChangeCompany(Company_P);
        ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code");
        ValueEntry_LT.SetFilter("Location Code", LocationFilter_P);

        if ItemNo_P <> '' then
            ValueEntry_LT.SetRange("Item No.", ItemNo_P);

        if VariantCode_P <> '' then
            ValueEntry_LT.SetRange("Variant Code", VariantCode_P)
        else begin
            if Colour_P <> '' then
                ValueEntry_LT.SetRange("BET FN Colour", Colour_P);
            if SizeRun_P <> '' then
                ValueEntry_LT.SetRange("BET FN Size Run", SizeRun_P);
            if Size_P <> '' then
                ValueEntry_LT.SetRange("BET FN Size", Size_P);
        end;

        case EntryType_P of
            EntryType_P::Sale:
                ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
        end;

        ValueEntry_LT.SetRange("Posting Date", StartDate_P, EndDate_P);

        if not ValueEntry_LT.IsEmpty then
            ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");

        exit(ValueEntry_LT."Item Ledger Entry Quantity");
    end;

    [Scope('OnPrem')]
    procedure CalcAVQ(CompanyName_P: Text[30]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; ColourCode_P: Code[35]; SizeRun_P: Code[10]; Size_P: Code[10]; LocationCode_P: Text[1024]; StartDate_P: Date; EndDate_P: Date): Decimal
    var
        Inventory_L: Decimal;
        Sale_L: Decimal;
        AVQ_L: Decimal;
    begin
        AVQ_L := 0;
        Sale_L := 0;

        //Verkauf Menge
        Sale_L := -GetItemLedgerQty(CompanyName_P,
                                     LocationCode_P,
                                     ItemNo_P,
                                     VariantCode_P,
                                     ColourCode_P,
                                     SizeRun_P,
                                     Size_P,
                                     1,
                                     StartDate_P,
                                     EndDate_P);

        //Bestand zum Datumsende! der Periode
        Inventory_L := 0;
        Inventory_L := GetItemLedgerQty(CompanyName_P,
                                        LocationCode_P,
                                        ItemNo_P,
                                        VariantCode_P,
                                        ColourCode_P,
                                        SizeRun_P,
                                        Size_P,
                                        0,
                                        0D,
                                        EndDate_P);

        if (Inventory_L + Sale_L) > 0 then
            AVQ_L := Sale_L / (Sale_L + Inventory_L);

        AVQ_L := Round(AVQ_L, 0.01);

        exit(AVQ_L);
    end;
}


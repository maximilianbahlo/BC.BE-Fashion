page 5079260 "Fashion Statistic"
{
    Caption = 'Fashion Statistic';
    DataCaptionFields = "Primary Key";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "Fashion Statistic";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(DateFT; DateFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(LocFT; LocFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(DivisFT; DivisFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(MainWGFT; MainWGFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(ItemCatFT; ItemCatFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(BrandFT; BrandFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(VendorFT; VendorFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(PurchFT; PurchFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(SrcTypeFT; SrcTypeFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(SrcNoFT; SrcNoFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(ItemFT; ItemFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(ColourFT; ColourFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(SizeFT; SizeFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
                field(PurchTypFT; PurchTypFT)
                {
                }
            }
            group(Control1119402006)
            {
                ShowCaption = false;
                group(Purchase)
                {
                    Caption = 'Purchase';
                    field("Purchase Quantity"; "Purchase Quantity")
                    {
                        Caption = 'Quantity';
                        Editable = false;
                    }
                    field("Purchase Value (Cost)"; "Purchase Value (Cost)")
                    {
                        Caption = 'Purchase Value (Cost)';
                    }
                    field("Purchase Value Net"; "Purchase Value Net")
                    {
                    }
                }
                group(Sale)
                {
                    Caption = 'Sale';
                    field("Change In Prices"; ChangeInPrices_G)
                    {
                        Caption = 'Change in Prices';
                        Editable = false;
                    }
                    field("Gross Sale Value incl. VAT"; "Gross Sale Value incl. VAT")
                    {
                        Caption = 'Gross Sale Value incl. VAT';
                    }
                    field("Direct Discount"; DirectDiscount_G)
                    {
                        Caption = 'Direct Discount';
                        Editable = false;
                    }
                    field("Gross Discount"; "Gross Discount")
                    {
                        Caption = 'Gross Discount';
                    }
                    field("Sale Value incl. VAT"; "Sale Value incl. VAT")
                    {
                    }
                    field("Sale Value Net"; "Sale Value Net")
                    {
                    }
                    field("Sale Value (Cost)"; "Sale Value (Cost)")
                    {
                    }
                    field("Sale Quantity"; "Sale Quantity")
                    {
                        Caption = 'Quantity';
                    }
                }
                group("Sales Orders")
                {
                    Caption = 'Sales Orders';
                    field("Outst. Quantity in Sales Order"; "Outst. Quantity in Sales Order")
                    {
                    }
                    field("NetOutst.Am.(LCY)inSalesOrder"; "NetOutst.Am.(LCY)inSalesOrder")
                    {
                    }
                }
                group("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                    field("Outst. Qty. in Purch. Order"; "Outst. Qty. in Purch. Order")
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    field("NetOutst.Am.(LCY)inPurchOrder"; "NetOutst.Am.(LCY)inPurchOrder")
                    {
                    }
                    field("Out. Gross Am. in Purch. Order"; "Out. Gross Am. in Purch. Order")
                    {
                    }
                }
                group(Inventory)
                {
                    Caption = 'Inventory';
                    field("Inventory Quantity"; "Inventory Quantity")
                    {
                    }
                    field("Inventory Value (Cost)"; "Inventory Value (Cost)")
                    {
                    }
                    field("Pos Adjmt. Quantity"; "Pos Adjmt. Quantity")
                    {
                    }
                    field("Pos Adjmt. Value (Cost)"; "Pos Adjmt. Value (Cost)")
                    {
                    }
                    field("Neg Adjmt. Quantity"; "Neg Adjmt. Quantity")
                    {
                    }
                    field("Neg Adjmt. Value (Cost)"; "Neg Adjmt. Value (Cost)")
                    {
                    }
                    field("Transfer Quantity"; "Transfer Quantity")
                    {
                    }
                    field("Transfer Adjmt. Value (Cost)"; "Transfer Adjmt. Value (Cost)")
                    {
                    }
                }
                group("Phys. inventory Differnce")
                {
                    Caption = 'Phys. inventory Differnce';
                    field("Phys. Inv. Diff. Quantity"; "Phys. Inv. Diff. Quantity")
                    {
                        Caption = 'Phys. Inv. Diff. Quantity';
                    }
                    field("Phys. Inv. Diff. Value (Cost)"; "Phys. Inv. Diff. Value (Cost)")
                    {
                        Caption = 'Phys. Inv. Diff. Value (Cost)';
                    }
                }
                group(RIT)
                {
                    Caption = 'RIT';
                    field("First Purch. Date"; FirstPurchDate_G)
                    {
                        Caption = 'Analyse from';
                        Editable = false;
                    }
                    field("To Date"; ToDate_G)
                    {
                        Caption = 'to';
                        Editable = false;
                    }
                    field("Nos Days"; NosDays_G)
                    {
                        Caption = 'Nos. of Day''s';
                        Editable = false;
                    }
                    field("Average Inventory"; AverageInventory_G)
                    {
                        Caption = 'Avarage Inventory';
                        Editable = false;
                    }
                    field(LUG; LUG_G)
                    {
                        Caption = 'RIT';
                        Editable = false;
                    }
                }
                group(References)
                {
                    Caption = 'References';
                    field("Profit Purch"; ProfitPurch_G)
                    {
                        Caption = 'Purchase Margin %';
                        Editable = false;
                    }
                    field("Profit Sales"; ProfitSales_G)
                    {
                        Caption = 'Sale Margin %';
                        Editable = false;
                    }
                    field("Profit Inventory"; ProfitInventory_G)
                    {
                        Caption = 'Inventory Margin %';
                        Editable = false;
                    }
                }
            }
            group(Details)
            {
                Caption = 'Details';
                field(FDim1FT; FDim1FT)
                {
                    CaptionClass = DimCaption_G[1];
                }
                field(FDim2FT; FDim2FT)
                {
                    CaptionClass = DimCaption_G[2];
                }
                field(FDim3FT; FDim3FT)
                {
                    CaptionClass = DimCaption_G[3];
                }
                field(FDim4FT; FDim4FT)
                {
                    CaptionClass = DimCaption_G[4];
                }
                field(FDim5FT; FDim5FT)
                {
                    CaptionClass = DimCaption_G[5];
                }
                field(FDim6FT; FDim6FT)
                {
                    CaptionClass = DimCaption_G[6];
                }
                field(FDim7FT; FDim7FT)
                {
                    CaptionClass = DimCaption_G[7];
                }
                field(FDim8FT; FDim8FT)
                {
                    CaptionClass = DimCaption_G[8];
                }
                field(FDim9FT; FDim9FT)
                {
                    CaptionClass = DimCaption_G[9];
                }
                field(FDim10FT; FDim10FT)
                {
                    CaptionClass = DimCaption_G[10];
                }
                field(GDim1FT; GDim1FT)
                {
                }
                field(GDim2FT; GDim2FT)
                {
                }
                field(SizeRunFT; SizeRunFT)
                {

                    trigger OnValidate()
                    begin
                        ResetLUG();
                    end;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Calc. &RIT")
            {
                Caption = 'Calc. &RIT';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CalculateLUG();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ShowDim();
        CalculateValues();
    end;

    trigger OnInit()
    begin
        Reset();
    end;

    trigger OnOpenPage()
    begin
        if not Get() then begin
            Reset();
            Init();
            Insert();
        end;
        Reset();

        if DefaultItemFilter_G <> '' then
            SetRange(ItemFT, DefaultItemFilter_G);
    end;

    var
        FashStat2_GT: Record "Fashion Statistic";
        ItemLedgerEntry_GT: Record "Item Ledger Entry";
        DialWindow_G: Dialog;
        DimCaption_G: array[10] of Text[30];
        LUG_G: Decimal;
        ProfitInventory_G: Decimal;
        ProfitPurch_G: Decimal;
        ProfitSales_G: Decimal;
        FirstPurchDate_G: Date;
        NosDays_G: Integer;
        InventoryDate_G: Date;
        InventoryTotal_G: Decimal;
        AverageInventory_G: Decimal;
        FromDate_G: Date;
        ToDate_G: Date;
        DefaultItemFilter_G: Code[20];
        k_G: Integer;
        ChangeInPrices_G: Decimal;
        DirectDiscount_G: Decimal;
        // GSPRinInventory_G: Decimal;

    [Scope('OnPrem')]
    procedure SetItem(ItemNo_P: Code[20])
    begin
        DefaultItemFilter_G := ItemNo_P;
    end;

    [Scope('OnPrem')]
    procedure CalculateValues()
    begin
        /*
        // Lagerspanne
        IF "Inventory Value Gross" = 0 THEN
          ProfitInventory_G := 0
        ELSE
          ProfitInventory_G := ("Inventory Value Gross" - "Inventory Value (Cost)") / "Inventory Value Gross" * 100;
        
        // Einkaufsspanne
        IF "Purchase Value Gross" = 0 THEN
          ProfitPurch_G := 0
        ELSE
          ProfitPurch_G := ("Purchase Value Gross" - "Purchase Value (Cost)") / "Purchase Value Gross" * 100;
        
        // Verkaufsspanne
        IF "Sale Value incl. VAT" = 0 THEN
          ProfitSales_G := 0
        ELSE
          ProfitSales_G := ("Sale Value incl. VAT" - "Sale Value (Cost)") / "Sale Value incl. VAT" * 100;
        
        ChangeInPrices_G := "Sales Inventory Value" - "Gross Sale Value incl. VAT";
        DirectDiscount_G := "Gross Sale Value incl. VAT" - "Sale Value incl. VAT" - "Gross Discount";
        GSPRinInventory_G := "GSPR Amount to-date" - "Realized GSPR Amount to-date";
        */

    end;

    [Scope('OnPrem')]
    procedure ShowDim()
    var
        FashionDefDim_LT: Record "Fashion Default Dimension";
    begin
        FashionDefDim_LT.FashDimCaptions(DimCaption_G);
    end;

    [Scope('OnPrem')]
    procedure CalculateLUG()
    begin
        FirstPurchDate_G := 0D;
        LUG_G := 0;
        AverageInventory_G := 0;

        FashStat2_GT.Reset();
        FashStat2_GT.Get();
        FashStat2_GT.CopyFilters(Rec);
        FromDate_G := 0D;
        ToDate_G := 0D;
        if FashStat2_GT.GetFilter(DateFT) <> '' then begin
            FromDate_G := FashStat2_GT.GetRangeMin(DateFT);
            ToDate_G := FashStat2_GT.GetRangeMax(DateFT);
        end;

        if FashStat2_GT.GetFilter(ItemFT) <> '' then begin
            ItemLedgerEntry_GT.Reset();
            ItemLedgerEntry_GT.SetCurrentKey("Entry Type", "Item No.", "Variant Code", "Drop Shipment", "Location Code", "Posting Date");
            ItemLedgerEntry_GT.SetRange("Entry Type", ItemLedgerEntry_GT."Entry Type"::Purchase);
            ItemLedgerEntry_GT.SetFilter("Item No.", FashStat2_GT.GetFilter(ItemFT));
            ItemLedgerEntry_GT.SetRange("Drop Shipment", false);
            if FashStat2_GT.GetFilter(LocFT) <> '' then
                ItemLedgerEntry_GT.SetRange("Location Code", FashStat2_GT.GetFilter(LocFT));
            ItemLedgerEntry_GT.SetRange(Positive, true);
            if FashStat2_GT.GetFilter(DateFT) <> '' then
                ItemLedgerEntry_GT.SetRange("Posting Date", FromDate_G, ToDate_G);
            if ItemLedgerEntry_GT.Find('-') then
                FirstPurchDate_G := ItemLedgerEntry_GT."Posting Date";
        end;

        if FirstPurchDate_G = 0D then
            FirstPurchDate_G := FromDate_G;
        if FirstPurchDate_G < CalcDate('<-CM-11M>', WorkDate()) then
            FirstPurchDate_G := CalcDate('<-CM-11M>', WorkDate());
        if ToDate_G > WorkDate() then
            ToDate_G := WorkDate();
        if ToDate_G = 0D then
            ToDate_G := WorkDate();

        NosDays_G := 0;
        InventoryTotal_G := 0;
        DialWindow_G.Open('@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
        k_G := ToDate_G - FirstPurchDate_G;

        for InventoryDate_G := FirstPurchDate_G to ToDate_G do begin
            DialWindow_G.Update(1, Round(NosDays_G / k_G * 10000, 1));
            FashStat2_GT.SetRange(DateFT, InventoryDate_G);
            FashStat2_GT.CalcFields("Inventory Value (Cost)");
            InventoryTotal_G := InventoryTotal_G + FashStat2_GT."Inventory Value (Cost)";
            NosDays_G := NosDays_G + 1;
        end;
        if NosDays_G > 0 then begin
            AverageInventory_G := InventoryTotal_G / NosDays_G;
            FashStat2_GT.SetRange(DateFT, FirstPurchDate_G, WorkDate());
            FashStat2_GT.CalcFields("Sale Value (Cost)");
            if AverageInventory_G <> 0 then
                LUG_G := FashStat2_GT."Sale Value (Cost)" / AverageInventory_G;
        end;
        DialWindow_G.Close();
    end;

    [Scope('OnPrem')]
    procedure ResetLUG()
    begin
        FirstPurchDate_G := 0D;
        ToDate_G := 0D;
        NosDays_G := 0;
        AverageInventory_G := 0;
        LUG_G := 0;
    end;
}


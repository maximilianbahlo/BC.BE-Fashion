/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
report 5079351 "BET FN Calculate Stock Depr"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Calculate Stockt. Depreciation';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Stock Depr Age Group" = r,
                      tabledata "BET FN Stock Depr Item Cat Prd" = r,
                      tabledata "BET FN Stocktaking Depr Invt" = rmi,
                      tabledata "BET FN Stocktaking Depr" = rm,
                      tabledata "BET FN Stock Depr Item Cat" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Phys. Inventory Ledger Entry" = r;

    dataset
    {
        dataitem(StocktakingDepreciation; "BET FN Stocktaking Depr")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            dataitem(StocktDeprItemCategory; "BET FN Stock Depr Item Cat")
            {
                DataItemLink = "No." = field("No."), "Stocktaking Date" = field("Stocktaking Date");
                DataItemTableView = sorting("No.", "Stocktaking Date", "Item Category Code");
                dataitem(ItemLedgerEntryTab; "Item Ledger Entry")
                {
                    DataItemLink = "Item Category Code" = field("Item Category Code");
                    DataItemTableView = sorting("Entry No.");

                    trigger OnAfterGetRecord()
                    var
                        AgeGroup_LT: Record "BET FN Stock Depr Age Group";
                        Item_LT: Record Item;
                        AgeGroupOrSeason_L: Code[10];
                        QuantBuffer_L: Decimal;
                        Reduction_L: Decimal;
                    begin
                        Count_G := Count_G + 1;
                        Window_G.Update(1, "BET FN Season");
                        Window_G.Update(2, "Item Category Code");
                        Window_G.Update(3, "Item No.");
                        Window_G.Update(5, "BET FN Colour");
                        Window_G.Update(6, "BET FN Size Run");
                        Window_G.Update(7, "BET FN Size");
                        Window_G.Update(8, "Location Code");
                        if "Lot No." <> '0' then
                            Window_G.Update(10, "Lot No.")
                        else
                            Window_G.Update(10, "BET FN GTIN Code");
                        Window_G.Update(11, Round(Count_G / TotalLines_G * 10000, 1));

                        QuantBuffer_L := 0;
                        ActualPrice_G := 0;
                        CalcFields("Cost Amount (Actual)");
                        case StocktakingDepreciation."Calculation Base" of
                            StocktakingDepreciation."Calculation Base"::"Current Inventory":
                                QuantBuffer_L := "Remaining Quantity";
                            StocktakingDepreciation."Calculation Base"::"Inventory at Stocktaking Date":
                                QuantBuffer_L := Quantity;
                        end;
                        if Quantity <> 0 then
                            ActualPrice_G := "Cost Amount (Actual)" / Quantity;

                        AgeGroupOrSeason_L := '';
                        Reduction_L := 0;
                        if StocktakingDepreciation."Depreciation Type" = StocktakingDepreciation."Depreciation Type"::"Age Group" then begin
                            AgeGroup_LT.Reset();
                            AgeGroup_LT.SetFilter("Start Date", '..%1', "BET FN Source Purchase Date");
                            AgeGroup_LT.SetFilter("End Date", '%1..', "BET FN Source Purchase Date");
                            if AgeGroup_LT.FindFirst() then
                                AgeGroupOrSeason_L := AgeGroup_LT.Code;

                            if StocktakingItemCatSeason_GT.Get(StocktakingDepreciation."No.", StocktakingDepreciation."Stocktaking Date",
                              "Item Category Code", AgeGroup_LT.Code)
                            then
                                Reduction_L := StocktakingItemCatSeason_GT."Depreciation %";

                        end else begin
                            AgeGroupOrSeason_L := "BET FN Season";
                            if StocktakingItemCatSeason_GT.Get(StocktakingDepreciation."No.", StocktakingDepreciation."Stocktaking Date",
                              "Item Category Code", "BET FN Season")
                            then
                                Reduction_L := StocktakingItemCatSeason_GT."Depreciation %";
                        end;

                        if not StocktakingInventory_GT.Get(StocktakingDepreciation."No.",
                                           StocktakingDepreciation."Stocktaking Date",
                                           "Item No.", AgeGroupOrSeason_L)
                        then begin
                            StocktakingInventory_GT.Init();
                            StocktakingInventory_GT."No." := StocktakingDepreciation."No.";
                            StocktakingInventory_GT."Stocktaking Date" := StocktakingDepreciation."Stocktaking Date";
                            Item_LT.Get("Item No.");
                            StocktakingInventory_GT.Division := Item_LT."BET FN Division";
                            StocktakingInventory_GT."Item Category Code" := "Item Category Code";
                            StocktakingInventory_GT."Comparison Stocktaking" := StocktakingDepreciation."Comparison Stocktaking";
                            StocktakingInventory_GT."Item No." := "Item No.";

                            StocktakingInventory_GT."Valuation Price" := ActualPrice_G;
                            StocktakingInventory_GT.Quantity := QuantBuffer_L;
                            StocktakingInventory_GT."Season Age Group" := AgeGroupOrSeason_L;

                            StocktakingInventory_GT."Item Category Depreciation %" := Reduction_L;

                            StocktakingInventory_GT."Value before Depreciation" :=
                              StocktakingInventory_GT.Quantity * StocktakingInventory_GT."Valuation Price";
                            StocktakingInventory_GT.Insert();
                        end else begin
                            StocktakingInventory_GT.Quantity := StocktakingInventory_GT.Quantity + QuantBuffer_L;
                            StocktakingInventory_GT."Value before Depreciation" :=
                               StocktakingInventory_GT."Value before Depreciation" + (ActualPrice_G * QuantBuffer_L);
                            if StocktakingInventory_GT.Quantity <> 0 then
                                StocktakingInventory_GT."Valuation Price" :=
                                  Round(StocktakingInventory_GT."Value before Depreciation" / StocktakingInventory_GT.Quantity)
                            else
                                StocktakingInventory_GT."Valuation Price" := 0;
                        end;
                        LastStockTaking_G := '';
                        StocktakingInventory_GT."Previous Stocktaking" := LastStockTaking_G;
                        StocktakingInventory_GT.Validate(Quantity);
                        StocktakingInventory_GT.Validate("Item Category Depreciation %");
                        StocktakingInventory_GT.Validate("Fashion Risk %");
                        StocktakingInventory_GT.Modify();
                    end;

                    trigger OnPreDataItem()
                    var
                        FormatTxt: Label '<+1D>';
                    begin
                        if StocktakingDepreciation."Calculation Base" = StocktakingDepreciation."Calculation Base"::"Phys. Inventory Ledger Entry"
                        then
                            CurrReport.Break();

                        Total_i_G := Total_i_G + 1;
                        Window_G.Update(12, Round(Total_i_G / Total_G * 10000, 1));

                        case StocktakingDepreciation."Calculation Base" of
                            StocktakingDepreciation."Calculation Base"::"Current Inventory":
                                begin
                                    Reset();
                                    SetCurrentKey("Entry Type", "Item Category Code", Open, "Location Code");
                                    SetRange("Item Category Code", StocktDeprItemCategory."Item Category Code");
                                    SetRange(Open, true);
                                    TotalLines_G := Count();
                                end;
                            StocktakingDepreciation."Calculation Base"::"Inventory at Stocktaking Date":
                                begin
                                    Reset();
                                    SetCurrentKey("Item Category Code", "Posting Date");
                                    SetRange("Item Category Code", StocktDeprItemCategory."Item Category Code");
                                    SetFilter("Posting Date", '..%1', CalcDate(FormatTxt, StocktakingDepreciation."Stocktaking Date"));
                                    TotalLines_G := Count();
                                end;
                        end;
                        Clear(Count_G);
                        if TotalLines_G = 0 then
                            TotalLines_G := 1;
                    end;
                }
                dataitem("Phys. Inventory Ledger Entry"; "Phys. Inventory Ledger Entry")
                {
                    DataItemLink = "BET FN Item Category Code" = field("Item Category Code");
                    DataItemTableView = sorting("Entry No.");

                    trigger OnAfterGetRecord()
                    begin
                        Count_G := Count_G + 1;
                        Window_G.Update(1, "BET FN Season");
                        Window_G.Update(2, "BET FN Item Category Code");
                        Window_G.Update(3, "Item No.");
                        Window_G.Update(5, "BET FN Colour");
                        Window_G.Update(6, "BET FN Size Run");
                        Window_G.Update(7, "BET FN Size");
                        Window_G.Update(8, "Location Code");
                        Window_G.Update(10, "BET FN GTIN Code");
                        Window_G.Update(11, Round(Count_G / TotalLines_G * 10000, 1));

                        ActualPrice_G := "Unit Cost";

                        if not StocktakingInventory_GT.Get(StocktakingDepreciation."No.",
                                           StocktakingDepreciation."Stocktaking Date",
                                           "Item No.", "BET FN Season")
                        then begin
                            StocktakingInventory_GT.Init();
                            StocktakingInventory_GT."No." := StocktakingDepreciation."No.";
                            StocktakingInventory_GT."Stocktaking Date" := StocktakingDepreciation."Stocktaking Date";
                            StocktakingInventory_GT.Division := ItemCat_GT."BET FN Division";
                            StocktakingInventory_GT."Item Category Code" := StocktDeprItemCategory."Item Category Code";
                            StocktakingInventory_GT."Comparison Stocktaking" := StocktakingDepreciation."Comparison Stocktaking";
                            StocktakingInventory_GT."Item No." := "Item No.";
                            StocktakingInventory_GT.Quantity := "Qty. (Phys. Inventory)";
                            StocktakingInventory_GT."Valuation Price" := ActualPrice_G;
                            StocktakingInventory_GT."Season Age Group" := "BET FN Season";
                            if StocktakingItemCatSeason_GT.Get(StocktakingDepreciation."No.", StocktakingDepreciation."Stocktaking Date",
                              "BET FN Item Category Code", "BET FN Season")
                            then
                                StocktakingInventory_GT."Item Category Depreciation %" := StocktakingItemCatSeason_GT."Depreciation %"
                            else
                                StocktakingInventory_GT."Item Category Depreciation %" := 0;
                            StocktakingInventory_GT."Value before Depreciation" :=
                              StocktakingInventory_GT.Quantity * StocktakingInventory_GT."Valuation Price";
                            StocktakingInventory_GT.Insert();
                        end else begin
                            StocktakingInventory_GT.Quantity := StocktakingInventory_GT.Quantity + "Qty. (Phys. Inventory)";
                            StocktakingInventory_GT."Value before Depreciation" :=
                               StocktakingInventory_GT."Value before Depreciation" + (ActualPrice_G * "Qty. (Phys. Inventory)");
                            if StocktakingInventory_GT.Quantity <> 0 then
                                StocktakingInventory_GT."Valuation Price" :=
                                  Round(StocktakingInventory_GT."Value before Depreciation" / StocktakingInventory_GT.Quantity)
                            else
                                StocktakingInventory_GT."Valuation Price" := 0;
                        end;
                        StocktakingInventory_GT."Previous Stocktaking" := LastStockTaking_G;
                        StocktakingInventory_GT.Validate(Quantity);
                        StocktakingInventory_GT.Validate("Item Category Depreciation %");
                        StocktakingInventory_GT.Validate("Fashion Risk %");
                        StocktakingInventory_GT.Modify();
                    end;

                    trigger OnPreDataItem()
                    begin
                        if StocktakingDepreciation."Calculation Base" <> StocktakingDepreciation."Calculation Base"::"Phys. Inventory Ledger Entry"
                        then
                            CurrReport.Break();
                        Total_i_G := Total_i_G + 1;
                        Window_G.Update(12, Round(Total_i_G / Total_G * 10000, 1));
                        SetCurrentKey("Posting Date", "BET FN Item Category Code");
                        SetRange("Posting Date", StocktakingDepreciation."Stocktaking Date");
                        SetRange("BET FN Item Category Code", StocktDeprItemCategory."Item Category Code");
                        TotalLines_G := Count();
                        Clear(Count_G);
                        if TotalLines_G = 0 then
                            TotalLines_G := 1;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    ItemCat_GT.Get("Item Category Code");
                end;

                trigger OnPreDataItem()
                var
                    CreateStocktDepreciationLbl: Label 'Create Stockt. Depreciation\               Item Category    #2########\             Location      #8########\            Season          #1########\            Item No.            #3########\             Material         #4########\             Colour            #5########\             Size Run         #6########\             Size             #7########\             Identno.          #10##################\            @11@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\             @12@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@', Comment = '%1 %2 %3 %4 %5 %6 %7 %8 %9 %10 %11 %12';
                begin
                    Window_G.Open(CreateStocktDepreciationLbl);

                    Total_G := Count();
                    Clear(Total_i_G);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                TestField("Stocktaking Date");
                TestField(Status, Status::Prepared);

                Status := Status::Calculated;
                Modify();
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        StocktakingItemCatSeason_GT: Record "BET FN Stock Depr Item Cat Prd";
        StocktakingInventory_GT: Record "BET FN Stocktaking Depr Invt";
        ItemCat_GT: Record "Item Category";
        LastStockTaking_G: Code[20];
        ActualPrice_G: Decimal;
        TotalLines_G: Decimal;
        Window_G: Dialog;
        Count_G: Integer;
        Total_G: Integer;
        Total_i_G: Integer;

}


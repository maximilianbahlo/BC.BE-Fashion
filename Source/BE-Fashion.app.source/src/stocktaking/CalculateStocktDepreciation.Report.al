/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
report 5079351 "Calculate Stockt. Depreciation"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Calculate Stockt. Depreciation';
    ProcessingOnly = true;

    dataset
    {
        dataitem(StocktakingDepreciation; "Stocktaking Depreciation")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            dataitem(StocktDeprItemCategory; "Stockt. Depr. Item Category")
            {
                DataItemLink = "No." = FIELD("No."), "Stocktaking Date" = FIELD("Stocktaking Date");
                DataItemTableView = SORTING("No.", "Stocktaking Date", "Item Category Code");
                dataitem(ItemLedgerEntryTab; "Item Ledger Entry")
                {
                    DataItemLink = "Item Category Code" = FIELD("Item Category Code");
                    DataItemTableView = SORTING("Entry No.");

                    trigger OnAfterGetRecord()
                    var
                        AgeGroup_LT: Record "Stockt. Depr. Age Group";
                        Item_LT: Record Item;
                        QuantBuffer_L: Decimal;
                        AgeGroupOrSeason_L: Code[10];
                        Reduction_L: Decimal;
                    begin
                        Count_G := Count_G + 1;
                        Window_G.Update(1, Season);
                        Window_G.Update(2, "Item Category Code");
                        Window_G.Update(3, "Item No.");
                        Window_G.Update(5, Colour);
                        Window_G.Update(6, "Size Run");
                        Window_G.Update(7, Size);
                        Window_G.Update(8, "Location Code");
                        if "Lot No." <> '0' then
                            Window_G.Update(10, "Lot No.")
                        else
                            Window_G.Update(10, "EAN-Code");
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
                            AgeGroup_LT.SetFilter("Start Date", '..%1', "Source Purchase Date");
                            AgeGroup_LT.SetFilter("End Date", '%1..', "Source Purchase Date");
                            if AgeGroup_LT.Find('-') then
                                AgeGroupOrSeason_L := AgeGroup_LT.Code;

                            if StocktakingItemCatSeason_GT.Get(StocktakingDepreciation."No.", StocktakingDepreciation."Stocktaking Date",
                              "Item Category Code", AgeGroup_LT.Code)
                            then
                                Reduction_L := StocktakingItemCatSeason_GT."Depreciation %";

                        end else begin
                            AgeGroupOrSeason_L := Season;
                            if StocktakingItemCatSeason_GT.Get(StocktakingDepreciation."No.", StocktakingDepreciation."Stocktaking Date",
                              "Item Category Code", Season)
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
                            StocktakingInventory_GT.Division := Item_LT.Division;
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
                    DataItemLink = "Item Category Code" = FIELD("Item Category Code");
                    DataItemTableView = SORTING("Entry No.");

                    trigger OnAfterGetRecord()
                    begin
                        Count_G := Count_G + 1;
                        Window_G.Update(1, Season);
                        Window_G.Update(2, "Item Category Code");
                        Window_G.Update(3, "Item No.");
                        Window_G.Update(5, Colour);
                        Window_G.Update(6, "Size Run");
                        Window_G.Update(7, Size);
                        Window_G.Update(8, "Location Code");
                        Window_G.Update(10, "EAN-Code");
                        Window_G.Update(11, Round(Count_G / TotalLines_G * 10000, 1));

                        ActualPrice_G := "Unit Cost";

                        if not StocktakingInventory_GT.Get(StocktakingDepreciation."No.",
                                           StocktakingDepreciation."Stocktaking Date",
                                           "Item No.", Season)
                        then begin
                            StocktakingInventory_GT.Init();
                            StocktakingInventory_GT."No." := StocktakingDepreciation."No.";
                            StocktakingInventory_GT."Stocktaking Date" := StocktakingDepreciation."Stocktaking Date";
                            StocktakingInventory_GT.Division := ItemCat_GT.Division;
                            StocktakingInventory_GT."Item Category Code" := StocktDeprItemCategory."Item Category Code";
                            StocktakingInventory_GT."Comparison Stocktaking" := StocktakingDepreciation."Comparison Stocktaking";
                            StocktakingInventory_GT."Item No." := "Item No.";
                            StocktakingInventory_GT.Quantity := "Qty. (Phys. Inventory)";
                            StocktakingInventory_GT."Valuation Price" := ActualPrice_G;
                            StocktakingInventory_GT."Season Age Group" := Season;
                            if StocktakingItemCatSeason_GT.Get(StocktakingDepreciation."No.", StocktakingDepreciation."Stocktaking Date",
                              "Item Category Code", Season)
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
                        SetCurrentKey("Posting Date", "Item Category Code");
                        SetRange("Posting Date", StocktakingDepreciation."Stocktaking Date");
                        SetRange("Item Category Code", StocktDeprItemCategory."Item Category Code");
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
        ItemCat_GT: Record "Item Category";
        StocktakingItemCatSeason_GT: Record "Stockt. Depr.% Item C./Period";
        StocktakingInventory_GT: Record "Stockt. Depr. Inventory";
        Window_G: Dialog;
        LastStockTaking_G: Code[20];
        ActualPrice_G: Decimal;
        TotalLines_G: Decimal;
        Total_G: Integer;
        Total_i_G: Integer;
        Count_G: Integer;

}


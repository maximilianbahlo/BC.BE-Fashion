/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
report 5079350 "BET FN Prepare Stock Depr"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Prepare Stockt. Depreciation';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Season" = r,
                      tabledata "BET FN Stock Depr Age Group" = r,
                      tabledata "BET FN Stock Depr Div" = ri,
                      tabledata "BET FN Stock Depr Div Prd" = ri,
                      tabledata "BET FN Stock Depr Item Cat" = ri,
                      tabledata "BET FN Stock Depr Item Cat Prd" = ri,
                      tabledata "BET FN Stocktaking Depr" = rm,
                      tabledata "Item Category" = r;

    dataset
    {
        dataitem("Stocktaking Depreciation"; "BET FN Stocktaking Depr")
        {
            RequestFilterFields = "No.", "Stocktaking Date", "Division Filter", "Item Category Filter", "Season Filter", "Age Group Filter";

            trigger OnAfterGetRecord()
            begin
                TestField(Status, Status::Open);

                ItemCategory_GT.SetFilter("BET FN Division", GetFilter("Division Filter"));
                ItemCategory_GT.SetFilter(Code, GetFilter("Item Category Filter"));

                if ItemCategory_GT.Find('-') then
                    repeat
                        Window_GT.Update(1, ItemCategory_GT.Code);
                        if not StocktDeprDivision_GT.Get("No.", "Stocktaking Date", ItemCategory_GT."BET FN Division") then begin
                            StocktDeprDivision_GT.Init();
                            StocktDeprDivision_GT."No." := "No.";
                            StocktDeprDivision_GT."Stocktaking Date" := "Stocktaking Date";
                            StocktDeprDivision_GT."Comparison Stocktaking" := "Comparison Stocktaking";
                            StocktDeprDivision_GT.Division := ItemCategory_GT."BET FN Division";
                            StocktDeprDivision_GT."Depreciation Type" := "Depreciation Type";
                            StocktDeprDivision_GT.Insert();
                        end;

                        if not StocktDeprItemCategory_GT.Get("No.", "Stocktaking Date", ItemCategory_GT.Code) then begin
                            StocktDeprItemCategory_GT.Init();
                            StocktDeprItemCategory_GT."No." := "No.";
                            StocktDeprItemCategory_GT."Stocktaking Date" := "Stocktaking Date";
                            StocktDeprItemCategory_GT."Item Category Code" := ItemCategory_GT.Code;
                            StocktDeprItemCategory_GT.Division := ItemCategory_GT."BET FN Division";
                            StocktDeprItemCategory_GT."Comparison Stocktaking" := "Comparison Stocktaking";
                            StocktDeprItemCategory_GT."Depreciation Type" := "Depreciation Type";
                            StocktDeprItemCategory_GT.Insert();
                        end;

                        if GetFilter("Season Filter") <> '' then
                            Season_GT.SetFilter(Code, GetFilter("Season Filter"));

                        case "Depreciation Type" of
                            "Depreciation Type"::Season:
                                begin
                                    Season_GT.SetFilter(Code, GetFilter("Season Filter"));
                                    if Season_GT.Find('-') then
                                        repeat
                                            Window_GT.Update(2, Season_GT.Code + ' ' + Season_GT.Description);
                                            if not StocktDeprPercDivisionPeriod_G.Get("No.", "Stocktaking Date", ItemCategory_GT."BET FN Division", Season_GT.Code)
                                            then begin
                                                StocktDeprPercDivisionPeriod_G.Init();
                                                StocktDeprPercDivisionPeriod_G."No." := "No.";
                                                StocktDeprPercDivisionPeriod_G."Stocktaking Date" := "Stocktaking Date";
                                                StocktDeprPercDivisionPeriod_G.Division := ItemCategory_GT."BET FN Division";
                                                StocktDeprPercDivisionPeriod_G."Season Age Group" := Season_GT.Code;
                                                // StocktDeprPercDivisionPeriod_G."Depreciation %" := Season_GT."Reduction %"; replaced by Aging Sequence"
                                                StocktDeprPercDivisionPeriod_G."Comparison Stocktaking" := "Comparison Stocktaking";
                                                StocktDeprPercDivisionPeriod_G."Depreciation Type" := "Depreciation Type";
                                                StocktDeprPercDivisionPeriod_G.Insert();
                                            end;

                                            if not StocktDeprPercItemCatPeriod_GT.Get("No.", "Stocktaking Date", ItemCategory_GT.Code, Season_GT.Code) then begin
                                                StocktDeprPercItemCatPeriod_GT.Init();
                                                StocktDeprPercItemCatPeriod_GT."No." := "No.";
                                                StocktDeprPercItemCatPeriod_GT."Stocktaking Date" := "Stocktaking Date";
                                                StocktDeprPercItemCatPeriod_GT."Item Category Code" := ItemCategory_GT.Code;
                                                StocktDeprPercItemCatPeriod_GT."Season Age Group" := Season_GT.Code;
                                                // StocktDeprPercItemCatPeriod_GT."Depreciation %" := Season_GT."Reduction %"; replaced by Aging Sequence"
                                                StocktDeprPercItemCatPeriod_GT.Division := ItemCategory_GT."BET FN Division";
                                                StocktDeprPercItemCatPeriod_GT."Comparison Stocktaking" := "Comparison Stocktaking";
                                                StocktDeprPercItemCatPeriod_GT."Depreciation Type" := "Depreciation Type";
                                                StocktDeprPercItemCatPeriod_GT.Insert();
                                            end;
                                        until Season_GT.Next() = 0;
                                end;
                            "Depreciation Type"::"Age Group":
                                begin
                                    AgeGroup_GT.SetFilter(Code, GetFilter("Age Group Filter"));
                                    if AgeGroup_GT.Find('-') then
                                        repeat
                                            Window_GT.Update(2, AgeGroup_GT.Code + ' ' + AgeGroup_GT.Description);
                                            if not StocktDeprPercDivisionPeriod_G.Get("No.", "Stocktaking Date", ItemCategory_GT."BET FN Division", AgeGroup_GT.Code)
                                            then begin
                                                StocktDeprPercDivisionPeriod_G.Init();
                                                StocktDeprPercDivisionPeriod_G."No." := "No.";
                                                StocktDeprPercDivisionPeriod_G."Stocktaking Date" := "Stocktaking Date";
                                                StocktDeprPercDivisionPeriod_G.Division := ItemCategory_GT."BET FN Division";
                                                StocktDeprPercDivisionPeriod_G."Season Age Group" := AgeGroup_GT.Code;
                                                StocktDeprPercDivisionPeriod_G."Depreciation %" := AgeGroup_GT."Depreciation %";
                                                StocktDeprPercDivisionPeriod_G."Comparison Stocktaking" := "Comparison Stocktaking";
                                                StocktDeprPercDivisionPeriod_G."Depreciation Type" := "Depreciation Type";
                                                StocktDeprPercDivisionPeriod_G.Insert();
                                            end;

                                            if not StocktDeprPercItemCatPeriod_GT.Get("No.", "Stocktaking Date", ItemCategory_GT.Code, AgeGroup_GT.Code) then begin
                                                StocktDeprPercItemCatPeriod_GT.Init();
                                                StocktDeprPercItemCatPeriod_GT."No." := "No.";
                                                StocktDeprPercItemCatPeriod_GT."Stocktaking Date" := "Stocktaking Date";
                                                StocktDeprPercItemCatPeriod_GT."Item Category Code" := ItemCategory_GT.Code;
                                                StocktDeprPercItemCatPeriod_GT."Season Age Group" := AgeGroup_GT.Code;
                                                StocktDeprPercItemCatPeriod_GT."Depreciation %" := AgeGroup_GT."Depreciation %";
                                                StocktDeprPercItemCatPeriod_GT.Division := ItemCategory_GT."BET FN Division";
                                                StocktDeprPercItemCatPeriod_GT."Comparison Stocktaking" := "Comparison Stocktaking";
                                                StocktDeprPercItemCatPeriod_GT."Depreciation Type" := "Depreciation Type";
                                                StocktDeprPercItemCatPeriod_GT.Insert();
                                            end;
                                        until AgeGroup_GT.Next() = 0;
                                end;
                        end;
                    until ItemCategory_GT.Next() = 0;

                Status := Status::Prepared;
                Modify();
            end;

            trigger OnPostDataItem()
            begin
                Window_GT.Close();
            end;

            trigger OnPreDataItem()
            var
                ItemCategoryTxt: Label 'Item Category #1########   Season #2########################', Comment = '%1 %2';
            begin
                Window_GT.Open(ItemCategoryTxt);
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
        Season_GT: Record "BET FN Season";
        AgeGroup_GT: Record "BET FN Stock Depr Age Group";
        StocktDeprDivision_GT: Record "BET FN Stock Depr Div";
        StocktDeprPercDivisionPeriod_G: Record "BET FN Stock Depr Div Prd";
        StocktDeprItemCategory_GT: Record "BET FN Stock Depr Item Cat";
        StocktDeprPercItemCatPeriod_GT: Record "BET FN Stock Depr Item Cat Prd";
        ItemCategory_GT: Record "Item Category";
        Window_GT: Dialog;
}


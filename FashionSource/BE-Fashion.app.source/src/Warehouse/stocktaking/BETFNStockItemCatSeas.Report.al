/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
report 5079353 "BET FN Stock Item Cat Seas"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/StocktakingItemCatSeason.rdlc';
    Caption = 'Stocktaking Item Cat/Season';
    Extensible = true;
    Permissions = tabledata "Company Information" = r,
                      tabledata "BET FN Stocktaking Depr" = r,
                      tabledata "BET FN Stock Depr Item Cat" = r,
                      tabledata "BET FN Stock Depr Item Cat Prd" = r;

    dataset
    {
        dataitem(StocktakingDepreciation; "BET FN Stocktaking Depr")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            column(FORMAT_TODAY_0_4_; Format(Today(), 0, 4))
            {
            }
            column(USERID; UserId())
            {
            }
            column(Company_GT_Name; Company_GT.Name)
            {
            }
            column(StocktakingDepreciation__No__; "No.")
            {
            }
            column(StocktakingDepreciation__Stocktaking_Date_; "Stocktaking Date")
            {
            }
            column(StocktakingDepreciation_Description; Description)
            {
            }
            column(Stocktaking_DepreciationCaption; Stocktaking_DepreciationCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            dataitem(StocktDeprItemCategory; "BET FN Stock Depr Item Cat")
            {
                DataItemLink = "No." = field("No.");
                DataItemTableView = sorting("No.", "Stocktaking Date", "Item Category Code");
                PrintOnlyIfDetail = true;
                column(StocktDeprItemCategory_Description; Description)
                {
                }
                column(StocktDeprItemCategory__Item_Category_Code_; "Item Category Code")
                {
                }
                column(StocktDeprItemCPeriod__Depreciation_Amount_; StocktDeprItemCPeriod."Depreciation Amount")
                {
                }
                column(StocktDeprItemCPeriod__Value_after_Depreciation_; StocktDeprItemCPeriod."Value after Depreciation")
                {
                }
                column(StocktDeprItemCPeriod__Value_before_Depreciation_; StocktDeprItemCPeriod."Value before Depreciation")
                {
                }
                column(StocktDeprItemCategory_Description_Control46; Description)
                {
                }
                column(StocktDeprItemCategory__No__; "No.")
                {
                }
                column(Amount_of_DecrepationCaption; Amount_of_DecrepationCaptionLbl)
                {
                }
                column(Value_after_StocktakingCaption; Value_after_StocktakingCaptionLbl)
                {
                }
                column(Value_before_StocktakingCaption; Value_before_StocktakingCaptionLbl)
                {
                }
                column(SeasonCaption; SeasonCaptionLbl)
                {
                }
                column(QuantityCaption; QuantityCaptionLbl)
                {
                }
                column(StocktDeprItemCategory__Item_Category_Code_Caption; FieldCaption("Item Category Code"))
                {
                }
                column(Sum_for_StocktakingCaption; Sum_for_StocktakingCaptionLbl)
                {
                }
                column(StocktDeprItemCategory_Stocktaking_Date; "Stocktaking Date")
                {
                }
                dataitem(StocktDeprItemCPeriod; "BET FN Stock Depr Item Cat Prd")
                {
                    CalcFields = Quantity, "Value before Depreciation", "Value after Depreciation";
                    DataItemLink = "No." = field("No."), "Item Category Code" = field("Item Category Code");
                    DataItemTableView = sorting("No.", "Stocktaking Date", "Item Category Code", "Season Age Group");
                    column(StocktDeprItemCPeriod__Season_Age_Group_; "Season Age Group")
                    {
                    }
                    column(StocktDeprItemCPeriod_Quantity; Quantity)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(StocktDeprItemCPeriod__Value_before_Depreciation__Control27; "Value before Depreciation")
                    {
                    }
                    column(StocktDeprItemCPeriod__Value_after_Depreciation__Control29; "Value after Depreciation")
                    {
                    }
                    column(StocktDeprItemCPeriod__Depreciation_Amount__Control31; "Depreciation Amount")
                    {
                    }
                    column(StocktDeprItemCPeriod__Depreciation_Amount__Control12; "Depreciation Amount")
                    {
                    }
                    column(StocktDeprItemCPeriod__Value_after_Depreciation__Control15; "Value after Depreciation")
                    {
                    }
                    column(StocktDeprItemCPeriod__Value_before_Depreciation__Control20; "Value before Depreciation")
                    {
                    }
                    column(StocktDeprItemCPeriod_Quantity_Control36; Quantity)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(StocktDeprItemCPeriod_Description; Description)
                    {
                    }
                    column(StocktDeprItemCPeriod__Item_Category_Code_; "Item Category Code")
                    {
                    }
                    column(StocktDeprItemCPeriod__Depreciation_Amount__Control22; "Depreciation Amount")
                    {
                    }
                    column(StocktDeprItemCPeriod__Value_after_Depreciation__Control24; "Value after Depreciation")
                    {
                    }
                    column(StocktDeprItemCPeriod__Value_before_Depreciation__Control25; "Value before Depreciation")
                    {
                    }
                    column(StocktDeprItemCPeriod_Quantity_Control26; Quantity)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(StocktDeprItemCPeriod__Item_Category_Code__Control30; "Item Category Code")
                    {
                    }
                    column(StocktDeprItemCPeriod_Description_Control32; Description)
                    {
                    }
                    column(Total_Item_CategoryCaption; Total_Item_CategoryCaptionLbl)
                    {
                    }
                    column(StocktDeprItemCPeriod_No_; "No.")
                    {
                    }
                    column(StocktDeprItemCPeriod_Stocktaking_Date; "Stocktaking Date")
                    {
                    }
                }

                trigger OnPreDataItem()
                begin
                    // CurrReport.CreateTotals(StocktDeprItemCPeriod."Value before Depreciation",
                    //                         StocktDeprItemCPeriod."Value after Depreciation",
                    //                         StocktDeprItemCPeriod."Depreciation Amount");
                end;
            }

            trigger OnPreDataItem()
            begin
                // CurrReport.CreateTotals(StocktDeprItemCPeriod."Value before Depreciation",
                //                         StocktDeprItemCPeriod."Value after Depreciation",
                //                         StocktDeprItemCPeriod."Depreciation Amount");
                Company_GT.Get();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Only Item Cat."; OnlyItemCat_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Only Item Categories';
                        ToolTip = 'Specifies the value of the Only Item Categories field';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Company_GT: Record "Company Information";
        OnlyItemCat_G: Boolean;
        Amount_of_DecrepationCaptionLbl: Label 'Amount of Decrepation';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        QuantityCaptionLbl: Label 'Quantity';
        SeasonCaptionLbl: Label 'Season';
        Stocktaking_DepreciationCaptionLbl: Label 'Stocktaking Depreciation';
        Sum_for_StocktakingCaptionLbl: Label 'Sum for Stocktaking';
        Total_Item_CategoryCaptionLbl: Label 'Total Item Category';
        Value_after_StocktakingCaptionLbl: Label 'Value after Stocktaking';
        Value_before_StocktakingCaptionLbl: Label 'Value before Stocktaking';
}


/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
report 5079352 "BET FN Stocktaking By Valn"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/StocktakingbyValuation.rdlc';
    Caption = 'Stocktaking by Valuation';

    dataset
    {
        dataitem(StocktakingDepreciation; "BET FN Stocktaking Depr")
        {
            DataItemTableView = SORTING("No.");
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
                DataItemLink = "No." = FIELD("No.");
                DataItemTableView = SORTING("No.", "Stocktaking Date", "Item Category Code");
                column(StocktDeprItemCategory__Item_Category_Code_; "Item Category Code")
                {
                }
                column(StocktDeprItemCategory_Description; Description)
                {
                }
                column(StocktDeprInventory__Depreciation_Amount_; StocktDeprInventory."Depreciation Amount")
                {
                }
                column(StocktDeprInventory__Value_after_Depreciation_; StocktDeprInventory."Value after Depreciation")
                {
                }
                column(StocktDeprInventory__Value_before_Depreciation_; StocktDeprInventory."Value before Depreciation")
                {
                }
                column(StocktDeprItemCategory_Description_Control46; Description)
                {
                }
                column(StocktDeprItemCategory__No__; "No.")
                {
                }
                column(Item_CategoryCaption; Item_CategoryCaptionLbl)
                {
                }
                column(Sum_for_StocktakingCaption; Sum_for_StocktakingCaptionLbl)
                {
                }
                column(StocktDeprItemCategory_Stocktaking_Date; "Stocktaking Date")
                {
                }
                dataitem(StocktDeprInventory; "BET FN Stocktaking Depr Invt")
                {
                    CalcFields = Description;
                    DataItemLink = "No." = FIELD("No."), "Item Category Code" = FIELD("Item Category Code");
                    DataItemTableView = SORTING("No.", "Stocktaking Date", "Item Category Code", "Item No.", Colour, "Season Age Group");
                    column(Item_Category_Code_______Item_No________Colour; "Item Category Code" + ' ' + "Item No." + ' ' + Colour)
                    {
                    }
                    column(StocktDeprInventory_Description; Description)
                    {
                    }
                    column(StocktDeprInventory__Season_Age_Group_; "Season Age Group")
                    {
                    }
                    column(StocktDeprInventory_Quantity; Quantity)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(StocktDeprInventory__Valuation_Price_; "Valuation Price")
                    {
                    }
                    column(StocktDeprInventory__Value_before_Depreciation__Control27; "Value before Depreciation")
                    {
                    }
                    column(StocktDeprInventory__Value_after_Depreciation__Control29; "Value after Depreciation")
                    {
                    }
                    column(StocktDeprInventory__Depreciation_Amount__Control31; "Depreciation Amount")
                    {
                    }
                    column(StocktDeprInventory__Item_Category_Depreciation___; "Item Category Depreciation %")
                    {
                    }
                    column(StocktDeprInventory__Fashion_Risk___; "Fashion Risk %")
                    {
                    }
                    column(StocktDeprInventory__Depreciation_Amount__Control37; "Depreciation Amount")
                    {
                    }
                    column(StocktDeprInventory__Value_after_Depreciation__Control38; "Value after Depreciation")
                    {
                    }
                    column(StocktDeprInventory__Value_before_Depreciation__Control39; "Value before Depreciation")
                    {
                    }
                    column(StocktakingDepreciation_Description_Control40; StocktakingDepreciation.Description)
                    {
                    }
                    column(StocktDeprInventory__Item_Category_Code_; "Item Category Code")
                    {
                    }
                    column(StocktDeprInventory_Quantity_Control57; Quantity)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(StocktDeprInventory__Depreciation_Amount__Control58; "Depreciation Amount")
                    {
                    }
                    column(StocktDeprInventory__Value_after_Depreciation__Control59; "Value after Depreciation")
                    {
                    }
                    column(StocktDeprInventory__Value_before_Depreciation__Control61; "Value before Depreciation")
                    {
                    }
                    column(StocktDeprInventory_Quantity_Control62; Quantity)
                    {
                        DecimalPlaces = 0 : 0;
                    }
                    column(StocktakingDepreciation_Description_Control63; StocktakingDepreciation.Description)
                    {
                    }
                    column(StocktDeprInventory__Item_Category_Code__Control64; "Item Category Code")
                    {
                    }
                    column(ItemCaption; ItemCaptionLbl)
                    {
                    }
                    column(QuantityCaption; QuantityCaptionLbl)
                    {
                    }
                    column(average_PriceCaption; average_PriceCaptionLbl)
                    {
                    }
                    column(Value_before_StocktakingCaption; Value_before_StocktakingCaptionLbl)
                    {
                    }
                    column(SeasonCaption; SeasonCaptionLbl)
                    {
                    }
                    column(RiskCaption; RiskCaptionLbl)
                    {
                    }
                    column(Value_after_StocktakingCaption; Value_after_StocktakingCaptionLbl)
                    {
                    }
                    column(Amount_of_DecrepationCaption; Amount_of_DecrepationCaptionLbl)
                    {
                    }
                    column(from_SeasonCaption; from_SeasonCaptionLbl)
                    {
                    }
                    column(Amount_of_DecrepationCaption_Control12; Amount_of_DecrepationCaption_Control12Lbl)
                    {
                    }
                    column(Value_after_StocktakingCaption_Control15; Value_after_StocktakingCaption_Control15Lbl)
                    {
                    }
                    column(RiskCaption_Control30; RiskCaption_Control30Lbl)
                    {
                    }
                    column(SeasonCaption_Control33; SeasonCaption_Control33Lbl)
                    {
                    }
                    column(Value_before_StocktakingCaption_Control53; Value_before_StocktakingCaption_Control53Lbl)
                    {
                    }
                    column(average_PriceCaption_Control54; average_PriceCaption_Control54Lbl)
                    {
                    }
                    column(from_SeasonCaption_Control55; from_SeasonCaption_Control55Lbl)
                    {
                    }
                    column(ItemCaption_Control56; ItemCaption_Control56Lbl)
                    {
                    }
                    column(Sum_for_Item_CategoryCaption; Sum_for_Item_CategoryCaptionLbl)
                    {
                    }
                    column(Item_CategoryCaption_Control65; Item_CategoryCaption_Control65Lbl)
                    {
                    }
                    column(StocktDeprInventory_No_; "No.")
                    {
                    }
                    column(StocktDeprInventory_Stocktaking_Date; "Stocktaking Date")
                    {
                    }
                    column(StocktDeprInventory_Item_No_; "Item No.")
                    {
                    }
                }

                trigger OnPreDataItem()
                begin
                    //
                    // CurrReport.CreateTotals(StocktDeprInventory."Value before Depreciation", StocktDeprInventory."Value after Depreciation",
                    //                         StocktDeprInventory."Depreciation Amount");
                end;
            }

            trigger OnPreDataItem()
            begin
                // CurrReport.CreateTotals(StocktDeprInventory."Value before Depreciation", StocktDeprInventory."Value after Depreciation",
                //                         StocktDeprInventory."Depreciation Amount");
                Company_GT.Get();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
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
        Stocktaking_DepreciationCaptionLbl: Label 'Stocktaking Depreciation';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Item_CategoryCaptionLbl: Label 'Item Category';
        Sum_for_StocktakingCaptionLbl: Label 'Sum for Stocktaking';
        ItemCaptionLbl: Label 'Item';
        QuantityCaptionLbl: Label 'Quantity';
        average_PriceCaptionLbl: Label 'average Price';
        Value_before_StocktakingCaptionLbl: Label 'Value before Stocktaking';
        SeasonCaptionLbl: Label '% Season';
        RiskCaptionLbl: Label '% Risk';
        Value_after_StocktakingCaptionLbl: Label 'Value after Stocktaking';
        Amount_of_DecrepationCaptionLbl: Label 'Amount of Decrepation';
        from_SeasonCaptionLbl: Label 'from Season';
        Amount_of_DecrepationCaption_Control12Lbl: Label 'Amount of Decrepation';
        Value_after_StocktakingCaption_Control15Lbl: Label 'Value after Stocktaking';
        RiskCaption_Control30Lbl: Label '% Risk';
        SeasonCaption_Control33Lbl: Label '% Season';
        Value_before_StocktakingCaption_Control53Lbl: Label 'Value before Stocktaking';
        average_PriceCaption_Control54Lbl: Label 'average Price';
        from_SeasonCaption_Control55Lbl: Label 'from Season';
        ItemCaption_Control56Lbl: Label 'Item';
        Sum_for_Item_CategoryCaptionLbl: Label 'Sum for Item Category';
        Item_CategoryCaption_Control65Lbl: Label 'Item Category';
}


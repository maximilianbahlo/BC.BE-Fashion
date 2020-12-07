/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138645 "BET FN Planning Doc Lvl Lyo"
{
    Caption = 'Planning Document Level Layout';
    DataCaptionFields = "Planning Document No.", "Planning Document Level Index";
    PageType = Card;
    SourceTable = "BET FN Planning Document Level";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(GlobalLayout; GlobalLayout_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GlobalLayout.';
                    Caption = 'Use Global Settings.';

                    trigger OnValidate()
                    var
                        TransferGlobalLayoutQst: Label 'Transfer global Layout to all Levels?';
                    begin
                        if GlobalLayout_G then begin
                            if Confirm(TransferGlobalLayoutQst, false) then begin
                                SetLevelLayoutToGlobal("Planning Document No.");
                                CurrPage.Update();
                            end
                            else
                                GlobalLayout_G := false;
                        end else
                            if AllControlsEmpty() then
                                GetGlobalLayout();

                        SetControlsEditable();
                    end;
                }
            }
            group("Planning Values")
            {
                Caption = 'Planning Values';
                group("Plan Sales Values")
                {
                    Caption = 'Plan Sales Values';
                    field("Plan Sales Amount"; "Plan Sales Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Amount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sal. Am. incl. Discount"; "Plan Sal. Am. incl. Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sal. Am. incl. Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Percentage"; "Plan Sales Percentage")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Percentage.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Discount"; "Plan Sales Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Discount %"; "Plan Sales Discount %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Discount %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sal. Am. Difference %"; "Plan Sal. Am. Difference %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sal. Am. Difference %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Init. Inv."; "Plan Sales Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Closing Inv."; "Plan Sales Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Inv. Change"; "Plan Sales Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Gross Sales Pr. Reduction"; "Plan Gross Sales Pr. Reduction")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Gross Sales Pr. Reduction.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Am. Purchase"; "Plan Sales Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Am. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Avg. Inv."; "Plan Sales Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Plan Purchase Values")
                {
                    Caption = 'Plan Purchase Values';
                    field("Plan Cost of Sales"; "Plan Cost of Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost of Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost of Sales %"; "Plan Cost of Sales %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost of Sales %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Init. Inv."; "Plan Cost Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Closing Inv."; "Plan Cost Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Inv. Change"; "Plan Cost Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Am. Purchase"; "Plan Cost Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Am. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Avg. Inv."; "Plan Cost Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Am. Purch. 1-5"; "Plan Cost Am. Purch. 1-5")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Am. Purch. 1-5.';
                    }
                }
                group("Plan Quantities")
                {
                    Caption = 'Plan Quantities';
                    field("Plan Qty. Sale"; "Plan Qty. Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Sale.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Sale Diff. %"; "Plan Qty. Sale Diff. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Sale Diff. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Init. Inv."; "Plan Qty. Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Closing Inv."; "Plan Qty. Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Inv. Change"; "Plan Qty. Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Closing Inv. %"; "Plan Qty. Closing Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Closing Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Purchase"; "Plan Qty. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Avg. Inv."; "Plan Qty. Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Plan Avg. Prices")
                {
                    Caption = 'Plan Avg. Prices';
                    field("Plan S.Price Sales"; "Plan S.Price Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan S.Price incl. Discount"; "Plan S.Price incl. Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price incl. Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan S.Price Purchase"; "Plan S.Price Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan S.Price Init. Inv."; "Plan S.Price Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan S.Price Closing Inv."; "Plan S.Price Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan P.Price Sales"; "Plan P.Price Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan P.Price Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan P.Price Purchase"; "Plan P.Price Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan P.Price Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan P.Price Init. Inv."; "Plan P.Price Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan P.Price Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan P.Price Closing Inv."; "Plan P.Price Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan P.Price Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Plan Calculations")
                {
                    Caption = 'Plan Calculations';
                    field("Plan Inv. Turnover"; "Plan Inv. Turnover")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Inv. Turnover.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Sales %"; "Plan Calc. Sales %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Sales %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Sales incl. Disc. %"; "Plan Calc. Sales incl. Disc. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Sales incl. Disc. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Purchase %"; "Plan Calc. Purchase %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Purchase %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Init. Inv. %"; "Plan Calc. Init. Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Init. Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Closing Inv. %"; "Plan Calc. Closing Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Closing Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                }
            }
            group("Reference Values")
            {
                Caption = 'Reference Values';
                group("Reference Sales Values")
                {
                    Caption = 'Reference Sales Values';
                    field("Ref. Sales Amount"; "Ref. Sales Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Amount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sal. Am. incl. Discount"; "Ref. Sal. Am. incl. Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sal. Am. incl. Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Percentage"; "Ref. Sales Percentage")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Percentage.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Discount"; "Ref. Sales Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Discount %"; "Ref. Sales Discount %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Discount %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Init. Inv."; "Ref. Sales Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Closing Inv."; "Ref. Sales Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Inv. Change"; "Ref. Sales Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Gross Sales Pr. Reduction"; "Ref. Gross Sales Pr. Reduction")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Gross Sales Pr. Reduction.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Am. Purchase"; "Ref. Sales Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Am. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Avg. Inv."; "Ref. Sales Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Reference Purchase Values")
                {
                    Caption = 'Reference Purchase Values';
                    field("Ref. Cost of Sales"; "Ref. Cost of Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost of Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Init. Inv."; "Ref. Cost Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Closing Inv."; "Ref. Cost Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Inv. Change"; "Ref. Cost Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Val. Purchase"; "Ref. Cost Val. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Val. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Avg. Inv."; "Ref. Cost Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Reference Quantities")
                {
                    Caption = 'Reference Quantities';
                    field("Ref. Qty. Sale"; "Ref. Qty. Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Sale.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Init. Inv."; "Ref. Qty. Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Closing Inv."; "Ref. Qty. Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Inv. Change"; "Ref. Qty. Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Closing Inv. %"; "Ref. Qty. Closing Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Closing Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Purchase"; "Ref. Qty. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Avg. Inv."; "Ref. Qty. Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Reference Avg. Prices")
                {
                    Caption = 'Reference Avg. Prices';
                    field("Ref. S.Price Sales"; "Ref. S.Price Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. S.Price incl. Discount"; "Ref. S.Price incl. Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price incl. Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. S.Price Purchase"; "Ref. S.Price Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. S.Price Init. Inv."; "Ref. S.Price Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. S.Price Closing Inv."; "Ref. S.Price Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. P.Price Sales"; "Ref. P.Price Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. P.Price Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. P.Price Purchase"; "Ref. P.Price Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. P.Price Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. P.Price Init. Inv."; "Ref. P.Price Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. P.Price Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. P.Price Closing Inv."; "Ref. P.Price Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. P.Price Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Reference Calculations")
                {
                    Caption = 'Reference Calculations';
                    field("Ref. Inv. Turnover"; "Ref. Inv. Turnover")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Inv. Turnover.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Sales %"; "Ref. Calc. Sales %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Sales %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Sales incl. Disc. %"; "Ref. Calc. Sales incl. Disc. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Sales incl. Disc. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Purchase %"; "Ref. Calc. Purchase %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Purchase %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Init. Inv. %"; "Ref. Calc. Init. Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Init. Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Closing Inv. %"; "Ref. Calc. Closing Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Closing Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                }
            }
            group("Planning Target")
            {
                Caption = 'Planning Target';
                Enabled = DocIsControlDoc_G;
                group("Target Sales Values")
                {
                    Caption = 'Target Sales Values';
                    field("Plan Target Sales Amount"; "Plan Target Sales Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sales Amount.';
                    }
                    field("Plan Target Sales Discount"; "Plan Target Sales Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sales Discount.';
                    }
                    field("Plan Target G.S.P. Reduction"; "Plan Target G.S.P. Reduction")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target G.S.P. Reduction.';
                    }
                    field("Plan Target Sal. Am. Purch."; "Plan Target Sal. Am. Purch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sal. Am. Purch.';
                    }
                    field("Plan Target Sales Init. Inv."; "Plan Target Sales Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sales Init. Inv.';
                    }
                    field("Plan Target Sales Closing Inv."; "Plan Target Sales Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sales Closing Inv.';
                    }
                }
                group("Target Purchase Values")
                {
                    Caption = 'Target Purchase Values';
                    field("Plan Target Cost of Sales"; "Plan Target Cost of Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Cost of Sales.';
                    }
                    field("Plan Target Cost Am. Purch."; "Plan Target Cost Am. Purch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Cost Am. Purch.';
                    }
                    field("Plan Target Cost Init. Inv."; "Plan Target Cost Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Cost Init. Inv.';
                    }
                    field("Plan Target Cost Closing Inv."; "Plan Target Cost Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Cost Closing Inv.';
                    }
                }
                group("Target Quantity")
                {
                    Caption = 'Target Quantity';
                    field("Plan Target Qty. Sale"; "Plan Target Qty. Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Qty. Sale.';
                    }
                    field("Plan Target Qty. Purchase"; "Plan Target Qty. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Qty. Purchase.';
                    }
                    field("Plan Target Qty. Init. Inv."; "Plan Target Qty. Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Qty. Init. Inv.';
                    }
                    field("Plan Target Qty. Closing Inv."; "Plan Target Qty. Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Qty. Closing Inv.';
                    }
                }
            }
            group("Actual Values")
            {
                Caption = 'Actual Values';
                Enabled = DocIsControlDoc_G;
                group("Actual Sales Values")
                {
                    Caption = 'Actual Sales Values';
                    field("Actual Sales Amount"; "Actual Sales Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Amount.';
                    }
                    field("Actual Sales Discount"; "Actual Sales Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Discount.';
                    }
                    field("Actual Gross Sales Pr. Red."; "Actual Gross Sales Pr. Red.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Gross Sales Pr. Red.';
                    }
                    field("Actual Sales Am. Purchase"; "Actual Sales Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Am. Purchase.';
                    }
                    field("Actual Sales Init. Inv."; "Actual Sales Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Init. Inv.';
                    }
                    field("Actual Sales Closing Inv."; "Actual Sales Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Closing Inv.';
                    }
                }
                group("Actual Purchase Values")
                {
                    Caption = 'Actual Purchase Values';
                    field("Actual Cost of Sales"; "Actual Cost of Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Cost of Sales.';
                    }
                    field("Actual Cost Am. Purchase"; "Actual Cost Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Cost Am. Purchase.';
                    }
                    field("Actual Cost Init. Inv."; "Actual Cost Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Cost Init. Inv.';
                    }
                    field("Actual Cost Closing Inv."; "Actual Cost Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Cost Closing Inv.';
                    }
                }
                group("Actual Quantity")
                {
                    Caption = 'Actual Quantity';
                    field("Actual Qty. Sale"; "Actual Qty. Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Qty. Sale.';
                    }
                    field("Actual Qty. Purchase"; "Actual Qty. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Qty. Purchase.';
                    }
                    field("Actual Qty. Init. Inv."; "Actual Qty. Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Qty. Init. Inv.';
                    }
                    field("Actual Qty. Closing Inv."; "Actual Qty. Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Qty. Closing Inv.';
                    }
                }
                group("offene Bestellungen")
                {
                    Caption = 'offene Bestellungen';
                    field("Purch. Order Outst. Amt."; "Purch. Order Outst. Amt.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch. Order Outst. Amt.';
                    }
                    field("Purch. Order Outst. Amt. Net."; "Purch. Order Outst. Amt. Net.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch. Order Outst. Amt. Net.';
                    }
                    field("Purch. Order Outst. Qty."; "Purch. Order Outst. Qty.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch. Order Outst. Qty.';
                    }
                }
                field("Free Purchase Limit"; "Free Purchase Limit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Free Purchase Limit.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(OK)
            {
                ApplicationArea = All;
                Caption = 'OK';
                Tooltip = 'OK';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PlanDoc_LT: Record "BET FN Planning Document";
                begin
                    if PlanDoc_LT.Get("Planning Document No.") then begin
                        PlanDoc_LT."Use Global Layout" := GlobalLayout_G;
                        PlanDoc_LT.Modify();
                    end;
                    CurrPage.Close();
                end;
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Fix Layout as Global Layout.")
                {
                    ApplicationArea = All;
                    Caption = 'Fix Layout as Global Layout.';
                    Tooltip = 'Fix Layout as Global Layout.';
                    Image = SetupColumns;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        SetGlobalLayout();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin
        if PlanDoc_LT.Get("Planning Document No.") then
            GlobalLayout_G := PlanDoc_LT."Use Global Layout"
        else
            GlobalLayout_G := false;

        //### Planvorgaben und Ist-Werte nur bei Kontrollbeleg einblenden:
        DocIsControlDoc_G := (PlanDoc_LT."Document Type" = PlanDoc_LT."Document Type"::"Control Document");

        SetControlsEditable();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin
        if PlanDoc_LT.Get("Planning Document No.") then begin
            PlanDoc_LT."Use Global Layout" := GlobalLayout_G;
            PlanDoc_LT.Modify();
        end;
    end;

    var
        GlobalLayout_G: Boolean;
        [InDataSet]
        FieldsEditable_G: Boolean;
        DocIsControlDoc_G: Boolean;

    [Scope('OnPrem')]
    procedure SetControlsEditable()
    begin
        FieldsEditable_G := not GlobalLayout_G;
    end;

    [Scope('OnPrem')]
    procedure SetGlobalLayout()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        RR_Level: RecordRef;
        RR_Doc: RecordRef;
        FR_Level: FieldRef;
        FR_Doc: FieldRef;
        i: Integer;
    begin
        PlanDoc_LT.Get("Planning Document No.");

        RR_Level.GetTable(Rec);
        RR_Doc.GetTable(PlanDoc_LT);
        for i := 12000 to 15000 do
            if RR_Level.FieldExist(i) and RR_Doc.FieldExist(i) then begin
                FR_Level := RR_Level.Field(i);
                FR_Doc := RR_Doc.Field(i);
                FR_Doc.Value := FR_Level.Value();
            end;
        RR_Doc.Modify();
    end;

    [Scope('OnPrem')]
    procedure GetGlobalLayout()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        RR_Level: RecordRef;
        RR_Doc: RecordRef;
        FR_Level: FieldRef;
        FR_Doc: FieldRef;
        i: Integer;
    begin
        PlanDoc_LT.Get("Planning Document No.");

        RR_Level.GetTable(Rec);
        RR_Doc.GetTable(PlanDoc_LT);
        for i := 12000 to 15000 do
            if RR_Level.FieldExist(i) and RR_Doc.FieldExist(i) then begin
                FR_Level := RR_Level.Field(i);
                FR_Doc := RR_Doc.Field(i);
                FR_Level.Value := FR_Doc.Value();
            end;
        RR_Level.Modify();
    end;

    [Scope('OnPrem')]
    procedure AllControlsEmpty(): Boolean
    begin
        if not
          ("Plan Sales Amount" or
           "Plan Sal. Am. incl. Discount" or
           "Plan Sales Discount" or
           "Plan Sales Discount %" or
           "Plan Sales Init. Inv." or
           "Plan Sales Closing Inv." or
           "Plan Sales Inv. Change" or
           "Plan Gross Sales Pr. Reduction" or
           "Plan Sales Am. Purchase" or
           "Plan Sales Avg. Inv." or
           "Plan Qty. Sale" or
           "Plan Qty. Sale Diff. %" or
           "Plan Qty. Init. Inv." or
           "Plan Qty. Closing Inv." or
           "Plan Qty. Inv. Change" or
           "Plan Qty. Closing Inv. %" or
           "Plan Qty. Purchase" or
           "Plan Qty. Avg. Inv." or
           "Plan Cost of Sales" or
           "Plan Cost Init. Inv." or
           "Plan Cost Closing Inv." or
           "Plan Cost Inv. Change" or
           "Plan Cost Am. Purchase" or
           "Plan Cost Avg. Inv." or
           "Plan S.Price Sales" or
           "Plan S.Price incl. Discount" or
           "Plan S.Price Purchase" or
           "Plan S.Price Init. Inv." or
           "Plan S.Price Closing Inv." or
           "Plan P.Price Sales" or
           "Plan P.Price Purchase" or
           "Plan P.Price Init. Inv." or
           "Plan P.Price Closing Inv." or
           "Plan Inv. Turnover" or
           "Plan Calc. Sales %" or
           "Plan Calc. Sales incl. Disc. %" or
           "Plan Calc. Purchase %" or
           "Plan Calc. Init. Inv. %" or
           "Plan Calc. Closing Inv. %" or
           // ### Vgl
           "Ref. Sales Amount" or
           "Ref. Sal. Am. incl. Discount" or
           "Ref. Sales Discount" or
           "Ref. Sales Discount %" or
           "Ref. Sales Init. Inv." or
           "Ref. Sales Closing Inv." or
           "Ref. Sales Inv. Change" or
           "Ref. Gross Sales Pr. Reduction" or
           "Ref. Sales Am. Purchase" or
           "Ref. Sales Avg. Inv." or
           "Ref. Qty. Sale" or
           "Ref. Qty. Init. Inv." or
           "Ref. Qty. Closing Inv." or
           "Ref. Qty. Inv. Change" or
           "Ref. Qty. Closing Inv. %" or
           "Ref. Qty. Purchase" or
           "Ref. Qty. Avg. Inv." or
           "Ref. Cost of Sales" or
           "Ref. Cost Init. Inv." or
           "Ref. Cost Closing Inv." or
           "Ref. Cost Inv. Change" or
           "Ref. Cost Val. Purchase" or
           "Ref. Cost Avg. Inv." or
           "Ref. S.Price Sales" or
           "Ref. S.Price incl. Discount" or
           "Ref. S.Price Purchase" or
           "Ref. S.Price Init. Inv." or
           "Ref. S.Price Closing Inv." or
           "Ref. P.Price Sales" or
           "Ref. P.Price Purchase" or
           "Ref. P.Price Init. Inv." or
           "Ref. P.Price Closing Inv." or
           "Ref. Inv. Turnover" or
           "Ref. Calc. Sales %" or
           "Ref. Calc. Sales incl. Disc. %" or
           "Ref. Calc. Purchase %" or
           "Ref. Calc. Init. Inv. %" or
           "Ref. Calc. Closing Inv. %"
           ) then
            exit(true)
        else
            exit(false);
    end;
}


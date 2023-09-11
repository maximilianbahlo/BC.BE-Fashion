/// <summary>
/// 
/// 
/// Modules: [planning]
/// </summary>
page 5138645 "BET FN Planning Doc Lvl Lyo"
{
    Caption = 'Planning Document Level Layout';
    DataCaptionFields = "Planning Document No.", "Planning Document Level Index";
    PageType = Card;
    SourceTable = "BET FN Planning Document Level";
    UsageCategory = None;

    ObsoleteState = Pending;
    ObsoleteTag = '22.5';
    ObsoleteReason = '#19247 Pending removal - Page will be removed in future updates';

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
                                Rec.SetLevelLayoutToGlobal(Rec."Planning Document No.");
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
                    field("Plan Sales Amount"; Rec."Plan Sales Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Amount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sal. Am. incl. Discount"; Rec."Plan Sal. Am. incl. Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sal. Am. incl. Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Percentage"; Rec."Plan Sales Percentage")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Percentage.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Discount"; Rec."Plan Sales Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Discount %"; Rec."Plan Sales Discount %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Discount %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sal. Am. Difference %"; Rec."Plan Sal. Am. Difference %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sal. Am. Difference %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Init. Inv."; Rec."Plan Sales Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Closing Inv."; Rec."Plan Sales Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Inv. Change"; Rec."Plan Sales Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Gross Sales Pr. Reduction"; Rec."Plan Gross Sales Pr. Reduction")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Gross Sales Pr. Reduction.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Am. Purchase"; Rec."Plan Sales Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Am. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Sales Avg. Inv."; Rec."Plan Sales Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Sales Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Plan Purchase Values")
                {
                    Caption = 'Plan Purchase Values';
                    field("Plan Cost of Sales"; Rec."Plan Cost of Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost of Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost of Sales %"; Rec."Plan Cost of Sales %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost of Sales %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Init. Inv."; Rec."Plan Cost Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Closing Inv."; Rec."Plan Cost Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Inv. Change"; Rec."Plan Cost Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Am. Purchase"; Rec."Plan Cost Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Am. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Avg. Inv."; Rec."Plan Cost Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Cost Am. Purch. 1-5"; Rec."Plan Cost Am. Purch. 1-5")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Cost Am. Purch. 1-5.';
                    }
                }
                group("Plan Quantities")
                {
                    Caption = 'Plan Quantities';
                    field("Plan Qty. Sale"; Rec."Plan Qty. Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Sale.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Sale Diff. %"; Rec."Plan Qty. Sale Diff. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Sale Diff. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Init. Inv."; Rec."Plan Qty. Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Closing Inv."; Rec."Plan Qty. Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Inv. Change"; Rec."Plan Qty. Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Closing Inv. %"; Rec."Plan Qty. Closing Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Closing Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Purchase"; Rec."Plan Qty. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Qty. Avg. Inv."; Rec."Plan Qty. Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Qty. Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Plan Avg. Prices")
                {
                    Caption = 'Plan Avg. Prices';
                    field("Plan S.Price Sales"; Rec."Plan S.Price Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan S.Price incl. Discount"; Rec."Plan S.Price incl. Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price incl. Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan S.Price Purchase"; Rec."Plan S.Price Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan S.Price Init. Inv."; Rec."Plan S.Price Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan S.Price Closing Inv."; Rec."Plan S.Price Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan S.Price Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan P.Price Sales"; Rec."Plan P.Price Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan P.Price Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan P.Price Purchase"; Rec."Plan P.Price Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan P.Price Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan P.Price Init. Inv."; Rec."Plan P.Price Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan P.Price Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan P.Price Closing Inv."; Rec."Plan P.Price Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan P.Price Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Plan Calculations")
                {
                    Caption = 'Plan Calculations';
                    field("Plan Inv. Turnover"; Rec."Plan Inv. Turnover")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Inv. Turnover.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Sales %"; Rec."Plan Calc. Sales %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Sales %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Sales incl. Disc. %"; Rec."Plan Calc. Sales incl. Disc. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Sales incl. Disc. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Purchase %"; Rec."Plan Calc. Purchase %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Purchase %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Init. Inv. %"; Rec."Plan Calc. Init. Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Calc. Init. Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Plan Calc. Closing Inv. %"; Rec."Plan Calc. Closing Inv. %")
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
                    field("Ref. Sales Amount"; Rec."Ref. Sales Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Amount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sal. Am. incl. Discount"; Rec."Ref. Sal. Am. incl. Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sal. Am. incl. Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Percentage"; Rec."Ref. Sales Percentage")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Percentage.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Discount"; Rec."Ref. Sales Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Discount %"; Rec."Ref. Sales Discount %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Discount %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Init. Inv."; Rec."Ref. Sales Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Closing Inv."; Rec."Ref. Sales Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Inv. Change"; Rec."Ref. Sales Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Gross Sales Pr. Reduction"; Rec."Ref. Gross Sales Pr. Reduction")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Gross Sales Pr. Reduction.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Am. Purchase"; Rec."Ref. Sales Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Am. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Sales Avg. Inv."; Rec."Ref. Sales Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Sales Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Reference Purchase Values")
                {
                    Caption = 'Reference Purchase Values';
                    field("Ref. Cost of Sales"; Rec."Ref. Cost of Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost of Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Init. Inv."; Rec."Ref. Cost Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Closing Inv."; Rec."Ref. Cost Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Inv. Change"; Rec."Ref. Cost Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Val. Purchase"; Rec."Ref. Cost Val. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Val. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Cost Avg. Inv."; Rec."Ref. Cost Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Cost Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Reference Quantities")
                {
                    Caption = 'Reference Quantities';
                    field("Ref. Qty. Sale"; Rec."Ref. Qty. Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Sale.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Init. Inv."; Rec."Ref. Qty. Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Closing Inv."; Rec."Ref. Qty. Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Inv. Change"; Rec."Ref. Qty. Inv. Change")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Inv. Change.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Closing Inv. %"; Rec."Ref. Qty. Closing Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Closing Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Purchase"; Rec."Ref. Qty. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Qty. Avg. Inv."; Rec."Ref. Qty. Avg. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Qty. Avg. Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Reference Avg. Prices")
                {
                    Caption = 'Reference Avg. Prices';
                    field("Ref. S.Price Sales"; Rec."Ref. S.Price Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. S.Price incl. Discount"; Rec."Ref. S.Price incl. Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price incl. Discount.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. S.Price Purchase"; Rec."Ref. S.Price Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. S.Price Init. Inv."; Rec."Ref. S.Price Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. S.Price Closing Inv."; Rec."Ref. S.Price Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. S.Price Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. P.Price Sales"; Rec."Ref. P.Price Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. P.Price Sales.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. P.Price Purchase"; Rec."Ref. P.Price Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. P.Price Purchase.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. P.Price Init. Inv."; Rec."Ref. P.Price Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. P.Price Init. Inv.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. P.Price Closing Inv."; Rec."Ref. P.Price Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. P.Price Closing Inv.';
                        Editable = FieldsEditable_G;
                    }
                }
                group("Reference Calculations")
                {
                    Caption = 'Reference Calculations';
                    field("Ref. Inv. Turnover"; Rec."Ref. Inv. Turnover")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Inv. Turnover.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Sales %"; Rec."Ref. Calc. Sales %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Sales %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Sales incl. Disc. %"; Rec."Ref. Calc. Sales incl. Disc. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Sales incl. Disc. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Purchase %"; Rec."Ref. Calc. Purchase %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Purchase %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Init. Inv. %"; Rec."Ref. Calc. Init. Inv. %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ref. Calc. Init. Inv. %.';
                        Editable = FieldsEditable_G;
                    }
                    field("Ref. Calc. Closing Inv. %"; Rec."Ref. Calc. Closing Inv. %")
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
                    field("Plan Target Sales Amount"; Rec."Plan Target Sales Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sales Amount.';
                    }
                    field("Plan Target Sales Discount"; Rec."Plan Target Sales Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sales Discount.';
                    }
                    field("Plan Target G.S.P. Reduction"; Rec."Plan Target G.S.P. Reduction")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target G.S.P. Reduction.';
                    }
                    field("Plan Target Sal. Am. Purch."; Rec."Plan Target Sal. Am. Purch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sal. Am. Purch.';
                    }
                    field("Plan Target Sales Init. Inv."; Rec."Plan Target Sales Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sales Init. Inv.';
                    }
                    field("Plan Target Sales Closing Inv."; Rec."Plan Target Sales Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Sales Closing Inv.';
                    }
                }
                group("Target Purchase Values")
                {
                    Caption = 'Target Purchase Values';
                    field("Plan Target Cost of Sales"; Rec."Plan Target Cost of Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Cost of Sales.';
                    }
                    field("Plan Target Cost Am. Purch."; Rec."Plan Target Cost Am. Purch.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Cost Am. Purch.';
                    }
                    field("Plan Target Cost Init. Inv."; Rec."Plan Target Cost Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Cost Init. Inv.';
                    }
                    field("Plan Target Cost Closing Inv."; Rec."Plan Target Cost Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Cost Closing Inv.';
                    }
                }
                group("Target Quantity")
                {
                    Caption = 'Target Quantity';
                    field("Plan Target Qty. Sale"; Rec."Plan Target Qty. Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Qty. Sale.';
                    }
                    field("Plan Target Qty. Purchase"; Rec."Plan Target Qty. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Qty. Purchase.';
                    }
                    field("Plan Target Qty. Init. Inv."; Rec."Plan Target Qty. Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Plan Target Qty. Init. Inv.';
                    }
                    field("Plan Target Qty. Closing Inv."; Rec."Plan Target Qty. Closing Inv.")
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
                    field("Actual Sales Amount"; Rec."Actual Sales Amount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Amount.';
                    }
                    field("Actual Sales Discount"; Rec."Actual Sales Discount")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Discount.';
                    }
                    field("Actual Gross Sales Pr. Red."; Rec."Actual Gross Sales Pr. Red.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Gross Sales Pr. Red.';
                    }
                    field("Actual Sales Am. Purchase"; Rec."Actual Sales Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Am. Purchase.';
                    }
                    field("Actual Sales Init. Inv."; Rec."Actual Sales Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Init. Inv.';
                    }
                    field("Actual Sales Closing Inv."; Rec."Actual Sales Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Sales Closing Inv.';
                    }
                }
                group("Actual Purchase Values")
                {
                    Caption = 'Actual Purchase Values';
                    field("Actual Cost of Sales"; Rec."Actual Cost of Sales")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Cost of Sales.';
                    }
                    field("Actual Cost Am. Purchase"; Rec."Actual Cost Am. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Cost Am. Purchase.';
                    }
                    field("Actual Cost Init. Inv."; Rec."Actual Cost Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Cost Init. Inv.';
                    }
                    field("Actual Cost Closing Inv."; Rec."Actual Cost Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Cost Closing Inv.';
                    }
                }
                group("Actual Quantity")
                {
                    Caption = 'Actual Quantity';
                    field("Actual Qty. Sale"; Rec."Actual Qty. Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Qty. Sale.';
                    }
                    field("Actual Qty. Purchase"; Rec."Actual Qty. Purchase")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Qty. Purchase.';
                    }
                    field("Actual Qty. Init. Inv."; Rec."Actual Qty. Init. Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Qty. Init. Inv.';
                    }
                    field("Actual Qty. Closing Inv."; Rec."Actual Qty. Closing Inv.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Actual Qty. Closing Inv.';
                    }
                }
                group("offene Bestellungen")
                {
                    Caption = 'offene Bestellungen';
                    field("Purch. Order Outst. Amt."; Rec."Purch. Order Outst. Amt.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch. Order Outst. Amt.';
                    }
                    field("Purch. Order Outst. Amt. Net."; Rec."Purch. Order Outst. Amt. Net.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch. Order Outst. Amt. Net.';
                    }
                    field("Purch. Order Outst. Qty."; Rec."Purch. Order Outst. Qty.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purch. Order Outst. Qty.';
                    }
                }
                field("Free Purchase Limit"; Rec."Free Purchase Limit")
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
                Image = Approval;

                trigger OnAction()
                var
                    PlanDoc_LT: Record "BET FN Planning Document";
                begin
                    if PlanDoc_LT.Get(Rec."Planning Document No.") then begin
                        PlanDoc_LT."Use Global Layout" := GlobalLayout_G;
                        PlanDoc_LT.Modify();
                    end;
                    CurrPage.Close();
                end;
            }
            group("F&unctions")
            {
                Caption = 'Functions';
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(OK_Promoted; OK)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
    begin
        if PlanDoc_LT.Get(Rec."Planning Document No.") then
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
        if PlanDoc_LT.Get(Rec."Planning Document No.") then begin
            PlanDoc_LT."Use Global Layout" := GlobalLayout_G;
            PlanDoc_LT.Modify();
        end;
    end;

    var
        GlobalLayout_G: Boolean;
        [InDataSet]
        FieldsEditable_G: Boolean;
        DocIsControlDoc_G: Boolean;

    procedure SetControlsEditable()
    begin
        FieldsEditable_G := not GlobalLayout_G;
    end;

    procedure SetGlobalLayout()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        RR_Level: RecordRef;
        RR_Doc: RecordRef;
        FR_Level: FieldRef;
        FR_Doc: FieldRef;
        i: Integer;
    begin
        PlanDoc_LT.Get(Rec."Planning Document No.");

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

    procedure GetGlobalLayout()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        RR_Level: RecordRef;
        RR_Doc: RecordRef;
        FR_Level: FieldRef;
        FR_Doc: FieldRef;
        i: Integer;
    begin
        PlanDoc_LT.Get(Rec."Planning Document No.");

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

    procedure AllControlsEmpty(): Boolean
    begin
        if not
          (Rec."Plan Sales Amount" or
           Rec."Plan Sal. Am. incl. Discount" or
           Rec."Plan Sales Discount" or
           Rec."Plan Sales Discount %" or
           Rec."Plan Sales Init. Inv." or
           Rec."Plan Sales Closing Inv." or
           Rec."Plan Sales Inv. Change" or
           Rec."Plan Gross Sales Pr. Reduction" or
           Rec."Plan Sales Am. Purchase" or
           Rec."Plan Sales Avg. Inv." or
           Rec."Plan Qty. Sale" or
           Rec."Plan Qty. Sale Diff. %" or
           Rec."Plan Qty. Init. Inv." or
           Rec."Plan Qty. Closing Inv." or
           Rec."Plan Qty. Inv. Change" or
           Rec."Plan Qty. Closing Inv. %" or
           Rec."Plan Qty. Purchase" or
           Rec."Plan Qty. Avg. Inv." or
           Rec."Plan Cost of Sales" or
           Rec."Plan Cost Init. Inv." or
           Rec."Plan Cost Closing Inv." or
           Rec."Plan Cost Inv. Change" or
           Rec."Plan Cost Am. Purchase" or
           Rec."Plan Cost Avg. Inv." or
           Rec."Plan S.Price Sales" or
           Rec."Plan S.Price incl. Discount" or
           Rec."Plan S.Price Purchase" or
           Rec."Plan S.Price Init. Inv." or
           Rec."Plan S.Price Closing Inv." or
           Rec."Plan P.Price Sales" or
           Rec."Plan P.Price Purchase" or
           Rec."Plan P.Price Init. Inv." or
           Rec."Plan P.Price Closing Inv." or
           Rec."Plan Inv. Turnover" or
           Rec."Plan Calc. Sales %" or
           Rec."Plan Calc. Sales incl. Disc. %" or
           Rec."Plan Calc. Purchase %" or
           Rec."Plan Calc. Init. Inv. %" or
           Rec."Plan Calc. Closing Inv. %" or
           // ### Vgl
           Rec."Ref. Sales Amount" or
           Rec."Ref. Sal. Am. incl. Discount" or
           Rec."Ref. Sales Discount" or
           Rec."Ref. Sales Discount %" or
           Rec."Ref. Sales Init. Inv." or
           Rec."Ref. Sales Closing Inv." or
           Rec."Ref. Sales Inv. Change" or
           Rec."Ref. Gross Sales Pr. Reduction" or
           Rec."Ref. Sales Am. Purchase" or
           Rec."Ref. Sales Avg. Inv." or
           Rec."Ref. Qty. Sale" or
           Rec."Ref. Qty. Init. Inv." or
           Rec."Ref. Qty. Closing Inv." or
           Rec."Ref. Qty. Inv. Change" or
           Rec."Ref. Qty. Closing Inv. %" or
           Rec."Ref. Qty. Purchase" or
           Rec."Ref. Qty. Avg. Inv." or
           Rec."Ref. Cost of Sales" or
           Rec."Ref. Cost Init. Inv." or
           Rec."Ref. Cost Closing Inv." or
           Rec."Ref. Cost Inv. Change" or
           Rec."Ref. Cost Val. Purchase" or
           Rec."Ref. Cost Avg. Inv." or
           Rec."Ref. S.Price Sales" or
           Rec."Ref. S.Price incl. Discount" or
           Rec."Ref. S.Price Purchase" or
           Rec."Ref. S.Price Init. Inv." or
           Rec."Ref. S.Price Closing Inv." or
           Rec."Ref. P.Price Sales" or
           Rec."Ref. P.Price Purchase" or
           Rec."Ref. P.Price Init. Inv." or
           Rec."Ref. P.Price Closing Inv." or
           Rec."Ref. Inv. Turnover" or
           Rec."Ref. Calc. Sales %" or
           Rec."Ref. Calc. Sales incl. Disc. %" or
           Rec."Ref. Calc. Purchase %" or
           Rec."Ref. Calc. Init. Inv. %" or
           Rec."Ref. Calc. Closing Inv. %"
           ) then
            exit(true)
        else
            exit(false);
    end;
}


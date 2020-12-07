/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138637 "BET FN Planning Layout Tmplts"
{
    ApplicationArea = All;
    Caption = 'Planning Layout Templates';
    CardPageID = "BET FN Planning Layout Tmplt";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Planning Layout Tmplt";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Plan Sales Amount"; "Plan Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Amount.';
                }
                field("Plan Sal. Am. Difference %"; "Plan Sal. Am. Difference %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. Difference %.';
                }
                field("Plan Sal. Am. incl. Discount"; "Plan Sal. Am. incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. incl. Discount.';
                }
                field("Plan Sales Percentage"; "Plan Sales Percentage")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Percentage.';
                }
                field("Plan Sales Discount"; "Plan Sales Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Discount.';
                }
                field("Plan Sales Discount %"; "Plan Sales Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Discount %.';
                }
                field("Plan Sales Init. Inv."; "Plan Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Init. Inv.';
                }
                field("Plan Sales Closing Inv."; "Plan Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Closing Inv.';
                }
                field("Plan Sales Inv. Change"; "Plan Sales Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Inv. Change.';
                }
                field("Plan Gross Sales Pr. Reduction"; "Plan Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Gross Sales Pr. Reduction.';
                }
                field("Plan Sales Am. Purchase"; "Plan Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Am. Purchase.';
                }
                field("Plan Sales Avg. Inv."; "Plan Sales Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Avg. Inv.';
                }
                field("Plan Qty. Sale"; "Plan Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale.';
                }
                field("Plan Qty. Sale Diff. %"; "Plan Qty. Sale Diff. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale Diff. %.';
                }
                field("Plan Qty. Init. Inv."; "Plan Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Init. Inv.';
                }
                field("Plan Qty. Closing Inv."; "Plan Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv.';
                }
                field("Plan Qty. Inv. Change"; "Plan Qty. Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Inv. Change.';
                }
                field("Plan Qty. Closing Inv. %"; "Plan Qty. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv. %.';
                }
                field("Plan Qty. Purchase"; "Plan Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Purchase.';
                }
                field("Plan Qty. Avg. Inv."; "Plan Qty. Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Avg. Inv.';
                }
                field("Plan Cost of Sales"; "Plan Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales.';
                }
                field("Plan Cost of Sales %"; "Plan Cost of Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales %.';
                }
                field("Plan Cost Init. Inv."; "Plan Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Init. Inv.';
                }
                field("Plan Cost Closing Inv."; "Plan Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Closing Inv.';
                }
                field("Plan Cost Inv. Change"; "Plan Cost Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Inv. Change.';
                }
                field("Plan Cost Am. Purchase"; "Plan Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Am. Purchase.';
                }
                field("Plan Cost Avg. Inv."; "Plan Cost Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Avg. Inv.';
                }
                field("Plan S.Price Sales"; "Plan S.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Sales.';
                }
                field("Plan S.Price incl. Discount"; "Plan S.Price incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price incl. Discount.';
                }
                field("Plan S.Price Purchase"; "Plan S.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Purchase.';
                }
                field("Plan S.Price Init. Inv."; "Plan S.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Init. Inv.';
                }
                field("Plan S.Price Closing Inv."; "Plan S.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan S.Price Closing Inv.';
                }
                field("Plan P.Price Sales"; "Plan P.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Sales.';
                }
                field("Plan P.Price Purchase"; "Plan P.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Purchase.';
                }
                field("Plan P.Price Init. Inv."; "Plan P.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Init. Inv.';
                }
                field("Plan P.Price Closing Inv."; "Plan P.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan P.Price Closing Inv.';
                }
                field("Plan Inv. Turnover"; "Plan Inv. Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Inv. Turnover.';
                }
                field("Plan Calc. Sales %"; "Plan Calc. Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Sales %.';
                }
                field("Plan Calc. Sales incl. Disc. %"; "Plan Calc. Sales incl. Disc. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Sales incl. Disc. %.';
                }
                field("Plan Calc. Purchase %"; "Plan Calc. Purchase %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Purchase %.';
                }
                field("Plan Calc. Init. Inv. %"; "Plan Calc. Init. Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Init. Inv. %.';
                }
                field("Plan Calc. Closing Inv. %"; "Plan Calc. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Calc. Closing Inv. %.';
                }
                field("Ref. Sales Amount"; "Ref. Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Amount.';
                }
                field("Ref. Sal. Am. incl. Discount"; "Ref. Sal. Am. incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sal. Am. incl. Discount.';
                }
                field("Ref. Sales Percentage"; "Ref. Sales Percentage")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Percentage.';
                }
                field("Ref. Sales Discount"; "Ref. Sales Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Discount.';
                }
                field("Ref. Sales Discount %"; "Ref. Sales Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Discount %.';
                }
                field("Ref. Sales Init. Inv."; "Ref. Sales Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Init. Inv.';
                }
                field("Ref. Sales Closing Inv."; "Ref. Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Closing Inv.';
                }
                field("Ref. Sales Inv. Change"; "Ref. Sales Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Inv. Change.';
                }
                field("Ref. Gross Sales Pr. Reduction"; "Ref. Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Gross Sales Pr. Reduction.';
                }
                field("Ref. Sales Am. Purchase"; "Ref. Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Am. Purchase.';
                }
                field("Ref. Sales Avg. Inv."; "Ref. Sales Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Sales Avg. Inv.';
                }
                field("Ref. Qty. Sale"; "Ref. Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Sale.';
                }
                field("Ref. Qty. Init. Inv."; "Ref. Qty. Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Init. Inv.';
                }
                field("Ref. Qty. Closing Inv."; "Ref. Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Closing Inv.';
                }
                field("Ref. Qty. Inv. Change"; "Ref. Qty. Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Inv. Change.';
                }
                field("Ref. Qty. Closing Inv. %"; "Ref. Qty. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Closing Inv. %.';
                }
                field("Ref. Qty. Purchase"; "Ref. Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Purchase.';
                }
                field("Ref. Qty. Avg. Inv."; "Ref. Qty. Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Qty. Avg. Inv.';
                }
                field("Ref. Cost of Sales"; "Ref. Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost of Sales.';
                }
                field("Ref. Cost Init. Inv."; "Ref. Cost Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Init. Inv.';
                }
                field("Ref. Cost Closing Inv."; "Ref. Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Closing Inv.';
                }
                field("Ref. Cost Inv. Change"; "Ref. Cost Inv. Change")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Inv. Change.';
                }
                field("Ref. Cost Val. Purchase"; "Ref. Cost Val. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Val. Purchase.';
                }
                field("Ref. Cost Avg. Inv."; "Ref. Cost Avg. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Cost Avg. Inv.';
                }
                field("Ref. S.Price Sales"; "Ref. S.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Sales.';
                }
                field("Ref. S.Price incl. Discount"; "Ref. S.Price incl. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price incl. Discount.';
                }
                field("Ref. S.Price Purchase"; "Ref. S.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Purchase.';
                }
                field("Ref. S.Price Init. Inv."; "Ref. S.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Init. Inv.';
                }
                field("Ref. S.Price Closing Inv."; "Ref. S.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. S.Price Closing Inv.';
                }
                field("Ref. P.Price Sales"; "Ref. P.Price Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Sales.';
                }
                field("Ref. P.Price Purchase"; "Ref. P.Price Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Purchase.';
                }
                field("Ref. P.Price Init. Inv."; "Ref. P.Price Init. Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Init. Inv.';
                }
                field("Ref. P.Price Closing Inv."; "Ref. P.Price Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. P.Price Closing Inv.';
                }
                field("Ref. Inv. Turnover"; "Ref. Inv. Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Inv. Turnover.';
                }
                field("Ref. Calc. Sales %"; "Ref. Calc. Sales %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Sales %.';
                }
                field("Ref. Calc. Sales incl. Disc. %"; "Ref. Calc. Sales incl. Disc. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Sales incl. Disc. %.';
                }
                field("Ref. Calc. Purchase %"; "Ref. Calc. Purchase %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Purchase %.';
                }
                field("Ref. Calc. Init. Inv. %"; "Ref. Calc. Init. Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Init. Inv. %.';
                }
                field("Ref. Calc. Closing Inv. %"; "Ref. Calc. Closing Inv. %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ref. Calc. Closing Inv. %.';
                }
            }
        }
    }

    actions
    {
    }
}


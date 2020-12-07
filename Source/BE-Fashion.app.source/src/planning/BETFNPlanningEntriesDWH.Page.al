/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138633 "BET FN Planning Entries DWH"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Planning Entries (DWH)';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Planning Entry (DWH)";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field(Division; Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                }
                field("Item Category"; "Item Category")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Planning Document No."; "Planning Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Document No.';
                }
                field("Plan Qty. Closing Inv."; "Plan Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv.';
                }
                field("Plan Qty. Purchase"; "Plan Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Purchase.';
                }
                field("Plan Qty. Sale"; "Plan Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale.';
                }
                field("Plan Cost Closing Inv."; "Plan Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Cost Am. Purchase"; "Plan Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Cost of Sales"; "Plan Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Closing Inv."; "Plan Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Closing Inv.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Am. Purchase"; "Plan Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Amount"; "Plan Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Amount.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Amount Net"; "Plan Sales Amount Net")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Amount Net.';
                }
                field("Plan Sal. Am. Discount"; "Plan Sal. Am. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. Discount.';
                }
                field("Plan Gross Sales Pr. Reduction"; "Plan Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Gross Sales Pr. Reduction.';
                }
                field("Customer No."; "Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                    Visible = false;
                }
                field(Agent; Agent)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent.';
                    Visible = false;
                }
                field("Location Group"; "Location Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group.';
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Price Class"; "Price Class")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Class.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(PlanningStatistic)
            {
                ApplicationArea = All;
                Caption = 'Planning Statistic';
                Tooltip = 'Planning Statistic';
                Image = Statistics;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = "Report";
                RunObject = Page "BET FN Planning Statistic Card";
            }
            action(PlanningAnalysis)
            {
                ApplicationArea = All;
                Caption = 'Planning Results';
                Tooltip = 'Planning Results';
                Image = AnalysisView;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Page "BET FN Planning Entry Analysis";
            }
        }
    }
}


/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138633 "BET FN Planning Entries DWH"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Planning Document No."; Rec."Planning Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Document No.';
                }
                field("Planning Type"; Rec."Planning Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Type';
                }
                field("Planning Version"; Rec."Planning Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Version';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                }
                field("Item Category"; Rec."Item Category")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Plan Qty. Closing Inv."; Rec."Plan Qty. Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Closing Inv.';
                }
                field("Plan Qty. Purchase"; Rec."Plan Qty. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Purchase.';
                }
                field("Plan Qty. Sale"; Rec."Plan Qty. Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Qty. Sale.';
                }
                field("Plan Cost Closing Inv."; Rec."Plan Cost Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Closing Inv.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Cost Am. Purchase"; Rec."Plan Cost Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Cost of Sales"; Rec."Plan Cost of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Cost of Sales.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Closing Inv."; Rec."Plan Sales Closing Inv.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Closing Inv.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Am. Purchase"; Rec."Plan Sales Am. Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Am. Purchase.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Amount"; Rec."Plan Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Amount.';
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Amount Net"; Rec."Plan Sales Amount Net")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sales Amount Net.';
                }
                field("Plan Sal. Am. Discount"; Rec."Plan Sal. Am. Discount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Sal. Am. Discount.';
                }
                field("Plan Gross Sales Pr. Reduction"; Rec."Plan Gross Sales Pr. Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Gross Sales Pr. Reduction.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                    Visible = false;
                }
                field(Agent; Rec.Agent)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent.';
                    Visible = false;
                }
                field("Location Group"; Rec."Location Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Price Class"; Rec."Price Class")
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
                RunObject = Page "BET FN Planning Statistic Card";
            }
            action(PlanningAnalysis)
            {
                ApplicationArea = All;
                Caption = 'Planning Results';
                Tooltip = 'Planning Results';
                Image = AnalysisView;
                RunObject = Page "BET FN Planning Entry Analysis";
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(PlanningStatistic_Promoted; PlanningStatistic)
                {
                }
                actionref(PlanningAnalysis_Promoted; PlanningAnalysis)
                {
                }
            }
        }
    }
}


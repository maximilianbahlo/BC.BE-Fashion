page 5138633 "Planning Entries (DWH)"
{
    Caption = 'Planning Entries (DWH)';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Planning Entry (DWH)";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field(Division; Division)
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field("Item Category"; "Item Category")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Brand; Brand)
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field(Season; Season)
                {
                }
                field("Planning Document No."; "Planning Document No.")
                {
                }
                field("Plan Qty. Closing Inv."; "Plan Qty. Closing Inv.")
                {
                }
                field("Plan Qty. Purchase"; "Plan Qty. Purchase")
                {
                }
                field("Plan Qty. Sale"; "Plan Qty. Sale")
                {
                }
                field("Plan Cost Closing Inv."; "Plan Cost Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Cost Am. Purchase"; "Plan Cost Am. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Cost of Sales"; "Plan Cost of Sales")
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Closing Inv."; "Plan Sales Closing Inv.")
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Am. Purchase"; "Plan Sales Am. Purchase")
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Amount"; "Plan Sales Amount")
                {
                    DecimalPlaces = 0 : 0;
                }
                field("Plan Sales Amount Net"; "Plan Sales Amount Net")
                {
                }
                field("Plan Sal. Am. Discount"; "Plan Sal. Am. Discount")
                {
                }
                field("Plan Gross Sales Pr. Reduction"; "Plan Gross Sales Pr. Reduction")
                {
                }
                field("Customer No."; "Customer No.")
                {
                    Visible = false;
                }
                field(Agent; Agent)
                {
                    Visible = false;
                }
                field("Location Group"; "Location Group")
                {
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    Visible = false;
                }
                field("Price Class"; "Price Class")
                {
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
                Caption = 'Planning Statistic';
                Image = Statistics;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Page "Planning Statistic Card";
            }
            action(PlanningAnalysis)
            {
                Caption = 'Planning Results';
                Image = AnalysisView;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Page "Planning Entry Analysis";
            }
        }
    }
}


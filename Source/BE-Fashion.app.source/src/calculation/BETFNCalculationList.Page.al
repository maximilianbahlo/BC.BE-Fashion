/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138675 "BET FN Calculation List"
{
    ApplicationArea = All;
    Caption = 'Calculations';
    CardPageID = "BET FN Calculation";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Calculation from Template"; Rec."Calculation from Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the calculation template.';
                }
                field("Calculation Templ. Descr."; Rec."Calculation Templ. Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the description of the calculation template.';
                }
                field("Purchase Price"; Rec."Purchase Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Price.';
                }
                field("Sales Price"; Rec."Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Price.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price.';
                }
                field(Margin; Rec.Margin)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Margin.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138675 "BET FN Calculation List"
{
    ApplicationArea = All;
    Caption = 'Calculation List';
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
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = false;
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Calculation from Template"; "Calculation from Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation from Template.';
                }
                field("Calculation Templ. Descr."; "Calculation Templ. Descr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Templ. Descr.';
                }
                field("Purchase Price"; "Purchase Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Price.';
                }
                field("Sales Price"; "Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Price.';
                }
                field("Gross Sales Price"; "Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price.';
                }
                field(Margin; Margin)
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


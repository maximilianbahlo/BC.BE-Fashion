/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138725 "BET FN Collection Line"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Collection Line';
    PageType = List;
    SourceTable = "BET FN Collection Line";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Collection No."; "Collection No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection No.';
                }
                field("Source Typ"; "Source Typ")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Typ.';
                }
                field("Source Code"; "Source Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Code.';
                }
                field("Source Description"; "Source Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Description.';
                }
                field("Unit Cost"; "Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Gross Sales Price"; "Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price.';
                }
                field("Profit %"; "Profit %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Profit %.';
                }
                field("Planed Quantity of Sales"; "Planed Quantity of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planed Quantity of Sales.';
                }
                field("Planed Turnover"; "Planed Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planed Turnover.';
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor Name.';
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

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}


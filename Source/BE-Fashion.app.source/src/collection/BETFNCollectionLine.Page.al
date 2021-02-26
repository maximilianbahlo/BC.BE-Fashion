/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138725 "BET FN Collection Line"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Collection No."; Rec."Collection No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection No.';
                }
                field("Source Typ"; Rec."Source Typ")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Typ.';
                }
                field("Source Code"; Rec."Source Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Code.';
                }
                field("Source Description"; Rec."Source Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Description.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price.';
                }
                field("Profit %"; Rec."Profit %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Profit %.';
                }
                field("Planed Quantity of Sales"; Rec."Planed Quantity of Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planed Quantity of Sales.';
                }
                field("Planed Turnover"; Rec."Planed Turnover")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planed Turnover.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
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


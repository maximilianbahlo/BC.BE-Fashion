/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5138725 "BET FN Collection Line"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Collection Lines';
    PageType = List;
    SourceTable = "BET FN Collection Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Collection No."; Rec."Collection No.")
                {
                }
                field("Source Typ"; Rec."Source Typ")
                {
                }
                field("Source Code"; Rec."Source Code")
                {
                }
                field("Source Description"; Rec."Source Description")
                {
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                }
                field("Profit %"; Rec."Profit %")
                {
                }
                field("Planed Quantity of Sales"; Rec."Planed Quantity of Sales")
                {
                }
                field("Planed Turnover"; Rec."Planed Turnover")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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


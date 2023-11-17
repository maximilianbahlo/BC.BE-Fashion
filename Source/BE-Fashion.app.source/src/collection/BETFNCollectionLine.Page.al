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
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Collection No."; Rec."Collection No.")
                {
                    ToolTip = 'Specifies the Collection No.';
                }
                field("Source Typ"; Rec."Source Typ")
                {
                    ToolTip = 'Specifies the Source Typ.';
                }
                field("Source Code"; Rec."Source Code")
                {
                    ToolTip = 'Specifies the Source Code.';
                }
                field("Source Description"; Rec."Source Description")
                {
                    ToolTip = 'Specifies the Source Description.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ToolTip = 'Specifies the Unit Cost.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Gross Sales Price"; Rec."Gross Sales Price")
                {
                    ToolTip = 'Specifies the Gross Sales Price.';
                }
                field("Profit %"; Rec."Profit %")
                {
                    ToolTip = 'Specifies the Profit %.';
                }
                field("Planed Quantity of Sales"; Rec."Planed Quantity of Sales")
                {
                    ToolTip = 'Specifies the Planed Quantity of Sales.';
                }
                field("Planed Turnover"; Rec."Planed Turnover")
                {
                    ToolTip = 'Specifies the Planed Turnover.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ToolTip = 'Specifies the Buy-from Vendor Name.';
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


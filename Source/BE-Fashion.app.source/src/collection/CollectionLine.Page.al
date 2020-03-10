page 5138725 "Collection Line"
{
    Caption = 'Collection Line';
    PageType = List;
    SourceTable = "Collection Line";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Collection No."; "Collection No.")
                {
                }
                field("Source Typ"; "Source Typ")
                {
                }
                field("Source Code"; "Source Code")
                {
                }
                field("Source Description"; "Source Description")
                {
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Gross Sales Price"; "Gross Sales Price")
                {
                }
                field("Profit %"; "Profit %")
                {
                }
                field("Planed Quantity of Sales"; "Planed Quantity of Sales")
                {
                }
                field("Planed Turnover"; "Planed Turnover")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                }
            }
        }
        area(factboxes)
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


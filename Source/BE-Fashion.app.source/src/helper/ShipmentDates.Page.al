page 5232536 "Shipment Dates"
{
    Caption = 'Shipment Dates';
    PageType = List;
    SourceTable = "Shipment Date";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Latest Shipment Date"; "Latest Shipment Date")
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
                Visible = false;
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


/// <summary>
/// [helper]
/// Modules: 
/// </summary>
page 5232536 "BET FN Shipment Dates"
{
    AccessByPermission = tabledata "BET FN Shipment Date" = r;
    ApplicationArea = All;
    Caption = 'Shipment Dates';
    PageType = List;
    SourceTable = "BET FN Shipment Date";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
                field("Latest Shipment Date"; Rec."Latest Shipment Date")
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


/// <summary>
/// [helper]
/// Modules: 
/// </summary>
page 5232536 "BET FN Shipment Dates"
{
    ApplicationArea = All;
    Caption = 'Shipment Dates';
    PageType = List;
    SourceTable = "BET FN Shipment Date";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("Latest Shipment Date"; Rec."Latest Shipment Date")
                {
                    ToolTip = 'Specifies the Latest Shipment Date.';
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


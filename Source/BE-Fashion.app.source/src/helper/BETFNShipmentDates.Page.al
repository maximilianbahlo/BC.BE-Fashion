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
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Latest Shipment Date"; Rec."Latest Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Latest Shipment Date.';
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


/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232628 "BET FN Price Mgt Locs"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Price Management Locations';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Location";
    ObsoleteState = Pending;
    ObsoleteReason = '#23321 Pending removal. Table will be replaced with BET FN Price Notif. Entry';
    ObsoleteTag = '21.4';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Transfer Inventory"; Rec."Transfer Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Inventory.';
                }
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Gross Sales Price.';
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}


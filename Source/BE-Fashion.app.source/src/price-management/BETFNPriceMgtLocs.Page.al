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
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ToolTip = 'Specifies the Location Name.';
                }
                field(Inventory; Rec.Inventory)
                {
                    ToolTip = 'Specifies the Inventory.';
                }
                field("Transfer Inventory"; Rec."Transfer Inventory")
                {
                    ToolTip = 'Specifies the Transfer Inventory.';
                }
                field("Current Gross Sales Price"; Rec."Current Gross Sales Price")
                {
                    ToolTip = 'Specifies the Current Gross Sales Price.';
                }
                field("New Gross Sales Price"; Rec."New Gross Sales Price")
                {
                    ToolTip = 'Specifies the New Gross Sales Price.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
    }
}


/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232721 "BET FN Picking Proposal Dtls"
{
    Caption = 'Details - Picking Proposal';
    PageType = CardPart;
    SourceTable = "BET FN Picking Proposal Header";

    layout
    {
        area(content)
        {
            field("Allocable Amount (LCY)"; Rec."Allocable Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Allocable Amount (LCY).';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Allocable Quantity"; Rec."Allocable Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Allocable Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Not Allocable Amount (LCY)"; Rec."Not Allocable Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Not Allocable Amount (LCY).';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Not Allocable Quantity"; Rec."Not Allocable Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Not Allocable Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Whs.Ship.Created Amount (LCY)"; Rec."Whs.Ship.Created Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whs.Ship.Created Amount (LCY).';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Whs.Ship.Created Quantity"; Rec."Whs.Ship.Created Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whs.Ship.Created Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
        }
    }

    actions
    {
    }
}


/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232721 "BET FN Picking Proposal Dtls"
{
    Caption = 'Details - Picking Proposal';
    PageType = CardPart;
    SourceTable = "BET FN Picking Proposal Header";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field("Allocable Amount (LCY)"; Rec."Allocable Amount (LCY)")
            {
                ToolTip = 'Specifies the Allocable Amount (LCY).';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Allocable Quantity"; Rec."Allocable Quantity")
            {
                ToolTip = 'Specifies the Allocable Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Not Allocable Amount (LCY)"; Rec."Not Allocable Amount (LCY)")
            {
                ToolTip = 'Specifies the Not Allocable Amount (LCY).';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Not Allocable Quantity"; Rec."Not Allocable Quantity")
            {
                ToolTip = 'Specifies the Not Allocable Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Whs.Ship.Created Amount (LCY)"; Rec."Whs.Ship.Created Amount (LCY)")
            {
                ToolTip = 'Specifies the Whs.Ship.Created Amount (LCY).';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Whs.Ship.Created Quantity"; Rec."Whs.Ship.Created Quantity")
            {
                ToolTip = 'Specifies the Whs.Ship.Created Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
        }
    }

    actions
    {
    }
}


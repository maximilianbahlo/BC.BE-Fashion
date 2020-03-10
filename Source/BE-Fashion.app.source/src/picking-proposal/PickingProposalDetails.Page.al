page 5232721 "Picking Proposal Details"
{
    Caption = 'Details - Picking Proposal';
    PageType = CardPart;
    SourceTable = "Picking Proposal Header";

    layout
    {
        area(content)
        {
            field("Allocable Amount (LCY)"; "Allocable Amount (LCY)")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Allocable Quantity"; "Allocable Quantity")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Not Allocable Amount (LCY)"; "Not Allocable Amount (LCY)")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Not Allocable Quantity"; "Not Allocable Quantity")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Whs.Ship.Created Amount (LCY)"; "Whs.Ship.Created Amount (LCY)")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Whs.Ship.Created Quantity"; "Whs.Ship.Created Quantity")
            {
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
        }
    }

    actions
    {
    }
}


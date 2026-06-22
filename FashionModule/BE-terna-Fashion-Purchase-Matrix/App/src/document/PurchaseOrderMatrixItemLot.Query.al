namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Inventory.Lot.Document;

query 5618862 "Purchase Order Matrix Item Lot"
{
    Caption = 'Purchase Order Matrix Item Lot';
    QueryType = Normal;
    Access = Internal;
    Permissions = tabledata "BET FN Lot Detail Line" = r;

    elements
    {
        dataitem(BETFNLotDetailLine; "BET FN Lot Detail Line")
        {
            filter(ItemNo; "Item No.")
            {
            }
            column(Colour; Colour)
            {
            }
            column(SizeRun; "Size Run")
            {
            }
            column(LotCode; "Lot Code")
            {
            }
            column(Count_LotLines)
            {
                Method = Count;
            }

        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}

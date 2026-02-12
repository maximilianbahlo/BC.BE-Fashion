namespace BeTerna.Fashion.Inventory.Lot.Document;

query 5079217 "Item Lot Header Info"
{
    Caption = 'Item Lot Header Info';
    QueryType = Normal;
    ReadState = ReadUncommitted;
    Access = Public;
    Permissions = tabledata "BET FN Lot Detail Line" = r,
                  tabledata "BET FN Colours Assigned" = r;

    elements
    {
        dataitem(BETFNLotDetailLine; "BET FN Lot Detail Line")
        {
            filter(ItemNo; "Item No.")
            {
            }
            filter(LotCode; "Lot Code")
            {
            }
            column(Colour; Colour)
            {
            }
            dataitem(BETFNColoursAssigned; "BET FN Colours Assigned")
            {
                DataItemLink = "Item No." = BETFNLotDetailLine."Item No.",
                               "Colour Code" = BETFNLotDetailLine.Colour;
                column(Colour_Description; "Colour Description")
                {
                }
                column(Count)
                {
                    Method = Count;
                }
            }
        }
    }

    trigger OnBeforeOpen()
    begin
    end;
}

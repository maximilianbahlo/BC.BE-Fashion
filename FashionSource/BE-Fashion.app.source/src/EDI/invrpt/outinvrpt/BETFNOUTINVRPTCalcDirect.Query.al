query 5079211 "BET FN OUT INVRPT Calc. Direct"
{
    QueryType = Normal;
    Caption = 'OUT INVRPT Calc. Direct';
    Access = Public;
    DataAccessIntent = ReadOnly;
    ReadState = ReadUncommitted;
    Permissions = tabledata Item = r,
                  tabledata "Item Ledger Entry" = r;

    elements
    {
        dataitem(Item; Item)
        {
            filter(VendorNo; "Vendor No.")
            {
            }

            column(Vendor_Item_No_; "Vendor Item No.")
            {
            }

            dataitem(ItemLedgerEntry; "Item Ledger Entry")
            {
                DataItemLink = "Item No." = Item."No.";
                SqlJoinType = InnerJoin;

                filter(PostingDate; "Posting Date")
                {
                }

                filter(LocationCode; "Location Code")
                {
                }

                column(ItemNo; "Item No.")
                {
                }

                column(VariantCode; "Variant Code")
                {
                }

                column(BETFNColour; "BET FN Colour")
                {
                }

                column(BET_FN_Size_Run; "BET FN Size Run")
                {
                }

                column(BETFNSize; "BET FN Size")
                {
                }

                column(Quantity; Quantity)
                {
                    Method = Sum;
                }
            }
        }
    }
}
query 5079203 "BET FN OUT INVRPT Calc. Inv."
{
    QueryType = Normal;
    Caption = 'OUT INVRPT Calc. Inv.';
    Access = Public;
    Permissions = tabledata Item = r,
                  tabledata "Value Entry" = r;

    elements
    {
        dataitem(Item; Item)
        {
            filter(VendorNo; "Vendor No.")
            {
            }

            column(ItemCategoryCode; "Item Category Code")
            {
            }

            column(MainWaregroupCode; "BET FN Main Waregroup")
            {
            }

            column(DivisionCode; "BET FN Division")
            {
            }

            column(BrandCode; "BET FN Brand")
            {
            }

            column(RetailConsignmentType; "BET FN Retail Consignment Type")
            {
            }

            column(VendorItemNo; "Vendor Item No.")
            {
            }

            dataitem(ValueEntry; "Value Entry")
            {
                DataItemLink = "Item No." = Item."No.";
                SqlJoinType = InnerJoin;

                filter(PostingDate; "Posting Date")
                {
                }

                column(LocationCode; "Location Code")
                {
                }

                column(ItemNo; "Item No.")
                {
                }

                column(VariantCode; "Variant Code")
                {
                }

                column(ItemLedgerEntryQuantity; "Item Ledger Entry Quantity")
                {
                    Method = Sum;
                }
            }
        }
    }
}
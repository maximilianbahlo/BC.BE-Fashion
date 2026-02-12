query 5079216 "BET FN Find C. Cleanup Entr."
{
    QueryType = Normal;
    Access = Public;
    Caption = 'Find Consignment Cleanup Entries';
    DataAccessIntent = ReadOnly;
    ReadState = ReadUncommitted;
    Permissions = tabledata Item = r,
                     tabledata "Item Ledger Entry" = r,
                     tabledata "BET FN Cons. Cleanup Entry" = r;

    elements
    {
        dataitem(Item; Item)
        {
            filter(Vendor_No_; "Vendor No.")
            {
            }

            dataitem(Item_Ledger_Entry; "Item Ledger Entry")
            {
                SqlJoinType = InnerJoin;
                DataItemLink = "Item No." = Item."No.";
                column(Entry_No_; "Entry No.")
                {
                }

                column(Quantity; Quantity)
                {
                }

                column(Invoiced_Quantity; "Invoiced Quantity")
                {
                }

                column(Entry_Type; "Entry Type")
                {
                }

                column(Document_Type; "Document Type")
                {
                }

                column(Document_No_; "Document No.")
                {
                }

                column(Document_Line_No_; "Document Line No.")
                {
                }

                filter(Posting_Date; "Posting Date")
                {
                }

                filter(Positive; Positive)
                {
                }

                filter(Open; Open)
                {
                }

                filter(BET_FN_Retail_Consignment_Type; "BET FN Retail Consignment Type")
                {
                }

                dataitem(BET_FN_Cons__Cleanup_Entry; "BET FN Cons. Cleanup Entry")
                {
                    SqlJoinType = LeftOuterJoin;
                    DataItemLink = "Item Ledger Entry No." = Item_Ledger_Entry."Entry No.";

                    column(Item_Ledger_Entry_No_; "Item Ledger Entry No.")
                    {
                    }
                }
            }
        }
    }
}
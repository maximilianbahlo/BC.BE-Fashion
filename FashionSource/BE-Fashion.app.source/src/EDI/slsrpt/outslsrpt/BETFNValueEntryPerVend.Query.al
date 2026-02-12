query 5079202 "BET FN ValueEntryPerVend"
{
    Caption = 'ValueEntryPerVend';
    QueryType = Normal;
    Access = Public;
    Permissions = tabledata "Value Entry" = r,
                  tabledata Item = r,
                  tabledata Vendor = r;

    elements
    {
        dataitem(ValueEntry; "Value Entry")
        {
            column(EntryNo; "Entry No.")
            {
            }
            column(ItemLedgerEntryType; "Item Ledger Entry Type")
            {
            }
            column(PostingDate; "Posting Date")
            {
            }
            dataitem(Item; Item)
            {
                DataItemLink = "No." = ValueEntry."Item No.";
                column(Vendor_No_; "Vendor No.")
                {

                }
            }
        }


    }
}
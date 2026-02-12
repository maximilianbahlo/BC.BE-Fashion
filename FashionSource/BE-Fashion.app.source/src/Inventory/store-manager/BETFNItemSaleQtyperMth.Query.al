/// <summary>
/// [store-manager]
/// </summary>
query 5079201 "BET FN Item Sale Qty. per Mth"
{
    Caption = 'Item Sales in Period';
    Access = Public;
    Permissions = tabledata "Value Entry" = r;

    elements
    {
        dataitem(Value_Entry; "Value Entry")
        {
            DataItemTableFilter = "Item Ledger Entry Type" = const(Sale);
            filter(Item_No; "Item No.")
            {
            }
            filter(Posting_Date; "Posting Date")
            {
            }
            filter(Location_Code; "Location Code")
            {
            }
            column(Sum_Item_Ledger_Entry_Quantity; "Item Ledger Entry Quantity")
            {
                Method = Sum;
            }
        }
    }
}


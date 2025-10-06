query 5594080 "BET FN Inventory Val."
{
    // version FN,LB
    Access = Public;
    OrderBy = ascending(ItemNo), ascending(VariantCode);
    Permissions = tabledata "Value Entry" = r;

    elements
    {
        dataitem(Value_Entry; "Value Entry")
        {
            column(ItemNo; "Item No.")
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(Sum_ItemLedgerEntryQuantity; "Item Ledger Entry Quantity")
            {
                Method = Sum;
            }
            column(Sum_CostAmountActual; "Cost Amount (Actual)")
            {
                Method = Sum;
            }
            column(Sum_CostAmountExpected; "Cost Amount (Expected)")
            {
                Method = Sum;
            }
            filter(LocationCode_Filter; "Location Code")
            {
            }
            filter(ItemNo_Filter; "Item No.")
            {
            }
            filter(VariantCode_Filter; "Variant Code")
            {
            }
            filter(PostingDate_Filter; "Posting Date")
            {
            }
            filter(InventoryPostingGroup_Filter; "Inventory Posting Group")
            {
            }
        }
    }
}


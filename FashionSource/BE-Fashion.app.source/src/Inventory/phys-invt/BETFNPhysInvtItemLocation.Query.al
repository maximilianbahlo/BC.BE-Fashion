/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
query 5407545 "BET FN Phys Invt Item Location"
{
    Access = Public;
    Permissions = tabledata "Value Entry" = r;

    elements
    {
        dataitem(Value_Entry; "Value Entry")
        {
            filter(LocationCode_Filter; "Location Code")
            {
            }
            filter(PostingDate_Filter; "Posting Date")
            {
            }
            filter(ItemNo_Filter; "Item No.")
            {
            }
            filter(VariantCode_Filter; "Variant Code")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(Colour; "BET FN Colour")
            {
            }
            column(Size; "BET FN Size")
            {
            }
            column(ItemLedgerEntryQuantity; "Item Ledger Entry Quantity")
            {
                Method = Sum;
            }
            dataitem(Item; Item)
            {
                DataItemLink = "No." = Value_Entry."Item No.";
                SqlJoinType = InnerJoin;
                filter(ItemNo2_Filter; "No. 2")
                {
                }
                filter(ItemCategoryCode_Filter; "Item Category Code")
                {
                }
                filter(Blocked_Filter; Blocked)
                {
                }
                column(ItemNo2; "No. 2")
                {
                }
                column(ItemCategoryCode; "Item Category Code")
                {
                }
                dataitem(ItemVariant; "Item Variant")
                {
                    DataItemLink = "Item No." = Value_Entry."Item No.", Code = Value_Entry."Variant Code";
                    SqlJoinType = LeftOuterJoin;

                    filter(VariantBlocked_Filter; Blocked)
                    {
                    }
                }
            }
        }
    }
}


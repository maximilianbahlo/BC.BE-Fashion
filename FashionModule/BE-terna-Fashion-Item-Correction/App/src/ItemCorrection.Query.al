namespace BeTerna.Fashion.Inventory.ItemCorrection;

query 5594264 "Item Correction"
{
    Caption = 'Item Correction';
    Access = Internal;
    Permissions = tabledata "Item Correction Entry" = r;

    elements
    {
        dataitem(Correction_Entry_Item; "Item Correction Entry")
        {
            filter(CorrectionDone_Filter; "Correction Done")
            {
            }
            filter(ItemNo_Filter; "Item No.")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(Counter)
            {
                Method = Count;
            }
        }
    }
}



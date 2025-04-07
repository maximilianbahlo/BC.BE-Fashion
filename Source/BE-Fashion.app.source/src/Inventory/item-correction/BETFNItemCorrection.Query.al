/// <summary>
/// [item-correction]
/// Modules: 
/// </summary>
query 5407554 "BET FN Item Correction"
{
    Access = Public;

    elements
    {
        dataitem(Correction_Entry_Item; "BET FN Correction Entry Item")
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


/// <summary>
/// [item-correction]
/// Modules: 
/// </summary>
query 5407554 "Item Correction"
{

    elements
    {
        dataitem(Correction_Entry_Item; "Correction Entry Item")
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


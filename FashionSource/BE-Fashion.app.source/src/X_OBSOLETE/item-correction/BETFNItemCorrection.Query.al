/// <summary>
/// [item-correction]
/// Modules: 
/// </summary>
query 5407554 "BET FN Item Correction"
{
    Access = Public;
    Permissions = tabledata "BET FN Correction Entry Item" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#47993. Pending removal - moved to separate app (will be removed in 30.2)';
    ObsoleteTag = '28.2';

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


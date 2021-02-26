/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407875 "BET FN Purchase List Arch Ext" extends "Purchase List Archive"
{
    layout
    {
        addafter("Interaction Exist")
        {
            field("Deleted manually"; Rec."BET FN Deleted Manually")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document was manually deleted.';
            }
        }
    }
}

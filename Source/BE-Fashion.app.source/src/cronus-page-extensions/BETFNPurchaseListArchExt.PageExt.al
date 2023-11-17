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
            field("BET FN Deleted Manually"; Rec."BET FN Deleted Manually")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the document was manually deleted.';
            }
        }
    }
}

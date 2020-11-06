/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407875 "Purchase List Archive Ext" extends "Purchase List Archive"
{
    layout
    {
        addafter("Interaction Exist")
        {
            field("Deleted manually"; "Deleted manually")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document was manually deleted.';
            }
        }
    }
}

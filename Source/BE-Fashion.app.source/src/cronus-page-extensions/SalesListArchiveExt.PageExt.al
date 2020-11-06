/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407902 "Sales List Archive Ext" extends "Sales List Archive"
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

    actions
    {
        modify(Card)
        {
            Promoted = true;
            PromotedCategory = Process;
        }
    }
}

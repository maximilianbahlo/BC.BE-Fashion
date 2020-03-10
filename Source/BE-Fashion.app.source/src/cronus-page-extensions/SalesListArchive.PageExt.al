pageextension 5407902 "Sales List Archive Ext" extends "Sales List Archive"
{
    layout
    {
        addafter("Interaction Exist")
        {
            field("Deleted manually"; "Deleted manually")
            {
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

/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407902 "BET FN Sales List Archive Ext" extends "Sales List Archive"
{
    layout
    {
        addafter("Interaction Exist")
        {
            field("BET FN Deleted Manually"; Rec."BET FN Deleted Manually")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast(Category_Process)
        {
            actionref("BET FN Card_Promoted"; ShowDocument)
            {
            }
        }
    }
}

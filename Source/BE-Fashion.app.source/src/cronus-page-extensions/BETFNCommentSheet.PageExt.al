/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407693 "BET FN Comment Sheet" extends "Comment Sheet"
{
    layout
    {
        addlast(Control1)
        {
            field("Picking Document"; Rec."BET FN Picking Document")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Picking Document.';
            }
        }
    }
}

/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5594100 "BET FN Return Reasons Ext" extends "Return Reasons"
{
    layout
    {
        addafter(Description)
        {
            field("BET FN ReturnType"; Rec."BET FN ReturnType")
            {
                ApplicationArea = All;
            }
        }
    }
}

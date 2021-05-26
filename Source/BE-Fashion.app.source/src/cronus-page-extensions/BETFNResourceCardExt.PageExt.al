/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407891 "BET FN Resource Card Ext" extends "Resource Card"
{
    layout
    {
        addafter("Time Sheet Approver User ID")
        {
            field("BET FN EDI Charge Sign Code"; Rec."BET FN EDI Charge Sign Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EDI Charge Sign Code.';
                Importance = Additional;
            }
        }
    }
}

/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407870 "BET FN Prod BOM Ver Lns Ext" extends "Production BOM Version Lines"
{
    layout
    {
        addafter("Unit of Measure Code")
        {
            field("BET FN Will Be Provided"; Rec."BET FN Will Be Provided")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Will Be Provided.';
            }
        }
    }
}

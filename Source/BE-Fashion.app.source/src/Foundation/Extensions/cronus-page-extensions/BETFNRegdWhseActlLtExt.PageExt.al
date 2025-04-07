/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407888 "BET FN Regd Whse Actl Lt Ext" extends "Registered Whse. Activity List"
{
    layout
    {
        addafter("No. Series")
        {
            field("BET FN Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
            }
            field("BET FN Registering Date"; Rec."Registering Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Registering Date.';
                Visible = false;
            }
            field("BET FN Registering Time"; Rec."BET FN Registering Time")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Registering By User"; Rec."BET FN Registering By User")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

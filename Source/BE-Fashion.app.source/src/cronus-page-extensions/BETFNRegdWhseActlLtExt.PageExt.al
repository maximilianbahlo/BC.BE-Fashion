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
            field("Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Process Type.';
            }
            field("Registering Date"; Rec."Registering Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Date.';
                Visible = false;
            }
            field("Registering Time"; Rec."BET FN Registering Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Time.';
                Visible = false;
            }
            field("Registering by User"; Rec."BET FN Registering By User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the user that has registered the document.';
                Visible = false;
            }
            field("Transport Medium"; Rec."BET FN Transport Medium")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium.';
            }
            field("Transport Medium Description"; Rec."BET FN Transport Medium Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium Description.';
            }
        }
    }
}

/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079226 "BET FN Warehouse Activ Lt Ext" extends "Warehouse Activity List"
{
    layout
    {
        addafter("Sorting Method")
        {
            field("Process Type"; Rec."BET FN Process Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Process Type.';
            }
            field("Created Date"; Rec."BET FN Created Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Visible = false;
            }
            field("Created Time"; Rec."BET FN Created Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Creation Time.';
                Visible = false;
            }
            field("Created by user"; Rec."BET FN Created By User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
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

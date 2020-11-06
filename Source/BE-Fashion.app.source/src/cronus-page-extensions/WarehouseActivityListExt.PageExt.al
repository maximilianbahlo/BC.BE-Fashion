/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079226 "Warehouse Activity List Ext" extends "Warehouse Activity List"
{
    layout
    {
        addafter("Sorting Method")
        {
            field("Process Type"; "Process Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Process Type.';
            }
            field("Created Date"; "Created Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Visible = false;
            }
            field("Created Time"; "Created Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Creation Time.';
                Visible = false;
            }
            field("Created by user"; "Created by user")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
                Visible = false;
            }
            field("Transport Medium"; "Transport Medium")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium.';
            }
            field("Transport Medium Description"; "Transport Medium Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Medium Description.';
            }
        }
    }
}

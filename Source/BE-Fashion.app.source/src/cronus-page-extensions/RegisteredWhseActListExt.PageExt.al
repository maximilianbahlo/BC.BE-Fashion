/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407888 "Registered Whse. Act. List Ext" extends "Registered Whse. Activity List"
{
    layout
    {
        addafter("No. Series")
        {
            field("Process Type"; "Process Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Process Type.';
            }
            field("Registering Date"; "Registering Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Date.';
                Visible = false;
            }
            field("Registering Time"; "Registering Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Time.';
                Visible = false;
            }
            field("Registering by User"; "Registering by User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the user that has registered the document.';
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

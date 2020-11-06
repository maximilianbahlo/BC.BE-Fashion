/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079231 "Warehouse Movements Ext" extends "Warehouse Movements"
{
    layout
    {
        addafter("Location Code")
        {
            field("Whse. Replenishment from Zone"; "Whse. Replenishment from Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Whse. Replenishment from Zone".';
            }
        }

        addafter("Assignment Date")
        {
            field("Process Type"; "Process Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Process Type.';
            }
            field("Whse. Replenishment No."; "Whse. Replenishment No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Replenishment No.';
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
            field("Whse. Status"; "Whse. Status")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Whse. Status.';
                Editable = false;
            }
            field("No. of Whse. Activity Requests"; "No. of Whse. Activity Requests")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Whse. Activity Requests.';
            }
            field("Qty. of Whse. Activity Req."; "Qty. of Whse. Activity Req.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. of Whse. Activity Req.".';
            }
        }
    }
}

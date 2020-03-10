pageextension 5079231 "Warehouse Movements Ext" extends "Warehouse Movements"
{
    layout
    {
        addafter("Location Code")
        {
            field("Whse. Replenishment from Zone"; "Whse. Replenishment from Zone")
            {
            }
        }

        addafter("Assignment Date")
        {
            field("Process Type"; "Process Type")
            {
            }
            field("Whse. Replenishment No."; "Whse. Replenishment No.")
            {
            }
            field("Created Date"; "Created Date")
            {
                Visible = false;
            }
            field("Created Time"; "Created Time")
            {
                Visible = false;
            }
            field("Created by user"; "Created by user")
            {
                Visible = false;
            }
            field("Transport Medium"; "Transport Medium")
            {
            }
            field("Transport Medium Description"; "Transport Medium Description")
            {
            }
            field("Whse. Status"; "Whse. Status")
            {
                Editable = false;
            }
            field("No. of Whse. Activity Requests"; "No. of Whse. Activity Requests")
            {
            }
            field("Qty. of Whse. Activity Req."; "Qty. of Whse. Activity Req.")
            {
            }
        }
    }
}

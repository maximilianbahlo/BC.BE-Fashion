pageextension 5079226 "Warehouse Activity List Ext" extends "Warehouse Activity List"
{
    layout
    {
        addafter("Sorting Method")
        {
            field("Process Type"; "Process Type")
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
        }
    }
}

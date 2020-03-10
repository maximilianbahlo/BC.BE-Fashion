pageextension 5407888 "Registered Whse. Act. List Ext" extends "Registered Whse. Activity List"
{
    layout
    {
        addafter("No. Series")
        {
            field("Process Type"; "Process Type")
            {
            }
            field("Registering Date"; "Registering Date")
            {
                Visible = false;
            }
            field("Registering Time"; "Registering Time")
            {
                Visible = false;
            }
            field("Registering by User"; "Registering by User")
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

pageextension 5407889 "Registered Whse. Movements Ext" extends "Registered Whse. Movements"
{
    layout
    {
        addafter("No. Series")
        {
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
            field("Registering by User"; "Registering by User")
            {
            }
        }

        addafter("Assignment Date")
        {
            field("No. of Whse. Activity Requests"; "No. of Whse. Activity Requests")
            {
            }
        }
    }
}

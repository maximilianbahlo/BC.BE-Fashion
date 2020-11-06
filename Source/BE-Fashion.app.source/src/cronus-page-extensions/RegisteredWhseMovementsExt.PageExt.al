/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407889 "Registered Whse. Movements Ext" extends "Registered Whse. Movements"
{
    layout
    {
        addafter("No. Series")
        {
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
            field("Registering by User"; "Registering by User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the user that has registered the document.';
            }
        }

        addafter("Assignment Date")
        {
            field("No. of Whse. Activity Requests"; "No. of Whse. Activity Requests")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Whse. Activity Requests.';
            }
        }
    }
}

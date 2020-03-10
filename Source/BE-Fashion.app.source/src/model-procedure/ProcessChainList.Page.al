page 5232649 "Process Chain List"
{
    Caption = 'Process Chains';
    CardPageID = "Process Chain";
    Editable = false;
    PageType = List;
    SourceTable = "Process Chain Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field("Assigned Order No."; "Assigned Order No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Procedure Template PDM"; "Procedure Template PDM")
                {
                }
                field("Procedure Template Shipment"; "Procedure Template Shipment")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
                {
                }
            }
        }
    }

    actions
    {
    }
}


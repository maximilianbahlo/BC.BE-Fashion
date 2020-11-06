/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5232649 "Process Chain List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Assigned Order No."; "Assigned Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assigned Order No.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Procedure Template PDM"; "Procedure Template PDM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Procedure Template PDM".';
                }
                field("Procedure Template Shipment"; "Procedure Template Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Procedure Template Shipment".';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; "Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
            }
        }
    }

    actions
    {
    }
}


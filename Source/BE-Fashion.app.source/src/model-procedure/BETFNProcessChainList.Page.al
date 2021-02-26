/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5232649 "BET FN Process Chain List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Process Chains';
    CardPageID = "BET FN Process Chain";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Process Chain Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Assigned Order No."; Rec."Assigned Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assigned Order No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Procedure Template PDM"; Rec."Procedure Template PDM")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Procedure Template PDM".';
                }
                field("Procedure Template Shipment"; Rec."Procedure Template Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Procedure Template Shipment".';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; Rec."Created by User")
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


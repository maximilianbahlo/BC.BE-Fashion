/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5232572 "BET FN Posted Order Cor Lt"
{
    ApplicationArea = All;
    Caption = 'Posted Order Correction List';
    CardPageID = "BET FN Posted Order Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posting Order Cor Hdr";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Cancel Reason Code"; "Cancel Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason Code.';
                }
                field("New Shipment Date"; "New Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Shipment Date.';
                }
                field("From Order No."; "From Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From Order No.';
                }
                field("To Order No."; "To Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the To Order No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Processing Date"; "Processing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Processing Date.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


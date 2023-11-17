/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5232572 "BET FN Posted Order Cor Lt"
{
    ApplicationArea = All;
    Caption = 'Posted Order Corrections';
    CardPageId = "BET FN Posted Order Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posting Order Cor Hdr";
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ToolTip = 'Specifies the Order Type (variable).';
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    ToolTip = 'Specifies the Cancel Reason Code.';
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                    ToolTip = 'Specifies the New Shipment Date.';
                }
                field("From Order No."; Rec."From Order No.")
                {
                    ToolTip = 'Specifies the From Order No.';
                }
                field("To Order No."; Rec."To Order No.")
                {
                    ToolTip = 'Specifies the To Order No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Processing Date"; Rec."Processing Date")
                {
                    ToolTip = 'Specifies the Processing Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
page 5232572 "BET FN Posted Order Cor Lt"
{
    AccessByPermission = tabledata "BET FN Order Correction Header" = R;
    ApplicationArea = All;
    Caption = 'Posted Order Corrections';
    CardPageId = "BET FN Posted Order Correction";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Posting Order Cor Hdr";
    UsageCategory = History;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Type; Rec.Type)
                {
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                }
                field("New Shipment Date"; Rec."New Shipment Date")
                {
                }
                field("From Order No."; Rec."From Order No.")
                {
                }
                field("To Order No."; Rec."To Order No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Processing Date"; Rec."Processing Date")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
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


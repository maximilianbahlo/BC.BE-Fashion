/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079291 "BET FN Distribution Order List"
{
    AccessByPermission = tabledata "BET FN Distribution Hdr Sale" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Distribution Orders';
    CardPageId = "BET FN Distribution Order";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Distribution Hdr Sale";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Allocation Type"; Rec."Allocation Type")
                {
                }
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Inventory Filter"; Rec."Inventory Filter")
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


/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079291 "BET FN Distribution Order List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Distribution Orders';
    CardPageID = "BET FN Distribution Order";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Distribution Hdr Sale";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Inventory Filter"; Rec."Inventory Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Filter.';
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


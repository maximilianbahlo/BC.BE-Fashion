/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
page 5079275 "BET FN Redistribution From To"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Redistribution from to';
    DataCaptionFields = "Document No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Redistribution From To";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Redistribution-from Code"; Rec."Redistribution-from Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution-from Code.';
                }
                field("Redistribution-to Code"; Rec."Redistribution-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution-to Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Redistribution (Quantity)"; Rec."Redistribution (Quantity)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution (Quantity).';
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


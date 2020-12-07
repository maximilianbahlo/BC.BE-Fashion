/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
page 5079275 "BET FN Redistribution From To"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                field("Redistribution-from Code"; "Redistribution-from Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution-from Code.';
                }
                field("Redistribution-to Code"; "Redistribution-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution-to Code.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Redistribution (Quantity)"; "Redistribution (Quantity)")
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


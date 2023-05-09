/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079409 "BET FN Keep In Stock Qties"
{
    // Fashion NOS
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Keep in Stock Quantities';
    PageType = List;
    SourceTable = "BET FN Keep In Stock Qties";
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by 5079366 "BET FN Keep In Stock Qty Lt"';
    ObsoleteTag = '21.5';
    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Editable = false;
                }
                field(Lagerortcode; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lagerortcode.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                    Editable = false;
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Sollmenge; Rec."Keep in Stock Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Keep in Stock Quantity.';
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


/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079409 "BET FN Keep In Stock Qties"
{
    // Fashion NOS
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Keep in Stock Quantities';
    PageType = List;
    SourceTable = "BET FN Keep In Stock Qties";
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by 5079366 "BET FN Keep In Stock Qty Lt"';
    ObsoleteTag = '21.5';
    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Editable = false;
                }
                field(Lagerortcode; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Lagerortcode.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                    Editable = false;
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Sollmenge; Rec."Keep in Stock Quantity")
                {
                    ToolTip = 'Specifies the Keep in Stock Quantity.';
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


/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079366 "BET FN Keep In Stock Qty Lt"
{
    // Fashion NOS

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Keep in Stock Quantity List';
    DataCaptionFields = "Item No.";
    DeleteAllowed = true;
    PageType = List;
    SourceTable = "BET FN Keep In Stock Qties";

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
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Desription"; Rec."Colour Desription")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Keep in Stock Quantity"; Rec."Keep in Stock Quantity")
                {
                    ToolTip = 'Specifies the Keep in Stock Quantity.';
                }
            }
        }
    }

    actions
    {
    }
}


/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079366 "BET FN Keep In Stock Qty Lt"
{
    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Keep in Stock Quantity List';
    DataCaptionFields = "Item No.";
    DeleteAllowed = true;
    PageType = List;
    SourceTable = "BET FN Keep In Stock Qties";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Desription"; Rec."Colour Desription")
                {
                }
                field("Keep in Stock Quantity"; Rec."Keep in Stock Quantity")
                {
                }
                field("Min. Keep in Stock Qty."; Rec."Min. Keep in Stock Qty.")
                {
                }
            }
        }
    }

    actions
    {
    }
}


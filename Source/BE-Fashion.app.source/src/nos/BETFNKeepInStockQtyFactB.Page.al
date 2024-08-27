/// <summary>
/// Page BET FN Keep In Stock Qty FactB (ID 5407556).
/// </summary>
page 5407556 "BET FN Keep In Stock Qty FactB"
{
    Caption = 'Keep In Stock Qty';
    PageType = ListPart;
    SourceTable = "BET FN Keep In Stock Qties";
    InsertAllowed = false;
    ModifyAllowed = false;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control5079210)
            {

                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Lagerortcode.';
                    Visible = false;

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
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Desription"; Rec."Colour Desription")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    Visible = false;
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
        area(Processing)
        {

            action(ShowItemsForLocation)
            {
                Caption = 'Show items for location';
                ToolTip = 'Show itens for location';
                Image = List;
                RunObject = page "BET FN Keep In Stock Qty Lt";

                RunPageLink = "Item No." = field("Item No."), "Location Code" = field("Location Code");
            }
            action(ShowVariantsForLocation)
            {
                Caption = 'Show variants for location';
                ToolTip = 'Show variants for location';
                Image = List;
                RunObject = page "BET FN Keep In Stock Qty Lt";

                RunPageLink = "Item No." = field("Item No."), "Location Code" = field("Location Code"), "Variant Code" = field("Variant Code");
            }
        }
    }
}
page 5407556 "BET FN Keep In Stock Qty FactB"
{
    Caption = 'Keep In Stock Qty';
    PageType = ListPart;
    SourceTable = "BET FN Keep In Stock Qties";
    InsertAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(content)
        {
            repeater(Control5079210)
            {

                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Lagerortcode.';
                    Visible = false;

                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ending Date.';
                    Visible = false;

                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour.';
                    Visible = false;
                }
                field("Colour Desription"; Rec."Colour Desription")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Keep in Stock Quantity"; Rec."Keep in Stock Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Keep in Stock Quantity.';
                }
            }
        }
    }
    actions
    {
        area(processing)
        {

            action(ShowItemsForLocation)
            {
                ApplicationArea = All;
                Caption = 'Show items for location';
                Tooltip = 'Show itens for location';
                Image = List;
                RunObject = Page "BET FN Keep In Stock Qty Lt";

                RunPageLink = "Item No." = FIELD("Item No."), "Location Code" = field("Location Code");
            }
            action(ShowVariantsForLocation)
            {
                ApplicationArea = All;
                Caption = 'Show variants for location';
                Tooltip = 'Show variants for location';
                Image = List;
                RunObject = Page "BET FN Keep In Stock Qty Lt";

                RunPageLink = "Item No." = FIELD("Item No."), "Location Code" = field("Location Code"), "Variant Code" = field("Variant Code");
            }
        }
    }
}
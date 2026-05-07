/// <summary>
/// [replenishment]
/// Page BET FN Keep In Stock Qty FactB (ID 5407556).
/// </summary>
page 5407556 "BET FN Keep In Stock Qty FactB"
{
    Caption = 'Keep In Stock Qty';
    PageType = ListPart;
    DeleteAllowed = false;
    SourceTable = "BET FN Keep In Stock Qties";
    InsertAllowed = false;
    ModifyAllowed = false;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079210)
            {

                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Visible = false;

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
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                    Visible = false;
                }
                field("Colour Desription"; Rec."Colour Desription")
                {
                    Visible = false;
                }
                field("Keep in Stock Quantity"; Rec."Keep in Stock Quantity")
                {
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {

            action(CreateKeepInStockQty)
            {
                Caption = 'Create Keep in Stock Quantity';
                ToolTip = 'Opens the Keep in Stock Quantity list to create new target stock quantities for the item.';
                Image = Add;

                trigger OnAction()
                var
                    BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
                    KeepInStockQtyLt: Page "BET FN Keep In Stock Qty Lt";
                begin
                    BETFNKeepInStockQties.CopyFilters(Rec);
                    KeepInStockQtyLt.SetTableView(BETFNKeepInStockQties);
                    KeepInStockQtyLt.RunModal();
                    CurrPage.Update(false);
                end;
            }
            action(ShowItemsForLocation)
            {
                Caption = 'Show items for location';
                ToolTip = 'Show items for location';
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
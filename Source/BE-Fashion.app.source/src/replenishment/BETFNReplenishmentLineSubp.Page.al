/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5079364 "BET FN Replenishment Line Subp"
{
    // Fashion NOS

    AutoSplitKey = true;
    Caption = 'Lines';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Replenishment Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                FreezeColumn = "Keep in Stock / Sales Quantity";
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                    Editable = false;
                    Visible = true;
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
                field("Size Sequence"; Rec."Size Sequence")
                {
                    ToolTip = 'Specifies the Size Sequence.';
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Location Name"; Rec."Location Name")
                {
                    ToolTip = 'Specifies the Location Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Ranking Location"; Rec."Ranking Location")
                {
                    ToolTip = 'Specifies the Ranking Location.';
                    Editable = false;
                }
                field("Restocking by"; Rec."Restocking by")
                {
                    ToolTip = 'Specifies how the item will be restocked.';
                    Editable = false;
                }
                field("Replenishment from Location"; Rec."Replenishment from Location")
                {
                    ToolTip = 'Specifies the Replenishment from Location.';
                    Editable = false;
                }
                field("Correction Factor"; Rec."Correction Factor")
                {
                    ToolTip = 'Specifies the Correction Factor.';
                    Editable = false;
                }
                field("NOS Order Limit Quantity"; Rec."NOS Order Limit Quantity")
                {
                    ToolTip = 'Specifies the NOS Order Limit Quantity.';
                    Editable = false;
                }
                field("NOS Pick Quantity"; Rec."NOS Pick Quantity")
                {
                    ToolTip = 'Specifies the NOS Pick Quantity.';
                    Editable = false;
                }
                field("Keep in Stock / Sales Quantity"; Rec."Keep in Stock / Sales Quantity")
                {
                    ToolTip = 'Specifies the Keep in Stock / Sales Quantity.';
                    Editable = false;
                }
                field("Intentory Qty. Repl. Loc."; Rec."Intentory Qty. Repl. Loc.")
                {
                    ToolTip = 'Specifies the inventory of the replenishment location".';
                    Editable = false;
                }
                field("Qty. Not repl. from Last Doc."; Rec."Qty. Not repl. from Last Doc.")
                {
                    ToolTip = 'Specifies the quantity from the last document that has not been replenished.';
                    Editable = false;
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                    ToolTip = 'Specifies the Inventory Quantity.';
                    Editable = false;
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    ToolTip = 'Specifies the Purchase Order Quantity.';
                    Editable = false;
                }
                field("Quantity in Transfer Order"; Rec."Quantity in Transfer Order")
                {
                    ToolTip = 'Specifies the Quantity in Transfer Order.';
                    Editable = false;
                }
                field("Quantity in Transit Location"; Rec."Quantity in Transit Location")
                {
                    ToolTip = 'Specifies the Quantity in the Transit Location.';
                    Editable = false;
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ToolTip = 'Specifies the Quantity that is already in Sales Orders.';
                    Editable = false;
                }
                field("Quantity not possible to repl."; Rec."Quantity not possible to repl.")
                {
                    ToolTip = 'Specifies the quantity that cannot be replenished.';
                    Editable = false;
                }
                field("Qty. Surcharge Corr.Fact."; Rec."Qty. Surcharge Corr.Fact.")
                {
                    ToolTip = 'Specifies "Qty. Surcharge Corr.Fact.".';
                    Editable = false;
                }
                field("Source Quantity"; Rec."Source Quantity")
                {
                    ToolTip = 'Specifies the Source Quantity.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Not to Replenish"; Rec."Not to Replenish")
                {
                    ToolTip = 'Specifies if the line should not be replenished.';
                }
                field("Document Created"; Rec."Document Created")
                {
                    ToolTip = 'Specifies if the Document has been created.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}


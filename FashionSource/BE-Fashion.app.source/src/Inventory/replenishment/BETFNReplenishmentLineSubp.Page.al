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
    Extensible = true;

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
                    Editable = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Editable = false;
                    Visible = true;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field("Size Sequence"; Rec."Size Sequence")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Location Name"; Rec."Location Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Ranking Location"; Rec."Ranking Location")
                {
                    Editable = false;
                }
                field("Restocking by"; Rec."Restocking by")
                {
                    Editable = false;
                }
                field("Replenishment from Location"; Rec."Replenishment from Location")
                {
                    Editable = false;
                }
                field("Correction Factor"; Rec."Correction Factor")
                {
                    Editable = false;
                }
                field("NOS Order Limit Quantity"; Rec."NOS Order Limit Quantity")
                {
                    Editable = false;
                }
                field("NOS Pick Quantity"; Rec."NOS Pick Quantity")
                {
                    Editable = false;
                }
                field("Keep in Stock / Sales Quantity"; Rec."Keep in Stock / Sales Quantity")
                {
                    Editable = false;
                }
                field("Qty. Surcharge Corr.Fact."; Rec."Qty. Surcharge Corr.Fact.")
                {
                    Editable = false;
                }
                field("Intentory Qty. Repl. Loc."; Rec."Intentory Qty. Repl. Loc.")
                {
                    Editable = false;
                }
                field("Qty. Not repl. from Last Doc."; Rec."Qty. Not repl. from Last Doc.")
                {
                    Editable = false;
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                    Editable = false;
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    Editable = false;
                }
                field("Quantity in Transfer Order"; Rec."Quantity in Transfer Order")
                {
                    Editable = false;
                }
                field("Quantity in Transit Location"; Rec."Quantity in Transit Location")
                {
                    Editable = false;
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    Editable = false;
                }
                field("Quantity not possible to repl."; Rec."Quantity not possible to repl.")
                {
                    Editable = false;
                }
                field("Source Quantity"; Rec."Source Quantity")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Not to Replenish"; Rec."Not to Replenish")
                {
                }
                field("Document Created"; Rec."Document Created")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}


page 5079364 "Replenishment Line Subform"
{
    // Fashion NOS

    AutoSplitKey = true;
    Caption = 'Lines';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Replenishment Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                FreezeColumn = "Keep in Stock / Sales Quantity";
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                    Editable = false;
                    Visible = true;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field("Size Sequence"; "Size Sequence")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                }
                field("Location Name"; "Location Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Ranking Location"; "Ranking Location")
                {
                    Editable = false;
                }
                field("Restocking by"; "Restocking by")
                {
                    Editable = false;
                }
                field("Replenishment from Location"; "Replenishment from Location")
                {
                    Editable = false;
                }
                field("Correction Factor"; "Correction Factor")
                {
                    Editable = false;
                }
                field("NOS Order Limit Quantity"; "NOS Order Limit Quantity")
                {
                    Editable = false;
                }
                field("NOS Pick Quantity"; "NOS Pick Quantity")
                {
                    Editable = false;
                }
                field("Keep in Stock / Sales Quantity"; "Keep in Stock / Sales Quantity")
                {
                    Editable = false;
                }
                field("Intentory Qty. Repl. Loc."; "Intentory Qty. Repl. Loc.")
                {
                    Editable = false;
                }
                field("Qty. Not repl. from Last Doc."; "Qty. Not repl. from Last Doc.")
                {
                    Editable = false;
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                    Editable = false;
                }
                field("Purchase Order Quantity"; "Purchase Order Quantity")
                {
                    Editable = false;
                }
                field("Quantity in Transfer Order"; "Quantity in Transfer Order")
                {
                    Editable = false;
                }
                field("Quantity in Transit Location"; "Quantity in Transit Location")
                {
                    Editable = false;
                }
                field("Quantity not possible to repl."; "Quantity not possible to repl.")
                {
                    Editable = false;
                }
                field("Qty. Surcharge Corr.Fact."; "Qty. Surcharge Corr.Fact.")
                {
                    Editable = false;
                }
                field("Source Quantity"; "Source Quantity")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                }
                field("Not to Replenish"; "Not to Replenish")
                {
                }
                field("Document Created"; "Document Created")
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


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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Editable = false;
                    Visible = true;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Size Sequence"; "Size Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Sequence.';
                    Editable = false;
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Location Name"; "Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Ranking Location"; "Ranking Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking Location.';
                    Editable = false;
                }
                field("Restocking by"; "Restocking by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies how the item will be restocked.';
                    Editable = false;
                }
                field("Replenishment from Location"; "Replenishment from Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment from Location.';
                    Editable = false;
                }
                field("Correction Factor"; "Correction Factor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Correction Factor.';
                    Editable = false;
                }
                field("NOS Order Limit Quantity"; "NOS Order Limit Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Order Limit Quantity.';
                    Editable = false;
                }
                field("NOS Pick Quantity"; "NOS Pick Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Pick Quantity.';
                    Editable = false;
                }
                field("Keep in Stock / Sales Quantity"; "Keep in Stock / Sales Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Keep in Stock / Sales Quantity.';
                    Editable = false;
                }
                field("Intentory Qty. Repl. Loc."; "Intentory Qty. Repl. Loc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the inventory of the replenishment location".';
                    Editable = false;
                }
                field("Qty. Not repl. from Last Doc."; "Qty. Not repl. from Last Doc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity from the last document that has not been replenished.';
                    Editable = false;
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Quantity.';
                    Editable = false;
                }
                field("Purchase Order Quantity"; "Purchase Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order Quantity.';
                    Editable = false;
                }
                field("Quantity in Transfer Order"; "Quantity in Transfer Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Transfer Order.';
                    Editable = false;
                }
                field("Quantity in Transit Location"; "Quantity in Transit Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in the Transit Location.';
                    Editable = false;
                }
                field("Quantity not possible to repl."; "Quantity not possible to repl.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that cannot be replenished.';
                    Editable = false;
                }
                field("Qty. Surcharge Corr.Fact."; "Qty. Surcharge Corr.Fact.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Qty. Surcharge Corr.Fact.".';
                    Editable = false;
                }
                field("Source Quantity"; "Source Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Quantity.';
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Not to Replenish"; "Not to Replenish")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the line should not be replenished.';
                }
                field("Document Created"; "Document Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}


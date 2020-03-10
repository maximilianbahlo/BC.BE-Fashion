page 5407589 "Webshop Documents Lines Arch."
{
    // BE.Commerce

    Caption = 'Webshop Documents Lines Arch.';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Webshop Document Line Arch.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Document created"; "Document created")
                {
                }
                field(Warning; Warning)
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Line Type"; "Line Type")
                {
                }
                field("Line Discount Amount"; "Line Discount Amount")
                {
                }
                field("Total Line Amount"; "Total Line Amount")
                {
                }
                field(itemNumber; itemNumber)
                {
                }
                field(variant; variant)
                {
                }
                field(singlePrice; singlePrice)
                {
                }
                field(amount; amount)
                {
                }
                field(type; type)
                {
                }
                field(voucherCode; voucherCode)
                {
                }
                field(discountAmount; discountAmount)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


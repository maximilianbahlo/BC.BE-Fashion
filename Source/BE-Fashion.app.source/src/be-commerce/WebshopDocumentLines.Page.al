page 5407585 "Webshop Document Lines"
{
    // BE.Commerce

    Caption = 'Webshop Document Lines';
    PageType = List;
    SourceTable = "Webshop Document Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Enabled = false;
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
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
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
                field(lineDescription; lineDescription)
                {
                }
                field(lineDescription2; lineDescription2)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079223; Links)
            {
                Visible = false;
            }
            systempart(Control5079222; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


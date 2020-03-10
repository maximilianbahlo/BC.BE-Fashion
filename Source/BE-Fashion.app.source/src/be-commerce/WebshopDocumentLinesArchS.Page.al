page 5407588 "Webshop Document Lines Arch. S"
{
    // BE.Commerce

    AutoSplitKey = true;
    Caption = 'Webshop Document Lines Arch. S';
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Webshop Document Line Arch.";

    layout
    {
        area(content)
        {
            repeater(Control5079221)
            {
                ShowCaption = false;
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
                field("Warhouse Shipment Date"; "Warhouse Shipment Date")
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
                field(orderLineNo; orderLineNo)
                {
                }
                field(orderNo; orderNo)
                {
                }
                field("reservation/requestLocation"; "reservation/requestLocation")
                {
                }
                field(lineDescription; lineDescription)
                {
                }
                field(lineDescription2; lineDescription2)
                {
                }
                field(warhouseShipmentDate; warhouseShipmentDate)
                {
                }
            }
        }
    }

    actions
    {
    }
}


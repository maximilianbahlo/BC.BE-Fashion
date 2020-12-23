/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407588 "BET FN WS Doc Lns Arch Subp"
{
    // [be-commerce]

    AutoSplitKey = true;
    Caption = 'Webshop Document Lines Arch. S';
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "BET FN WS Document Line Arch";

    layout
    {
        area(content)
        {
            repeater(Control5079221)
            {
                ShowCaption = false;
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Document created"; "Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field(Warning; Warning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warning.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Warhouse Shipment Date"; "Warhouse Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warhouse Shipment Date.';
                }
                field("Line Type"; "Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                }
                field("Line Discount Amount"; "Line Discount Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Discount Amount.';
                }
                field("Total Line Amount"; "Total Line Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Line Amount.';
                }
                field(itemNumber; itemNumber)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the itemNumber.';
                }
                field(variant; variant)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the variant.';
                }
                field(singlePrice; singlePrice)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the singlePrice.';
                }
                field(amount; amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the amount.';
                }
                field(type; type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the type.';
                }
                field(voucherCode; voucherCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the voucherCode.';
                }
                field(discountAmount; discountAmount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the discountAmount.';
                }
                field(orderLineNo; orderLineNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderLineNo.';
                }
                field(orderNo; orderNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderNo.';
                }
                field("reservation/requestLocation"; "reservation/requestLocation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the reservation/requestLocation.';
                }
                field(lineDescription; lineDescription)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the lineDescription.';
                }
                field(lineDescription2; lineDescription2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the lineDescription2.';
                }
                field(warhouseShipmentDate; warhouseShipmentDate)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the warhouseShipmentDate.';
                }
            }
        }
    }

    actions
    {
    }
}


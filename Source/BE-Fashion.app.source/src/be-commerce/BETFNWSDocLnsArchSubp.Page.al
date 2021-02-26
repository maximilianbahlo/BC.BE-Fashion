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
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Document created"; Rec."Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field(Warning; Rec.Warning)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warning.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Warhouse Shipment Date"; Rec."Warhouse Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warhouse Shipment Date.';
                }
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                }
                field("Line Discount Amount"; Rec."Line Discount Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Discount Amount.';
                }
                field("Total Line Amount"; Rec."Total Line Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Line Amount.';
                }
                field(itemNumber; Rec.itemNumber)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the itemNumber.';
                }
                field(variant; Rec.variant)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the variant.';
                }
                field(singlePrice; Rec.singlePrice)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the singlePrice.';
                }
                field(amount; Rec.amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the amount.';
                }
                field(type; Rec.type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the type.';
                }
                field(voucherCode; Rec.voucherCode)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the voucherCode.';
                }
                field(discountAmount; Rec.discountAmount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the discountAmount.';
                }
                field(orderLineNo; Rec.orderLineNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderLineNo.';
                }
                field(orderNo; Rec.orderNo)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the orderNo.';
                }
                field("reservation/requestLocation"; Rec."reservation/requestLocation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the reservation/requestLocation.';
                }
                field(lineDescription; Rec.lineDescription)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the lineDescription.';
                }
                field(lineDescription2; Rec.lineDescription2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the lineDescription2.';
                }
                field(warhouseShipmentDate; Rec.warhouseShipmentDate)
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


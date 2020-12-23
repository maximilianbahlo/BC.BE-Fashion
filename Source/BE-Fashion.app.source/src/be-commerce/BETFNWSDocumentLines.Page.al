/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407585 "BET FN WS Document Lines"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Document Lines';
    PageType = List;
    SourceTable = "BET FN WS Document Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Enabled = false;
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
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
            }
        }
        area(factboxes)
        {
            systempart(Control5079223; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079222; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


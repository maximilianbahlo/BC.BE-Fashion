/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407589 "BET FN WS Documents Lines Arch"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Webshop Documents Lines Arch.';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN WS Document Line Arch";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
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
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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


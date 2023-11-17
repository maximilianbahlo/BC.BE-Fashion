/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407783 "BET FN EDI Partner IN Ords Typ"
{
    // BEDAV BL 05.04.2016 : erstellt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Partner assigned Order Types IN ORDERS';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Partner IN Ord Typ";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("Order Type IN ORDERS"; Rec."Order Type IN ORDERS")
                {
                    ToolTip = 'Specifies the Order Type for IN ORDER-documents.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ToolTip = 'Specifies the Order Type (variable).';
                }
                field("Transfer Customer"; Rec."Transfer Customer")
                {
                    ToolTip = 'Specifies if Customer is a Transfer Customer.';
                }
                field("Preorder Order Type (variable)"; Rec."Preorder Order Type (variable)")
                {
                    ToolTip = 'Specifies the Preorder Order Type (variable).';
                }
                field("Preorder Date Calculation"; Rec."Preorder Date Calculation")
                {
                    ToolTip = 'Specifies the Preorder Date Calculation Formula.';
                }
                field("No Sales Order Relase"; Rec."No Sales Order Relase")
                {
                    ToolTip = 'Specifies if Sales Orders will be released.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079210; Notes)
            {
            }
            systempart(Control5079211; Links)
            {
            }
        }
    }

    actions
    {
    }
}
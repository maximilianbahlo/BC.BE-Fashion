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
                }
                field("Order Type IN ORDERS"; Rec."Order Type IN ORDERS")
                {
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("Transfer Customer"; Rec."Transfer Customer")
                {
                }
                field("Preorder Order Type (variable)"; Rec."Preorder Order Type (variable)")
                {
                }
                field("Preorder Date Calculation"; Rec."Preorder Date Calculation")
                {
                }
                field("No Sales Order Relase"; Rec."No Sales Order Relase")
                {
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
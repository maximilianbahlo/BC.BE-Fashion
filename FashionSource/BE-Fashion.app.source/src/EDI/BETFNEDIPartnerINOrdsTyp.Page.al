/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407783 "BET FN EDI Partner IN Ords Typ"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'EDI Partner assigned Order Types IN ORDERS';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Partner IN Ord Typ";
    Extensible = true;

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
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48036 Pending removal - replaced by field "Transf./ Shadow Loc. Customer" (will be removed in 30.2)';
                    ObsoleteTag = '28.2';
                }
                field("Transf./ Shadow Loc. Customer"; Rec."Transf./ Shadow Loc. Customer")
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
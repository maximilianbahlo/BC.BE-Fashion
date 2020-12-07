/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407783 "BET FN EDI Partner IN Ords Typ"
{
    // BEDAV BL 05.04.2016 : erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'EDI Partner assigned Order Types IN ORDERS';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Partner IN Ord Typ";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Order Type IN ORDERS"; "Order Type IN ORDERS")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type for IN ORDER-documents.';
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Transfer Customer"; "Transfer Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Customer is a Transfer Customer.';
                }
                field("Preorder Order Type (variable)"; "Preorder Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Preorder Order Type (variable).';
                }
                field("Preorder Date Calculation"; "Preorder Date Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Preorder Date Calculation Formula.';
                }
                field("No Sales Order Relase"; "No Sales Order Relase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Orders will be released.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079210; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079211; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}


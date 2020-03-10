page 5407783 "EDI Partner IN ORDERS Types"
{
    // BEDAV BL 05.04.2016 : erstellt

    Caption = 'EDI Partner assigned Order Types IN ORDERS';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "EDI Partner IN ORDER Types";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Order Type IN ORDERS"; "Order Type IN ORDERS")
                {
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                }
                field("Transfer Customer"; "Transfer Customer")
                {
                }
                field("Preorder Order Type (variable)"; "Preorder Order Type (variable)")
                {
                }
                field("Preorder Date Calculation"; "Preorder Date Calculation")
                {
                }
                field("No Sales Order Relase"; "No Sales Order Relase")
                {
                }
            }
        }
        area(factboxes)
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


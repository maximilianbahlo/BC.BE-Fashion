page 5407759 "EDI Partner Order Type"
{
    Caption = 'EDI Partner Order Type Assigned';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "EDI Partner Order Type";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    Visible = false;
                }
                field("Order Type"; "Order Type")
                {
                }
                field("Order Code"; "Order Code")
                {
                }
                field("OUT ORDERS Code"; "OUT ORDERS Code")
                {
                }
                field("Create OUT ORDER"; "Create OUT ORDER")
                {
                }
                field("Create OUT ORDRSP"; "Create OUT ORDRSP")
                {
                }
                field("Create OUT PRICAT"; "Create OUT PRICAT")
                {
                }
            }
        }
    }

    actions
    {
    }
}


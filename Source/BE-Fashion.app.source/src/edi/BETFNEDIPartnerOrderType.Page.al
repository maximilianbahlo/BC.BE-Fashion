/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407759 "BET FN EDI Partner Order Type"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'EDI Partner Order Type Assigned';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Partner Order Type";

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
                    Visible = false;
                }
                field("Order Type"; "Order Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type.';
                }
                field("Order Code"; "Order Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Code.';
                }
                field("OUT ORDERS Code"; "OUT ORDERS Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT ORDERS Code.';
                }
                field("Create OUT ORDER"; "Create OUT ORDER")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT ORDER is created.';
                }
                field("Create OUT ORDRSP"; "Create OUT ORDRSP")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT ORDRSP is created.';
                }
                field("Create OUT PRICAT"; "Create OUT PRICAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT PRICAT is created.';
                }
            }
        }
    }

    actions
    {
    }
}


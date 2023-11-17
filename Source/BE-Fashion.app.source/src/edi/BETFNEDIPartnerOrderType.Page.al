/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407759 "BET FN EDI Partner Order Type"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Partner Order Type Assigned';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Partner Order Type";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                    Visible = false;
                }
                field("Order Type"; Rec."Order Type")
                {
                    ToolTip = 'Specifies the Order Type.';
                }
                field("Order Code"; Rec."Order Code")
                {
                    ToolTip = 'Specifies the Order Code.';
                }
                field("OUT ORDERS Code"; Rec."OUT ORDERS Code")
                {
                    ToolTip = 'Specifies the OUT ORDERS Code.';
                }
                field("Create OUT ORDER"; Rec."Create OUT ORDER")
                {
                    ToolTip = 'Specifies if OUT ORDER is created.';
                }
                field("Create OUT ORDRSP"; Rec."Create OUT ORDRSP")
                {
                    ToolTip = 'Specifies if OUT ORDRSP is created.';
                }
                field("Create OUT PRICAT"; Rec."Create OUT PRICAT")
                {
                    ToolTip = 'Specifies if OUT PRICAT is created.';
                }
            }
        }
    }

    actions
    {
    }
}
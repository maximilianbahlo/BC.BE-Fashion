/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407759 "BET FN EDI Partner Order Type"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'EDI Partner Order Type Assigned';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Partner Order Type";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    Visible = false;
                }
                field("Order Type"; Rec."Order Type")
                {
                }
                field("Order Code"; Rec."Order Code")
                {
                }
                field("OUT ORDERS Code"; Rec."OUT ORDERS Code")
                {
                }
                field("CreateOUTORDERS"; Rec."CreateOUTORDERS")
                {
                }
                field("Create OUT ORDRSP"; Rec."Create OUT ORDRSP")
                {
                }
                field("CreateOUTPRICAT"; Rec."CreateOUTPRICAT")
                {
                }
            }
        }
    }

    actions
    {
    }
}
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
                field("Create OUT ORDER"; Rec."Create OUT ORDER")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37987 Pending - Replaced by enum: use CreateOUTORDERS instead (Removed-On-Version)';
                    ObsoleteTag = '26.0';
                    Visible = false;
                }
                field("CreateOUTORDERS"; Rec."CreateOUTORDERS")
                {
                }
                field("Create OUT ORDRSP"; Rec."Create OUT ORDRSP")
                {
                }
                field("Create OUT PRICAT"; Rec."Create OUT PRICAT")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37987 Pending - Replaced by enum: use CreateOUTPRICAT instead (Removed-On-Version)';
                    ObsoleteTag = '26.0';
                    Visible = false;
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
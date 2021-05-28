#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407756 "BET FN EDI Error Codes Assgd"
{
    Caption = 'EDI Error Codes Assgined';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN EDI Error Codes Assgd";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Error Code"; Rec."Error Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Code.';
                    Visible = false;
                }
                field("Error Description"; Rec."Error Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Description.';
                }
            }
        }
    }

    actions
    {
    }
}
#endif
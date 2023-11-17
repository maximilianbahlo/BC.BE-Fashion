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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Error Code"; Rec."Error Code")
                {
                    ToolTip = 'Specifies the Error Code.';
                    Visible = false;
                }
                field("Error Description"; Rec."Error Description")
                {
                    ToolTip = 'Specifies the Error Description.';
                }
            }
        }
    }

    actions
    {
    }
}
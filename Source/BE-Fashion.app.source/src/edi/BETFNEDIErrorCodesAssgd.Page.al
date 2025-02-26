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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Error Code"; Rec."Error Code")
                {
                    Visible = false;
                }
                field("Error Description"; Rec."Error Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}
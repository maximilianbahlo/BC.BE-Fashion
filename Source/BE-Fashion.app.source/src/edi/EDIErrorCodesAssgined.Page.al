page 5407756 "EDI Error Codes Assgined"
{
    Caption = 'EDI Error Codes Assgined';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "EDI Error Codes Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Error Code"; "Error Code")
                {
                    Visible = false;
                }
                field("Error Description"; "Error Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}


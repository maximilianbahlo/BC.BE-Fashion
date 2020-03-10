page 5407757 "EDI Error Codes Ass. Archive"
{
    Caption = 'EDI Error Codes Assgined Archive';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "EDI Error Codes Ass. Archive";
    SourceTableView = SORTING("Source Type", "Source No.", "Source Line No.", "Error Code");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("Error Code"; "Error Code")
                {
                }
                field("Error Description"; "Error Description")
                {
                }
                field("Version No."; "Version No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}


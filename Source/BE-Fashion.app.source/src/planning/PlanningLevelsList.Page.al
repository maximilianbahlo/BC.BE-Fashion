page 5138657 "Planning Levels List"
{
    Caption = 'Planning Levels List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Planning Level";
    SourceTableView = SORTING("Index Code");

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Index Code"; "Index Code")
                {
                }
                field("Index Description"; "Index Description")
                {
                }
                field("Index Table No."; "Index Table No.")
                {
                }
                field("Assigned to Index"; "Assigned to Index")
                {
                }
            }
        }
    }

    actions
    {
    }
}


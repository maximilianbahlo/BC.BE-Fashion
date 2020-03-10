page 5138651 "Planning Buffer Selection"
{
    Caption = 'Planning Buffer Selection';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Planning Document Level Buffer";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Planning Document No."; "Planning Document No.")
                {
                    Visible = false;
                }
                field("Planning Document Level"; "Planning Document Level")
                {
                    Visible = false;
                }
                field("Index Code"; "Index Code")
                {
                }
                field("Index Description"; "Index Description")
                {
                }
                field(Active; Active)
                {
                }
            }
        }
    }

    actions
    {
    }
}


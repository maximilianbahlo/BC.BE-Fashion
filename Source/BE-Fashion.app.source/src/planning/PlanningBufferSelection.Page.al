/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138651 "Planning Buffer Selection"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Document No.';
                    Visible = false;
                }
                field("Planning Document Level"; "Planning Document Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Document Level.';
                    Visible = false;
                }
                field("Index Code"; "Index Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Code.';
                }
                field("Index Description"; "Index Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Description.';
                }
                field(Active; Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active.';
                }
            }
        }
    }

    actions
    {
    }
}


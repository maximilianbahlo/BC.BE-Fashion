/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138657 "BET FN Planning Levels List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Planning Levels List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Planning Level";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Code.';
                }
                field("Index Description"; "Index Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Description.';
                }
                field("Index Table No."; "Index Table No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Table No.';
                }
                field("Assigned to Index"; "Assigned to Index")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assigned to Index.';
                }
            }
        }
    }

    actions
    {
    }
}


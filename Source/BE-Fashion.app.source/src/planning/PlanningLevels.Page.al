page 5138658 "Planning Levels"
{
    Caption = 'Planning Levels';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Planning Level";
    SourceTableView = SORTING("Index Code");
    UsageCategory = Administration;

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
                field(Activated; Activated)
                {
                }
                field("Description in Document"; "Description in Document")
                {
                }
                field("Index Table No."; "Index Table No.")
                {
                }
                field("Assigned to Index"; "Assigned to Index")
                {
                }
                field("Assigned to Index Field No."; "Assigned to Index Field No.")
                {
                }
                field("Primary Key Field No."; "Primary Key Field No.")
                {
                }
                field("Description Field No."; "Description Field No.")
                {
                }
                field("Planning Statistic Field"; "Planning Statistic Field")
                {
                }
                field("Fash. Stat. Entry Field"; "Fash. Stat. Entry Field")
                {
                }
                field("Export Field No."; "Export Field No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}


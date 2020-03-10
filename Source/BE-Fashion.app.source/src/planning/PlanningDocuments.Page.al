page 5138643 "Planning Documents"
{
    Caption = 'Planning Documents';
    CardPageID = "Planning Document";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Planning Document";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Financial Year"; "Financial Year")
                {
                }
                field("Planning Type"; "Planning Type")
                {
                }
                field(Status; Status)
                {
                }
                field("Is Copy"; "Is Copy")
                {
                }
                field("Copy From Document No."; "Copy From Document No.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


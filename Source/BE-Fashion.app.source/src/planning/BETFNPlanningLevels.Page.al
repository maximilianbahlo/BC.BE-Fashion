/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138658 "BET FN Planning Levels"
{
    ApplicationArea = All;
    Caption = 'Planning Levels';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Planning Level";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Code.';
                }
                field("Index Description"; "Index Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Description.';
                }
                field(Activated; Activated)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activated.';
                }
                field("Description in Document"; "Description in Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description in Document.';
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
                field("Assigned to Index Field No."; "Assigned to Index Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assigned to Index Field No.';
                }
                field("Primary Key Field No."; "Primary Key Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Primary Key Field No.';
                }
                field("Description Field No."; "Description Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Field No.';
                }
                field("Planning Statistic Field"; "Planning Statistic Field")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Statistic Field.';
                }
                field("Fash. Stat. Entry Field"; "Fash. Stat. Entry Field")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fash. Stat. Entry Field.';
                }
                field("Export Field No."; "Export Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Export Field No.';
                }
            }
        }
    }

    actions
    {
    }
}


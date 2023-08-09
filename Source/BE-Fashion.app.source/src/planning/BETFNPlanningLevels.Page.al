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
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Index Code"; Rec."Index Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Code.';
                }
                field("Index Description"; Rec."Index Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Description.';
                }
                field(Activated; Rec.Activated)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Activated.';
                }
                field("Description in Document"; Rec."Description in Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description in Document.';
                }
                field("Index Table No."; Rec."Index Table No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Table No.';
                }
                field("Assigned to Index"; Rec."Assigned to Index")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assigned to Index.';
                }
                field("Assigned to Index Field No."; Rec."Assigned to Index Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Assigned to Index Field No.';
                }
                field("Primary Key Field No."; Rec."Primary Key Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Primary Key Field No.';
                }
                field("Description Field No."; Rec."Description Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Field No.';
                }
                field("Planning Statistic Field"; Rec."Planning Statistic Field")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Statistic Field.';
                }
                field("Fash. Stat. Entry Field"; Rec."Fash. Stat. Entry Field")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fash. Stat. Entry Field.';
                }
                field("Export Field No."; Rec."Export Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Export Field No.';
                }
                field("Check Dim. Assign. Table"; Rec."Check Dim. Assign. Table")
                {
                    ApplicationArea = All;
                    Tooltip = 'use complex assignment with assignment table';
                }
                field("Dim. Assign. Field No."; Rec."Dim. Assign. Field No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'field no. in assignment table';
                }
                field("Use Dummy"; Rec."Use Dummy")
                {
                    ApplicationArea = All;
                    Tooltip = 'use additional dummy element in buffer and levels';
                }
                field("Filter Field"; Rec."Filter Field")
                {
                    ApplicationArea = All;
                    Tooltip = 'fix filter field for this level';
                }
                field("Filter Value"; Rec."Filter Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'fix filter value for this level';
                }
            }
        }
    }

    actions
    {
    }
}


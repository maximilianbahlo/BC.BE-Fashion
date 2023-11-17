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
    SourceTableView = sorting("Index Code");
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Index Code"; Rec."Index Code")
                {
                    ToolTip = 'Specifies the Index Code.';
                }
                field("Index Description"; Rec."Index Description")
                {
                    ToolTip = 'Specifies the Index Description.';
                }
                field(Activated; Rec.Activated)
                {
                    ToolTip = 'Specifies the Activated.';
                }
                field("Description in Document"; Rec."Description in Document")
                {
                    ToolTip = 'Specifies the Description in Document.';
                }
                field("Index Table No."; Rec."Index Table No.")
                {
                    ToolTip = 'Specifies the Index Table No.';
                }
                field("Assigned to Index"; Rec."Assigned to Index")
                {
                    ToolTip = 'Specifies the Assigned to Index.';
                }
                field("Assigned to Index Field No."; Rec."Assigned to Index Field No.")
                {
                    ToolTip = 'Specifies the Assigned to Index Field No.';
                }
                field("Primary Key Field No."; Rec."Primary Key Field No.")
                {
                    ToolTip = 'Specifies the Primary Key Field No.';
                }
                field("Description Field No."; Rec."Description Field No.")
                {
                    ToolTip = 'Specifies the Description Field No.';
                }
                field("Planning Statistic Field"; Rec."Planning Statistic Field")
                {
                    ToolTip = 'Specifies the Planning Statistic Field.';
                }
                field("Fash. Stat. Entry Field"; Rec."Fash. Stat. Entry Field")
                {
                    ToolTip = 'Specifies the Fash. Stat. Entry Field.';
                }
                field("Export Field No."; Rec."Export Field No.")
                {
                    ToolTip = 'Specifies the Export Field No.';
                }
                field("Check Dim. Assign. Table"; Rec."Check Dim. Assign. Table")
                {
                    ToolTip = 'use complex assignment with assignment table';
                }
                field("Dim. Assign. Field No."; Rec."Dim. Assign. Field No.")
                {
                    ToolTip = 'field no. in assignment table';
                }
                field("Use Dummy"; Rec."Use Dummy")
                {
                    ToolTip = 'use additional dummy element in buffer and levels';
                }
                field("Filter Field"; Rec."Filter Field")
                {
                    ToolTip = 'fix filter field for this level';
                }
                field("Filter Value"; Rec."Filter Value")
                {
                    ToolTip = 'fix filter value for this level';
                }
            }
        }
    }

    actions
    {
    }
}


/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407753 "BET FN GLN Participants"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'GLN Participants';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN GLN Participants";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(GLN; Rec.GLN)
                {
                    ToolTip = 'Specifies the GLN.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source No. 2"; Rec."Source No. 2")
                {
                    ToolTip = 'Specifies the Source No. 2.';
                }
                field("Source Name"; Rec."Source Name")
                {
                    ToolTip = 'Specifies the Source Name.';
                }
                field("Source Name 2"; Rec."Source Name 2")
                {
                    ToolTip = 'Specifies the Source Name 2.';
                }
                field("Attached to Company"; Rec."Attached to Company")
                {
                    ToolTip = 'Specifies the Attached Company.';
                }
                field("Blocked For Export"; Rec."Blocked For Export")
                {
                    ToolTip = 'Specifies if the GLN is blocked for the document export.';
                }
                field("Parameter 1"; Rec."Parameter 1")
                {
                    ToolTip = 'Specifies the Parameter 1.';
                }
                field("Parameter 2"; Rec."Parameter 2")
                {
                    ToolTip = 'Specifies the Parameter 2.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
    }
}
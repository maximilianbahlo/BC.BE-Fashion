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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(GLN; Rec.GLN)
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37690 Pending - replaced by "Source Type Enum"';
                    ObsoleteTag = '25.5';
                    Visible = false;
                }
                field("Source Type Enum"; Rec."SourceType")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source No. 2"; Rec."Source No. 2")
                {
                }
                field("Source Name"; Rec."Source Name")
                {
                }
                field("Source Name 2"; Rec."Source Name 2")
                {
                }
                field("Attached to Company"; Rec."Attached to Company")
                {
                }
                field("Blocked For Export"; Rec."Blocked For Export")
                {
                }
                field("Parameter 1"; Rec."Parameter 1")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37238 - no usage outside the corresponding table and page';
                    ObsoleteTag = '25.5';
                    Visible = false;
                }
                field("Parameter 2"; Rec."Parameter 2")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37238 - no usage outside the corresponding table and page';
                    ObsoleteTag = '25.5';
                    Visible = false;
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
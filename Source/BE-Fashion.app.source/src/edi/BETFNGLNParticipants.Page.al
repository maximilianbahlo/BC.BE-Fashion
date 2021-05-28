#if ONPREM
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
        area(content)
        {
            repeater(Group)
            {
                field(GLN; Rec.GLN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source No. 2"; Rec."Source No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No. 2.';
                }
                field("Source Name"; Rec."Source Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Name.';
                }
                field("Source Name 2"; Rec."Source Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Name 2.';
                }
                field("Attached to Company"; Rec."Attached to Company")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Attached Company.';
                }
                field("Blocked For Export"; Rec."Blocked For Export")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the GLN is blocked for the document export.';
                }
                field("Parameter 1"; Rec."Parameter 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parameter 1.';
                }
                field("Parameter 2"; Rec."Parameter 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Parameter 2.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}
#endif
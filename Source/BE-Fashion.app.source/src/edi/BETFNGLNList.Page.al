/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407752 "BET FN GLN List"
{
    ApplicationArea = All;
    Caption = 'GLNs';
    PageType = List;
    SourceTable = "BET FN GLN";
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
                field("No. of GLN Participants"; Rec."No. of GLN Participants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of GLN Participants.';
                }
                field("Alt. Export Az Strg. Container"; Rec."Alt. Export Az Strg. Container")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an alternative azure blob storage container should be used for this GLN.';
                    Visible = false;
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
        area(navigation)
        {
            action("GLN Participants")
            {
                ApplicationArea = All;
                Caption = 'GLN Participants';
                Tooltip = 'GLN Participants';
                Image = Allocate;
                RunObject = Page "BET FN GLN Participants";
                RunPageLink = GLN = field(GLN);
                RunPageView = sorting(GLN, "Line No.");
            }
        }
        area(Promoted)
        {
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref("GLN Participants_Promoted"; "GLN Participants")
                {
                }
            }
        }
    }
}
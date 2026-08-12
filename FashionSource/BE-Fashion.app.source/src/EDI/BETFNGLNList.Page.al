/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407752 "BET FN GLN List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'GLNs';
    PageType = List;
    SourceTable = "BET FN GLN";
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
                field("No. of GLN Participants"; Rec."No. of GLN Participants")
                {
                }
                field("Alt. Export Az Strg. Container"; Rec."Alt. Export Az Strg. Container")
                {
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
        area(Navigation)
        {
            action("GLN Participants")
            {
                Caption = 'GLN Participants';
                ToolTip = 'GLN Participants';
                Image = Allocate;
                RunObject = page "BET FN GLN Participants";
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
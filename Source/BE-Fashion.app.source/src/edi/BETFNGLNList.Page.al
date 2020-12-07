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
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(GLN; GLN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN.';
                }
                field("No. of GLN Participants"; "No. of GLN Participants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of GLN Participants.';
                }
                field("Alternative Export Path"; "Alternative Export Path")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Alternative Export Path.';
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = "Report";
                RunObject = Page "BET FN GLN Participants";
                RunPageLink = GLN = FIELD(GLN);
                RunPageView = SORTING(GLN, "Line No.");
            }
        }
    }
}


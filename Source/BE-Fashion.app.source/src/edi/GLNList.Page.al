page 5407752 "GLN List"
{
    Caption = 'GLNs';
    PageType = List;
    SourceTable = GLN;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(GLN; GLN)
                {
                }
                field("No. of GLN Participants"; "No. of GLN Participants")
                {
                }
                field("Alternative Export Path"; "Alternative Export Path")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            action("GLN Participants")
            {
                Caption = 'GLN Participants';
                Image = Allocate;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Page "GLN Participants";
                RunPageLink = GLN = FIELD(GLN);
                RunPageView = SORTING(GLN, "Line No.");
            }
        }
    }
}


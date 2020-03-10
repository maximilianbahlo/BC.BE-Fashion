page 5232675 "Quality Check Type Criterias"
{
    AutoSplitKey = true;
    Caption = 'Quality Check Type Criterias';
    PageType = List;
    SourceTable = "Quality Check Type Criteria";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Quality Check Type"; "Quality Check Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Quality Check Criteria"; "Quality Check Criteria")
                {
                }
                field("Quality Check Criteria Desc."; "Quality Check Criteria Desc.")
                {
                }
                field(Sequence; Sequence)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079203; Links)
            {
            }
            systempart(Control5079202; Notes)
            {
            }
        }
    }

    actions
    {
    }
}


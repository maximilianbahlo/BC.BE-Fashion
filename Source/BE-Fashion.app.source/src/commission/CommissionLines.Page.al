page 5079326 "Commission Lines"
{
    Caption = 'Commission Lines';
    PageType = List;
    SourceTable = "Commission Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Commission Code"; "Commission Code")
                {
                    Editable = false;
                }
                field("Minimum Amount (Document)"; "Minimum Amount (Document)")
                {
                }
                field("Maximum Line Discount %"; "Maximum Line Discount %")
                {
                }
                field("Commission %"; "Commission %")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
            }
        }
    }

    actions
    {
    }
}


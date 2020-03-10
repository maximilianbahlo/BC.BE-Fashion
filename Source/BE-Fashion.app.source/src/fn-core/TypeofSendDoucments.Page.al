page 5232690 "Type of Send Doucments"
{
    Caption = 'Type of Send Doucments';
    PageType = List;
    SourceTable = "Type of Send Document";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Type; Type)
                {
                }
                field("In Package"; "In Package")
                {
                }
                field(Letter; Letter)
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field(EDI; EDI)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = true;
            }
            systempart(Control5079207; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


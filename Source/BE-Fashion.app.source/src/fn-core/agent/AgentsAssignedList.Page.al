page 5232633 "Agents Assigned List"
{
    Caption = 'Agents Assigned';
    PageType = List;
    SourceTable = "Agents Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Main Agent No."; "Main Agent No.")
                {
                    Editable = false;
                }
                field("Sub Agent No."; "Sub Agent No.")
                {
                }
                field("Name (Sub Agent)"; "Name (Sub Agent)")
                {
                }
                field("Commission Code (Sub Agent)"; "Commission Code (Sub Agent)")
                {
                }
                field("Commission % (Sub Agent)"; "Commission % (Sub Agent)")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
            }
        }
    }

    actions
    {
    }
}


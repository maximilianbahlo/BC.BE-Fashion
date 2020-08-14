page 5232633 "Agents Assigned List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Sub Agent No."; "Sub Agent No.")
                {
                    ApplicationArea = All;
                }
                field("Name (Sub Agent)"; "Name (Sub Agent)")
                {
                    ApplicationArea = All;
                }
                field("Commission Code (Sub Agent)"; "Commission Code (Sub Agent)")
                {
                    ApplicationArea = All;
                }
                field("Commission % (Sub Agent)"; "Commission % (Sub Agent)")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}


page 5079327 "Commission Calculation List"
{
    Caption = 'Commission Calcualtion List';
    CardPageID = "Commission Calculation";
    Editable = false;
    PageType = List;
    SourceTable = "Commission Calculation Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
                {
                }
                field("Agent No."; "Agent No.")
                {
                }
                field(Status; Status)
                {
                }
                field("Applies to Document Type"; "Applies to Document Type")
                {
                }
                field("Agent Name"; "Agent Name")
                {
                }
                field("Currency Code (Agent)"; "Currency Code (Agent)")
                {
                }
                field("Calculation Period"; "Calculation Period")
                {
                    Editable = false;
                }
                field("Calculated Automatically"; "Calculated Automatically")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079211; Links)
            {
                Visible = false;
            }
            systempart(Control5079208; Notes)
            {
            }
        }
    }

    actions
    {
    }
}


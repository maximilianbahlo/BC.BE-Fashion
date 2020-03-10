page 5079361 "Fashion Default Dimensions"
{
    Caption = 'Fashion Default Dimensions';
    PageType = List;
    SourceTable = "Fashion Default Dimension";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Table ID"; "Table ID")
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                    Visible = false;
                }
                field("Dimension Code"; "Dimension Code")
                {
                }
                field("Dimension Name"; "Dimension Name")
                {
                }
                field("Value Posting"; "Value Posting")
                {
                }
                field("Dimension Value Code"; "Dimension Value Code")
                {
                }
                field("Table Name"; "Table Name")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}


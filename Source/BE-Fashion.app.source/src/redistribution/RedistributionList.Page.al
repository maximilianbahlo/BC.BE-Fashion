page 5079276 "Redistribution List"
{
    Caption = 'Redistribution List';
    CardPageID = "Redistribution Document";
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    SourceTable = "Redistribution Document";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Redistribution Date"; "Redistribution Date")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


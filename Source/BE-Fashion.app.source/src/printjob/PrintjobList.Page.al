page 5079320 "Printjob List"
{
    Caption = 'Printjob List';
    CardPageID = Printjob;
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    SourceTable = Printjob;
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
                field("Document Type"; "Document Type")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                }
                field(Status; Status)
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Printers; Printers)
                {
                }
                field("Label Type"; "Label Type")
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


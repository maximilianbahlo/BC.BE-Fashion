page 5138701 "Admeasurement Template List"
{
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt

    Caption = 'Admeasurement Template View';
    CardPageID = "Admeasurement Template";
    Editable = false;
    PageType = List;
    SourceTable = "Admeasurement Template";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Template Name"; "Template Name")
                {
                }
                field(Description; Description)
                {
                }
                field("Gradin Size Run"; "Gradin Size Run")
                {
                }
                field("Gradin Reference Size"; "Gradin Reference Size")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079200; "Fashion Doc. Preview Part")
            {
                SubPageLink = "Source Table" = CONST(5138697),
                              "Source Field 1" = FIELD("Template Name"),
                              "Default Picture" = CONST(true);
                SubPageView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    actions
    {
    }
}


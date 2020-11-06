/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138701 "Admeasurement Template List"
{
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt

    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Name.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Gradin Size Run"; "Gradin Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size Run.';
                }
                field("Gradin Reference Size"; "Gradin Reference Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Reference Size.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079200; "Fashion Doc. Preview Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = CONST(5138697),
                              "Source Field 1" = FIELD("Template Name"),
                              "Default Picture" = CONST(true);
                SubPageView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}


page 5407731 "Multipicking Colours"
{
    // beterna KWE 25.04.19 - Code-Isolierung: RGB Value - OnAssistEdit entfernt

    Caption = 'Multipicking Colours';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "Multipicking Colour";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Sequence; Sequence)
                {
                    Visible = false;
                }
                field(Picture; Picture)
                {
                }
                field("RGB Value"; "RGB Value")
                {
                }
                field("RGB Value (Red)"; "RGB Value (Red)")
                {
                }
                field("RGB Value (Green)"; "RGB Value (Green)")
                {
                }
                field("RGB Value (Blue)"; "RGB Value (Blue)")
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

    [Scope('OnPrem')]
    procedure SetSelection(var MultipickingColour_PT: Record "Multipicking Colour")
    begin
        CurrPage.SetSelectionFilter(MultipickingColour_PT);
    end;
}


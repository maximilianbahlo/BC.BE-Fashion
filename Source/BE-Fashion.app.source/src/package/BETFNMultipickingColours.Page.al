/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5407731 "BET FN Multipicking Colours"
{
    // beterna KWE 25.04.19 - Code-Isolierung: RGB Value - OnAssistEdit entfernt

    ApplicationArea = All;
    Caption = 'Multipicking Colours';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Multipicking Colour";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Sequence; Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                    Visible = false;
                }
                field(Picture; Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("RGB Value"; "RGB Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value.';
                }
                field("RGB Value (Red)"; "RGB Value (Red)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Red).';
                }
                field("RGB Value (Green)"; "RGB Value (Green)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Green).';
                }
                field("RGB Value (Blue)"; "RGB Value (Blue)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Blue).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }

    [Scope('OnPrem')]
    procedure SetSelection(var MultipickingColour_PT: Record "BET FN Multipicking Colour")
    begin
        CurrPage.SetSelectionFilter(MultipickingColour_PT);
    end;
}


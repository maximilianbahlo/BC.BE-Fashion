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
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                    Visible = false;
                }
                field(Picture; Rec."Picture Media")
                {
                    ToolTip = 'Specifies the Picture.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ToolTip = 'Specifies the RGB-Value.';
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                    ToolTip = 'Specifies the RGB-Value (Red).';
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                    ToolTip = 'Specifies the RGB-Value (Green).';
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                    ToolTip = 'Specifies the RGB-Value (Blue).';
                }
            }
        }
        area(FactBoxes)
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

    procedure SetSelection(var MultipickingColour_PT: Record "BET FN Multipicking Colour")
    begin
        CurrPage.SetSelectionFilter(MultipickingColour_PT);
    end;
}


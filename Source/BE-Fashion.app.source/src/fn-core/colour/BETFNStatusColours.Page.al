/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138731 "BET FN Status Colours"
{
    // beterna KWE 25.04.19 - Code-Isolierung: RGB Value - OnAssistEdit entfernt

    ApplicationArea = All;
    Caption = 'Status Colours';
    DataCaptionFields = Status;
    PageType = List;
    SourceTable = "BET FN Status Colours";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field(Picture; Rec.Picture)
                {
                    ToolTip = 'Specifies the Picture.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#20573 - Pending removal - field will be replaced with field Picture (Media).';
                    ObsoleteTag = '22.0';
                }
                field("Picture (Media)"; Rec."Picture (Media)")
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
            part(BETFNStatusColoursPicPart; "BET FN Status Colours Pic Part")
            {
                SubPageLink = Status = field(Status);
            }
        }
    }

    actions
    {
    }
}


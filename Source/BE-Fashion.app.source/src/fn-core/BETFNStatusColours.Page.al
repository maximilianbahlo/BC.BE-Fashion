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
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#20573 - Pending removal - field will be replaced with field Picture (Media).';
                    ObsoleteTag = '22.0';
                }
                field("Picture (Media)"; Rec."Picture (Media)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value.';
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Red).';
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Green).';
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Blue).';
                }
            }
        }

        area(factboxes)
        {
            part(BETFNStatusColoursPicPart; "BET FN Status Colours Pic Part")
            {
                ApplicationArea = All;
                SubPageLink = Status = FIELD(Status);
            }
        }
    }

    actions
    {
    }
}


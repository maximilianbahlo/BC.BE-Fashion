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
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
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
    }

    actions
    {
    }
}


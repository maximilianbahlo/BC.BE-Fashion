page 5138731 "Status Colours"
{
    // beterna KWE 25.04.19 - Code-Isolierung: RGB Value - OnAssistEdit entfernt

    Caption = 'Status Colours';
    DataCaptionFields = Status;
    PageType = List;
    SourceTable = "Status Colours";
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
    }

    actions
    {
    }
}


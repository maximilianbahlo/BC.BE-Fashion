/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138731 "BET FN Status Colours"
{
    AccessByPermission = tabledata "BET FN Status Colours" = R;
    ApplicationArea = All;
    Caption = 'Status Colours';
    DataCaptionFields = Status;
    PageType = List;
    SourceTable = "BET FN Status Colours";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Status; Rec.Status)
                {
                }
                field("Picture (Media)"; Rec."Picture (Media)")
                {
                }
                field("RGB Value"; Rec."RGB Value")
                {
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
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


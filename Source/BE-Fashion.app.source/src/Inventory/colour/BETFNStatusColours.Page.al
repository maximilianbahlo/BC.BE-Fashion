/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138731 "BET FN Status Colours"
{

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
#pragma warning disable AW0009
                field(Picture; Rec.Picture)
#pragma warning restore AW0009
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#20573 - Pending removal - field will be replaced with field Picture (Media).';
                    ObsoleteTag = '22.0';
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


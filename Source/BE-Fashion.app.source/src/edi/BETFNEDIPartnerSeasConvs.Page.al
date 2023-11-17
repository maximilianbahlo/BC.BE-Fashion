/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407774 "BET FN EDI Partner Seas Convs"
{
    // BEDAV BL 10.03.2016 : erstellt
    // BEDAV BL 05.04.2016 : Color Cylce entfernt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Partner Season Conversions';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Partner Season Conv";

    layout
    {
        area(Content)
        {
            repeater(Control5079201)
            {
                ShowCaption = false;
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("Season Code (int.)"; Rec."Season Code (int.)")
                {
                    ToolTip = 'Specifies the Season Code (internal).';
                }
                field("EDI Partner Season Code"; Rec."EDI Partner Season Code")
                {
                    ToolTip = 'Specifies the EDI Partner Season Code.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079203; Notes)
            {
                Visible = false;
            }
            systempart(Control5079202; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407775 "BET FN EDI Ptnr Prod Gr Convs"
{
    // BEDAV BL 10.03.2016 : erstellt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Product Group Conversions';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Ptnr Prod Gr Conv";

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
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ToolTip = 'Specifies the Allocation Type.';
                }
                field("Allocation No."; Rec."Allocation No.")
                {
                    ToolTip = 'Specifies the Allocation No.';
                }
                field("EDI Partner Product Group"; Rec."EDI Partner Product Group")
                {
                    ToolTip = 'Specifies the EDI Partner Product Group.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079202; Notes)
            {
                Visible = false;
            }
            systempart(Control5079203; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}
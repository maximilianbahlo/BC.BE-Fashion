/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407775 "BET FN EDI Ptnr Prod Gr Convs"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'EDI Product Group Conversions';
    DelayedInsert = true;
    PageType = List;
#pragma warning disable AL0432
    SourceTable = "BET FN EDI Ptnr Prod Gr Conv";
#pragma warning restore AL0432
    Extensible = true;
    ObsoleteReason = 'Page is obsolete as Source Table is obsolete.';
    ObsoleteState = Pending;
    ObsoleteTag = '26.0';

    layout
    {
        area(Content)
        {
            repeater(Control5079201)
            {
                ShowCaption = false;
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                }
                field("Allocation No."; Rec."Allocation No.")
                {
                }
                field("EDI Partner Product Group"; Rec."EDI Partner Product Group")
                {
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
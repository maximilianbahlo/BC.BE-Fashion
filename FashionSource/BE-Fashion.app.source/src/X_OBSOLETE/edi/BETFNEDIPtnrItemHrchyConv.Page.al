/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407773 "BET FN EDI Ptnr ItemHrchy Conv"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'EDI Partner Item Hierarchy Conversions';
    DelayedInsert = true;
    PageType = List;
#pragma warning disable AL0432
    SourceTable = "BET FN EDI Ptnr ItemHrchy Conv";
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
                field("EDI Partner Waregroup"; Rec."EDI Partner Waregroup")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079207; Notes)
            {
                Visible = false;
            }
            systempart(Control5079206; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}
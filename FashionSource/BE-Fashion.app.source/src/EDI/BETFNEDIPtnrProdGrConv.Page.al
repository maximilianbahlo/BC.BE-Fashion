/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407814 "BET FN EDI Ptnr ProdGrConv"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Product Group Conversions';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Ptnr ProdGrConv";
    Extensible = true;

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
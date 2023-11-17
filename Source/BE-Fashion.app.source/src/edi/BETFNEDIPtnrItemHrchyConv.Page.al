/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407773 "BET FN EDI Ptnr ItemHrchy Conv"
{
    // BEDAV BL 10.03.2016 : erstellt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Partner Item Hierarchy Conversions';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN EDI Ptnr ItemHrchy Conv";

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
                field("EDI Partner Waregroup"; Rec."EDI Partner Waregroup")
                {
                    ToolTip = 'Specifies the EDI Partner Waregroup.';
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
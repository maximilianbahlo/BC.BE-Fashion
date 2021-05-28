#if ONPREM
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
        area(content)
        {
            repeater(Control5079201)
            {
                ShowCaption = false;
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                }
                field("Allocation No."; Rec."Allocation No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation No.';
                }
                field("EDI Partner Waregroup"; Rec."EDI Partner Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Waregroup.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079206; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }
}
#endif
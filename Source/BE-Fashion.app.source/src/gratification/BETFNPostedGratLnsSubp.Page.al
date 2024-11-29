/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5232701 "BET FN Posted Grat Lns Subp"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Lines';
    DataCaptionFields = "Document No.";
    PageType = ListPart;
    SourceTable = "BET FN Posted Gratification Ln";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    Visible = false;
                }
                field("Contact No."; Rec."Contact No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(City; Rec.City)
                {
                    Visible = false;
                }
                field("No. Entries"; Rec."No. Entries")
                {
                    BlankZero = true;
                }
                field("Sales (LCY)"; Rec."Sales (LCY)")
                {
                }
                field("Gratification %"; Rec."Gratification %")
                {
                    BlankZero = true;
                }
                field("Gratification Amount (LCY)"; Rec."Gratification Amount (LCY)")
                {
                    BlankZero = true;
                }
                field("Calculated Gratification %"; Rec."Calculated Gratification %")
                {
                }
                field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                {
                }
            }
        }
    }

    actions
    {
    }
}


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
                    ToolTip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ToolTip = 'Specifies the Contact No.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the City.';
                    Visible = false;
                }
                field("No. Entries"; Rec."No. Entries")
                {
                    ToolTip = 'Specifies the No. Entries.';
                    BlankZero = true;
                }
                field("Sales (LCY)"; Rec."Sales (LCY)")
                {
                    ToolTip = 'Specifies the Sales (LCY).';
                }
                field("Gratification %"; Rec."Gratification %")
                {
                    ToolTip = 'Specifies the Gratification %.';
                    BlankZero = true;
                }
                field("Gratification Amount (LCY)"; Rec."Gratification Amount (LCY)")
                {
                    ToolTip = 'Specifies the Gratification Amount (LCY).';
                    BlankZero = true;
                }
                field("Calculated Gratification %"; Rec."Calculated Gratification %")
                {
                    ToolTip = 'Specifies the Calculated Gratification %.';
                }
                field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                {
                    ToolTip = 'Specifies the Calculated Grat. Amount (LCY).';
                }
            }
        }
    }

    actions
    {
    }
}


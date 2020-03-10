page 5232701 "Pstd Gratific. Lines Subform"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Lines';
    DataCaptionFields = "Document No.";
    PageType = ListPart;
    SourceTable = "Posted Gratification Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    Visible = false;
                }
                field("Contact No."; "Contact No.")
                {
                }
                field(Name; Name)
                {
                }
                field(City; City)
                {
                    Visible = false;
                }
                field("No. Entries"; "No. Entries")
                {
                    BlankZero = true;
                }
                field("Sales (LCY)"; "Sales (LCY)")
                {
                }
                field("Gratification %"; "Gratification %")
                {
                    BlankZero = true;
                }
                field("Gratification Amount (LCY)"; "Gratification Amount (LCY)")
                {
                    BlankZero = true;
                }
                field("Calculated Gratification %"; "Calculated Gratification %")
                {
                }
                field("Calculated Grat. Amount (LCY)"; "Calculated Grat. Amount (LCY)")
                {
                }
            }
        }
    }

    actions
    {
    }
}


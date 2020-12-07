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

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Contact No."; "Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact No.';
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field(City; City)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the City.';
                    Visible = false;
                }
                field("No. Entries"; "No. Entries")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. Entries.';
                    BlankZero = true;
                }
                field("Sales (LCY)"; "Sales (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (LCY).';
                }
                field("Gratification %"; "Gratification %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification %.';
                    BlankZero = true;
                }
                field("Gratification Amount (LCY)"; "Gratification Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification Amount (LCY).';
                    BlankZero = true;
                }
                field("Calculated Gratification %"; "Calculated Gratification %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculated Gratification %.';
                }
                field("Calculated Grat. Amount (LCY)"; "Calculated Grat. Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculated Grat. Amount (LCY).';
                }
            }
        }
    }

    actions
    {
    }
}


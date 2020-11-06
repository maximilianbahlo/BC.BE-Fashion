/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5232703 "Posted Gratification List"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    ApplicationArea = All;
    Caption = 'Posted Gratification List';
    CardPageID = "Posted Gratification Document";
    DataCaptionFields = "No.", Description;
    Editable = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Posted Gratification Header";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Calculated Grat. Amount (LCY)"; "Calculated Grat. Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculated Grat. Amount (LCY).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5232703 "BET FN Posted Gratification Lt"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    ApplicationArea = All;
    Caption = 'Posted Gratifications';
    CardPageID = "BET FN Posted Grat Doc";
    DataCaptionFields = "No.", Description;
    Editable = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Posted Grat Hdr";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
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


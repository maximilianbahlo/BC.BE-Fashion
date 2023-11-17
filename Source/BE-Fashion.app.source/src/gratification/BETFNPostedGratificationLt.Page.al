/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5232703 "BET FN Posted Gratification Lt"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    ApplicationArea = All;
    Caption = 'Posted Gratifications';
    CardPageId = "BET FN Posted Grat Doc";
    DataCaptionFields = "No.", Description;
    Editable = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Posted Grat Hdr";
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                {
                    ToolTip = 'Specifies the Calculated Grat. Amount (LCY).';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}


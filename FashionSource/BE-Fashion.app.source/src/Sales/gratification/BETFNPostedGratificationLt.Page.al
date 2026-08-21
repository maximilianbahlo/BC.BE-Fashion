/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5232703 "BET FN Posted Gratification Lt"
{
    AccessByPermission = tabledata "BET FN Gratification Header" = R;
    ApplicationArea = All;
    Caption = 'Posted Gratifications';
    CardPageId = "BET FN Posted Grat Doc";
    DataCaptionFields = "No.", Description;
    Editable = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Posted Grat Hdr";
    UsageCategory = History;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                {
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


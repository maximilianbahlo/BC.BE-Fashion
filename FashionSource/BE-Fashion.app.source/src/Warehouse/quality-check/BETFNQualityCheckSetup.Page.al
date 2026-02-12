/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232673 "BET FN Quality Check Setup"
{
    ApplicationArea = All;
    Caption = 'Quality Check Setup';
    PageType = Card;
    SourceTable = "BET FN Quality Check Setup";
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Create QS Document by Whs.Rece"; Rec."Create QS Document by Whs.Rece")
                {
                }
                field("Quality Check Document Nos."; Rec."Quality Check Document Nos.")
                {
                }
                field("Quality Check Doc.PostingGroup"; Rec."Quality Check Doc.PostingGroup")
                {
                }
                field("Disable Quality CheckDoc.Appr."; Rec."Disable Quality CheckDoc.Appr.")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079200; Links)
            {
            }
            systempart(Control5079201; Notes)
            {
            }
        }
    }

    actions
    {
    }
}


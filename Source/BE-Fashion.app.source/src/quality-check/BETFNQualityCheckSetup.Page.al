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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Create QS Document by Whs.Rece"; Rec."Create QS Document by Whs.Rece")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Create QS Document by Whs.Rece.';
                }
                field("Quality Check Document Nos."; Rec."Quality Check Document Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Document number-series.';
                }
                field("Quality Check Doc.PostingGroup"; Rec."Quality Check Doc.PostingGroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Doc.PostingGroup.';
                }
                field("Disable Quality CheckDoc.Appr."; Rec."Disable Quality CheckDoc.Appr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Disable Quality CheckDoc.Appr.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}


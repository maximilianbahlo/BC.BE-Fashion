/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232680 "BET FN Quality Check Comments"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    Caption = 'Quality Check Comments';
    SourceTable = "BET FN Quality Check Cmt Ln";

    layout
    {
        area(content)
        {
            repeater(Control5079204)
            {
                ShowCaption = false;
                field(Date; Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079202; Links)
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
        area(creation)
        {
            action(EditText)
            {
                ApplicationArea = All;
                Caption = 'Edit Text';
                Tooltip = 'Edit Text';
                Image = EditLines;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+E';

                trigger OnAction()
                var
                    QualityCheckCommentLine_LT: Record "BET FN Quality Check Cmt Ln";
                begin
                    CurrPage.SaveRecord();
                    if "Line No." = 0 then begin //Page ist noch im Insert-Modus, DS noch nicht gespeichert -> erzwingen
                        Date := Today();
                        CurrPage.Update(true);
                    end;
                    Commit();

                    QualityCheckCommentLine_LT.Reset();
                    QualityCheckCommentLine_LT.SetFilter("No.", GetFilter("No."));
                    QualityCheckCommentLine_LT.SetFilter("Document Line No.", GetFilter("Document Line No."));
                    SalesCommentLineEditor(QualityCheckCommentLine_LT);
                    CurrPage.Update();
                end;
            }
        }
    }
}


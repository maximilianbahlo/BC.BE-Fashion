/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232680 "BET FN Quality Check Comments"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                }
                field(Comment; Rec.Comment)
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
                ShortCutKey = 'Ctrl+E';

                trigger OnAction()
                var
                    QualityCheckCommentLine_LT: Record "BET FN Quality Check Cmt Ln";
                begin
                    CurrPage.SaveRecord();
                    if Rec."Line No." = 0 then begin //Page ist noch im Insert-Modus, DS noch nicht gespeichert -> erzwingen
                        Rec.Date := Today();
                        CurrPage.Update(true);
                    end;
                    Commit();

                    QualityCheckCommentLine_LT.Reset();
                    QualityCheckCommentLine_LT.SetFilter("No.", Rec.GetFilter("No."));
                    QualityCheckCommentLine_LT.SetFilter("Document Line No.", Rec.GetFilter("Document Line No."));
                    Rec.SalesCommentLineEditor(QualityCheckCommentLine_LT);
                    CurrPage.Update();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(EditText_Promoted; EditText)
                {
                }
            }
        }
    }
}


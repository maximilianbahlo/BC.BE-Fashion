page 5232680 "Quality Check Comments"
{
    AutoSplitKey = true;
    Caption = 'Quality Check Comments';
    SourceTable = "Quality Check Comment Line";

    layout
    {
        area(content)
        {
            repeater(Control5079204)
            {
                ShowCaption = false;
                field(Date; Date)
                {
                }
                field(Comment; Comment)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079202; Links)
            {
            }
            systempart(Control5079201; Notes)
            {
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(EditText)
            {
                Caption = 'Edit Text';
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+E';

                trigger OnAction()
                var
                    QualityCheckCommentLine_LT: Record "Quality Check Comment Line";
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


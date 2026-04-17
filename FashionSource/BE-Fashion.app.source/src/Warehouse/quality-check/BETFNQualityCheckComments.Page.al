/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232680 "BET FN Quality Check Comments"
{

    ApplicationArea = All;
    UsageCategory = None;
    AutoSplitKey = true;
    Caption = 'Quality Check Comments';
    SourceTable = "BET FN Quality Check Cmt Ln";
    PageType = List;
    Extensible = true;
    Permissions = tabledata "BET FN Quality Check Cmt Ln" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079204)
            {
                ShowCaption = false;
                field(Date; Rec.Date)
                {
                }
                field(Comment; Rec.Comment)
                {
                }
            }
        }
        area(FactBoxes)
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
        area(Creation)
        {
            action(EditText)
            {
                Caption = 'Edit Text';
                ToolTip = 'Edit Text';
                Image = EditLines;
                ShortcutKey = 'Ctrl+E';

                trigger OnAction()
                var
                    QualityCheckCommentLine_LT: Record "BET FN Quality Check Cmt Ln";
                begin
                    CurrPage.SaveRecord();
                    if Rec."Line No." = 0 then begin //Page ist noch im Insert-Modus, DS noch nicht gespeichert -> erzwingen
                        Rec.Date := Today();
                        CurrPage.Update(true);
                    end;
                    Commit(); // persist the current comment line before opening the text editor

                    QualityCheckCommentLine_LT.Reset();
                    QualityCheckCommentLine_LT.SetFilter("No.", Rec.GetFilter("No."));
                    QualityCheckCommentLine_LT.SetFilter("Document Line No.", Rec.GetFilter("Document Line No."));
                    Rec.SalesCommentLineEditor(QualityCheckCommentLine_LT);
                    CurrPage.Update(false);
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


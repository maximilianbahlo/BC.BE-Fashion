page 5232645 "IC Setup FN"
{
    // BEDAV THK 28.02.17 - "Post Purchase Credit Memo" hinzugefügt

    Caption = 'IC Setup Fashion';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "IC Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Use Fashion IC"; "Use Fashion IC")
                {
                    ToolTip = 'Fashion IC statt Standard-IC für SCM verwenden.';
                }
                field("Post Whse. Receipts"; "Post Whse. Receipts")
                {
                }
                field("Post Purchase Invoice"; "Post Purchase Invoice")
                {
                }
                field("Post Purchase Credit Memo"; "Post Purchase Credit Memo")
                {
                }
                field("Allow SalesInv no prev. Shipm."; "Allow SalesInv no prev. Shipm.")
                {
                }
                field("Allow SalesCM no prev. RetRec"; "Allow SalesCM no prev. RetRec")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Reset();
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}


/// <summary>
/// [intercompany]
/// Modules: 
/// </summary>
page 5232645 "BET FN Intercompany Setup FN"
{
    // BEDAV THK 28.02.17 - "Post Purchase Credit Memo" hinzugefügt

    ApplicationArea = All;
    Caption = 'IC Setup Fashion';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "BET FN Intercompany Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Use Fashion IC"; "Use Fashion IC")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Be-Fashion IC is used instead of default Business Central IC.';
                }
                field("Post Whse. Receipts"; "Post Whse. Receipts")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if warehouse receipts are posted.';
                }
                field("Post Purchase Invoice"; "Post Purchase Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Purchase Invoices are posted.';
                }
                field("Post Purchase Credit Memo"; "Post Purchase Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Purchase Credit Memos will be posted';
                }
                field("Allow SalesInv no prev. Shipm."; "Allow SalesInv no prev. Shipm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Invoices without previous Sales Shipment are allowed.';
                }
                field("Allow SalesCM no prev. RetRec"; "Allow SalesCM no prev. RetRec")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Credit Memos without previous Return Receipts are allowed.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
                ApplicationArea = All;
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


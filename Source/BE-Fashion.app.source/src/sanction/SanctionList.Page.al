page 5407667 "Sanction List"
{
    Caption = 'Sanction List';
    CardPageID = "Sanction Card";
    Editable = false;
    PageType = List;
    SourceTable = "Sanction Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079209)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Order No."; "Order No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Credit Memos")
            {
                Caption = 'Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Purchase Credit Memos";
                RunPageLink = "Document Type" = CONST("Credit Memo"),
                              "Source Type" = CONST(5407665),
                              "Source No." = FIELD("No.");
            }
            action("Posted Purch. Credit Memos")
            {
                Caption = 'Posted Purch. Credit Memos';
                Image = PostedMemo;
                RunObject = Page "Posted Purchase Credit Memos";
                RunPageLink = "Source Type" = CONST(5407665),
                              "Source No." = FIELD("No.");
            }
        }
    }
}


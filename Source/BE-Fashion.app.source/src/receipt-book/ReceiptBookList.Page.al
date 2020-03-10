page 5079394 "Receipt Book List"
{
    // BEDAV FD 17.12.15 Herkunftsbelegnr. (SM)

    Caption = 'Receipt Book List';
    CardPageID = "Receipt Book Card";
    Editable = false;
    PageType = List;
    SourceTable = "Receipt Book";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Receipt Date"; "Receipt Date")
                {
                }
                field("No."; "No.")
                {
                }
                field("Vendor/Customer No."; "Vendor/Customer No.")
                {
                }
                field(Name; Name)
                {
                }
                field("Source Document"; "Source Document")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                }
                field("Qty. Units Of Measure"; "Qty. Units Of Measure")
                {
                }
                field("Units Of Measure"; "Units Of Measure")
                {
                }
                field("Receipt Qty."; "Receipt Qty.")
                {
                }
                field(Description; Description)
                {
                }
                field("Hang/Lie Goods"; "Hang/Lie Goods")
                {
                }
                field(Status; Status)
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field(Comment; Comment)
                {
                }
                field("Package Nos."; "Package Nos.")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                }
                field(Costs; Costs)
                {
                }
                field("Vendor/Customer"; "Vendor/Customer")
                {
                }
            }
        }
        area(factboxes)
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
        area(reporting)
        {
            group("&Print")
            {
                Caption = '&Print';
                action("&Receipt Book")
                {
                    Caption = '&Receipt Book';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        ReceiptBook_GT.Reset();
                        ReceiptBook_GT.SetRange("Receipt Date", "Receipt Date");
                        Report.Run(Report::"Receipt Book", true, false, ReceiptBook_GT);
                    end;
                }
            }
        }
        area(navigation)
        {
            action("Sanction &Lists")
            {
                Caption = 'Sanction &Lists';
                Image = CheckList;
                RunObject = Page "Sanction List";
                RunPageLink = "Source Type" = CONST(5079390),
                              "Source No." = FIELD("No.");
            }
        }
    }

    var
        ReceiptBook_GT: Record "Receipt Book";
}


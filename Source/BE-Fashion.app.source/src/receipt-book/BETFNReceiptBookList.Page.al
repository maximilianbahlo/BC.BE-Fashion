/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079394 "BET FN Receipt Book List"
{
    // BEDAV FD 17.12.15 Herkunftsbelegnr. (SM)

    ApplicationArea = All;
    Caption = 'Receipt Book List';
    CardPageID = "BET FN Receipt Book Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Receipt Book";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Date.';
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Vendor/Customer No."; "Vendor/Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor/Customer No.';
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field("Source Document"; "Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                }
                field("Source Document No."; "Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Qty. Units Of Measure"; "Qty. Units Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Units Of Measure.';
                }
                field("Units Of Measure"; "Units Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Units Of Measure.';
                }
                field("Receipt Qty."; "Receipt Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Qty.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Hang/Lie Goods"; "Hang/Lie Goods")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hang/Lie Goods.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("Package Nos."; "Package Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package number-series.';
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field(Costs; Costs)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Costs.';
                }
                field("Vendor/Customer"; "Vendor/Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor/Customer.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = '&Receipt Book';
                    Tooltip = '&Receipt Book';
                    Image = Print;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        ReceiptBook_GT.Reset();
                        ReceiptBook_GT.SetRange("Receipt Date", "Receipt Date");
                        Report.Run(Report::"BET FN Receipt Book", true, false, ReceiptBook_GT);
                    end;
                }
            }
        }
        area(navigation)
        {
            action("Sanction &Lists")
            {
                ApplicationArea = All;
                Caption = 'Sanction &Lists';
                Tooltip = 'Sanction &Lists';
                Image = CheckList;
                RunObject = Page "BET FN Sanction List";
                RunPageLink = "Source Type" = CONST(5079390),
                              "Source No." = FIELD("No.");
            }
        }
    }

    var
        ReceiptBook_GT: Record "BET FN Receipt Book";
}


/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079394 "BET FN Receipt Book List"
{
    // BEDAV FD 17.12.15 Herkunftsbelegnr. (SM)

    ApplicationArea = All;
    Caption = 'Receipt Books';
    CardPageId = "BET FN Receipt Book Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Receipt Book";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ToolTip = 'Specifies the Receipt Date.';
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Vendor/Customer No."; Rec."Vendor/Customer No.")
                {
                    ToolTip = 'Specifies the Vendor/Customer No.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                }
                field("Source Document"; Rec."Source Document")
                {
                    ToolTip = 'Specifies the Source Document.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ToolTip = 'Specifies the Source Document No.';
                }
                field("Qty. Units Of Measure"; Rec."Qty. Units Of Measure")
                {
                    ToolTip = 'Specifies the Quantity Units Of Measure.';
                }
                field("Units Of Measure"; Rec."Units Of Measure")
                {
                    ToolTip = 'Specifies the Units Of Measure.';
                }
                field("Receipt Qty."; Rec."Receipt Qty.")
                {
                    ToolTip = 'Specifies the Receipt Qty.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Hang/Lie Goods"; Rec."Hang/Lie Goods")
                {
                    ToolTip = 'Specifies the Hang/Lie Goods.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                }
                field("Package Nos."; Rec."Package Nos.")
                {
                    ToolTip = 'Specifies the Package number-series.';
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the End Date.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code.';
                }
                field(Costs; Rec.Costs)
                {
                    ToolTip = 'Specifies the Costs.';
                }
                field("Vendor/Customer"; Rec."Vendor/Customer")
                {
                    ToolTip = 'Specifies the Vendor/Customer.';
                }
            }
        }
        area(FactBoxes)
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
        area(Reporting)
        {
            group("&Print")
            {
                Caption = 'Print';
                action("&Receipt Book")
                {
                    Caption = 'Receipt Book';
                    ToolTip = 'Receipt Book';
                    Image = Print;

                    trigger OnAction()
                    begin
                        ReceiptBook_GT.Reset();
                        ReceiptBook_GT.SetRange("Receipt Date", Rec."Receipt Date");
                        Report.Run(Report::"BET FN Receipt Book", true, false, ReceiptBook_GT);
                    end;
                }
            }
        }
        area(Navigation)
        {
            action("Deficiency &Lists")
            {
                Caption = 'Deficiency Lists';
                ToolTip = 'Deficiency Lists';
                Image = CheckList;
                RunObject = page "BET FN Deficiency List";
                RunPageLink = "Source Type" = const(5079390),
                              "Source No." = field("No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Receipt Book_Promoted"; "&Receipt Book")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;


    var
        ReceiptBook_GT: Record "BET FN Receipt Book";
}


/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079394 "BET FN Receipt Book List"
{

    ApplicationArea = All;
    Caption = 'Receipt Books';
    CardPageId = "BET FN Receipt Book Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Receipt Book";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Receipt Book" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Receipt Date"; Rec."Receipt Date")
                {
                }
                field("No."; Rec."No.")
                {
                }
                field("Vendor/Customer No."; Rec."Vendor/Customer No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Source Document"; Rec."Source Document")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Qty. Units Of Measure"; Rec."Qty. Units Of Measure")
                {
                }
                field("Units Of Measure"; Rec."Units Of Measure")
                {
                }
                field("Receipt Qty."; Rec."Receipt Qty.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Hang/Lie Goods"; Rec."Hang/Lie Goods")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                }
                field(Comment; Rec.Comment)
                {
                }
                field("Package Nos."; Rec."Package Nos.")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                }
                field(Costs; Rec.Costs)
                {
                }
                field("Vendor/Customer"; Rec."Vendor/Customer")
                {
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
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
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


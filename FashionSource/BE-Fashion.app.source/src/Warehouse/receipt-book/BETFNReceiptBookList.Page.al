/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079394 "BET FN Receipt Book List"
{
    AccessByPermission = tabledata "BET FN Receipt Book" = r;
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
                field("No."; Rec."No.")
                {
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Vendor/Customer"; Rec."Vendor/Customer")
                {
                }
                field("Vendor/Customer No."; Rec."Vendor/Customer No.")
                {
                }
                field("Vendor/Customer Name"; Rec."Vendor/Customer Name")
                {
                }
                field(Name; Rec.Name)
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37887 Pending removal - Replace by field "Vendor/Customer Name" (will be removed in [30])';
                    ObsoleteTag = '28.2';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Source Document"; Rec."Source Document")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Units Of Measure"; Rec."Units Of Measure")
                {
                }
                field("Qty. Units Of Measure"; Rec."Qty. Units Of Measure")
                {
                }
                field("Receipt Qty."; Rec."Receipt Qty.")
                {
                }
                field("Hang/Lie Goods"; Rec."Hang/Lie Goods")
                {
                    Visible = false;
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    Visible = false;
                }
                field(Comment; Rec.Comment)
                {
                    Visible = false;
                }
                field("Package Nos."; Rec."Package Nos.")
                {
                }
                field("End Date"; Rec."End Date")
                {
                    Visible = false;
                }
                field(Costs; Rec.Costs)
                {
                    Visible = false;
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
                    ToolTip = 'Prints the receipt books for the day specified in the Receipt Date field.';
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
                ToolTip = 'Shows the List of Deficiency Documents created from the Receipt Book.';
                Image = CheckList;
                RunObject = page "BET FN Deficiency List";
                RunPageLink = "Source Type" = const(5079390),
                              "Source No." = field("No.");
            }

            action("Whse. &Receipts")
            {
                ApplicationArea = Warehouse;
                Caption = 'Whse. Receipt Lines';
                Image = ReceiptLines;
                RunObject = page "Whse. Receipt Lines";
                RunPageLink = "Source No." = field("Source Document No."), "Source Type" = field("Source Type"),
#pragma warning disable AL0603
                            "Source Subtype" = field("Source Subtype");
#pragma warning restore AL0603
                RunPageView = sorting("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                ToolTip = 'View ongoing warehouse receipts for the document, in advanced warehouse configurations.';
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(DeficiencyLists_Promoted; "Deficiency &Lists")
                {
                }
                actionref(WhseRcptLines_Promoted; "Whse. &Receipts")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report';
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


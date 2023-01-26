/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079394 "BET FN Receipt Book List"
{
    // BEDAV FD 17.12.15 Herkunftsbelegnr. (SM)

    ApplicationArea = All;
    Caption = 'Receipt Books';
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
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Date.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Vendor/Customer No."; Rec."Vendor/Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor/Customer No.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field("Source Document"; Rec."Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Qty. Units Of Measure"; Rec."Qty. Units Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Units Of Measure.';
                }
                field("Units Of Measure"; Rec."Units Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Units Of Measure.';
                }
                field("Receipt Qty."; Rec."Receipt Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Qty.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Hang/Lie Goods"; Rec."Hang/Lie Goods")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hang/Lie Goods.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("Package Nos."; Rec."Package Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package number-series.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field(Costs; Rec.Costs)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Costs.';
                }
                field("Vendor/Customer"; Rec."Vendor/Customer")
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

                    trigger OnAction()
                    begin
                        ReceiptBook_GT.Reset();
                        ReceiptBook_GT.SetRange("Receipt Date", Rec."Receipt Date");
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#18560 Pending removal - action will be replaced by new action Deficiency Lists';
                ObsoleteTag = '20.2';
            }
            action("Deficiency &Lists")
            {
                ApplicationArea = All;
                Caption = 'Deficiency &Lists';
                Tooltip = 'Deficiency &Lists';
                Image = CheckList;
                RunObject = Page "BET FN Deficiency List";
                RunPageLink = "Source Type" = CONST(5079390),
                              "Source No." = FIELD("No.");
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
    /// Check if BE-Fashion is licensed.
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


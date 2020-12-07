/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079393 "BET FN Receipt Book Card"
{
    // BEDAV FD 17.12.15 Mängelliste + Feldeinblendung Herkunftsbeleg + WE errichten (SM)

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Receipt Book Card';
    PageType = Card;
    SourceTable = "BET FN Receipt Book";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Receipt Date"; "Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Date.';
                }
                field("Vendor/Customer"; "Vendor/Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor/Customer.';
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
                    Editable = false;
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
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Units Of Measure"; "Units Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Units Of Measure.';
                }
                field("Qty. Units Of Measure"; "Qty. Units Of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Units Of Measure.';
                }
                field("Hang/Lie Goods"; "Hang/Lie Goods")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Hang/Lie Goods.';
                }
                field(Costs; Costs)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Costs.';
                }
                field("Package Nos."; "Package Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package number-series.';
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field(Time; Time)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Time.';
                }
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Receipt Qty."; "Receipt Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receipt Qty.';
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
            }
            group(Comments)
            {
                Caption = 'Comments';
                field("Purchaser Code"; "Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("<Comment_>"; Comment)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Comment.';
                }
                field("<Package Nos._>"; "Package Nos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package number-series.';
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
        area(processing)
        {
            group("F&unction")
            {
                Caption = 'F&unction';
                action("&Wareneingang errichten")
                {
                    ApplicationArea = All;
                    Caption = '&Wareneingang errichten';
                    Tooltip = '&Wareneingang errichten';
                    Image = NewReceipt;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CreateWhseReceipt(Rec); //BEDAV FD 17.12.15
                    end;
                }
                action("Create &Sanction List")
                {
                    ApplicationArea = All;
                    Caption = 'Create &Sanction List';
                    Tooltip = 'Create &Sanction List';
                    Image = NewToDo;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        SanctionMgt_LC: Codeunit "BET FN Sanction Mgt";
                        CreateSanctionsListsQst: Label 'Do you really want to create sanction lists?';
                    begin
                        if Confirm(CreateSanctionsListsQst, true) then
                            SanctionMgt_LC.CreateSanctionFromReceiptBook(Rec);
                    end;
                }
            }
        }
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

    trigger OnAfterGetRecord()
    begin
        CalcFields(Name);
    end;

    var
        ReceiptBook_GT: Record "BET FN Receipt Book";
}


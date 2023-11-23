/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079393 "BET FN Receipt Book Card"
{
    // BEDAV FD 17.12.15 Mängelliste + Feldeinblendung Herkunftsbeleg + WE errichten (SM)

    UsageCategory = None;
    Caption = 'Receipt Book Card';
    PageType = Card;
    SourceTable = "BET FN Receipt Book";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    ToolTip = 'Specifies the Receipt Date.';
                }
                field("Vendor/Customer"; Rec."Vendor/Customer")
                {
                    ToolTip = 'Specifies the Vendor/Customer.';
                }
                field("Vendor/Customer No."; Rec."Vendor/Customer No.")
                {
                    ToolTip = 'Specifies the Vendor/Customer No.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                    Editable = false;
                }
                field("Source Document"; Rec."Source Document")
                {
                    ToolTip = 'Specifies the Source Document.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ToolTip = 'Specifies the Source Document No.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code.';
                }
                field(LocationCode; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Units Of Measure"; Rec."Units Of Measure")
                {
                    ToolTip = 'Specifies the Units Of Measure.';
                }
                field("Qty. Units Of Measure"; Rec."Qty. Units Of Measure")
                {
                    ToolTip = 'Specifies the Quantity Units Of Measure.';
                }
                field("Hang/Lie Goods"; Rec."Hang/Lie Goods")
                {
                    ToolTip = 'Specifies the Hang/Lie Goods.';
                }
                field(Costs; Rec.Costs)
                {
                    ToolTip = 'Specifies the Costs.';
                }
                field("Package Nos."; Rec."Package Nos.")
                {
                    ToolTip = 'Specifies the Package number-series.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                }
                field(Time; Rec.Time)
                {
                    Caption = 'Time';
                    ToolTip = 'Specifies the Time.';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the User ID.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Receipt Qty."; Rec."Receipt Qty.")
                {
                    ToolTip = 'Specifies the Receipt Qty.';
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the End Date.';
                }
            }
            group(Comments)
            {
                Caption = 'Comments';
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field("<Comment_>"; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
                }
                field("<Package Nos._>"; Rec."Package Nos.")
                {
                    ToolTip = 'Specifies the Package number-series.';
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
        area(Processing)
        {
            group("F&unction")
            {
                Caption = 'Function';
                action("&Wareneingang errichten")
                {
                    Caption = 'Wareneingang errichten';
                    ToolTip = 'Wareneingang errichten';
                    Image = NewReceipt;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22623 Pending removal - action will be replaced by new action Create Whse. Receipt';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    begin
                        Rec.CreateWhseReceipt(Rec); //BEDAV FD 17.12.15
                    end;
                }
                action("Create Whse. Receipt")
                {
                    Caption = 'Create Whse. Receipt';
                    ToolTip = 'Create Whse. Receipt';
                    Image = NewReceipt;

                    trigger OnAction()
                    begin
                        Rec.CreateWhseReceipt(Rec); //BEDAV FD 17.12.15
                    end;
                }
                action("Create &Deficiency List")
                {
                    Caption = 'Create Deficiency List';
                    ToolTip = 'Create Deficiency List';
                    Image = NewToDo;

                    trigger OnAction()
                    var
                        BETFNDeficiencyMgt: Codeunit "BET FN Deficiency Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateDeficiencyListsQst: Label 'Do you really want to create deficiency lists?';
                    begin
                        if ConfirmManagement.GetResponse(CreateDeficiencyListsQst, true) then
                            BETFNDeficiencyMgt.CreateDeficiencyFromReceiptBook(Rec);
                    end;
                }
            }
        }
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
#pragma warning disable AL0432
                actionref("&Wareneingang errichten_Promoted"; "&Wareneingang errichten")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22623 Pending removal - action will be replaced by new action Create Whse. Receipt';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Create Whse. Receipt_Promoted"; "Create Whse. Receipt")
                {
                }
                actionref("Create &Deficiency List_Promoted"; "Create &Deficiency List")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields(Name);
    end;

    var
        ReceiptBook_GT: Record "BET FN Receipt Book";
}


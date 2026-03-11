/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
page 5079393 "BET FN Receipt Book Card"
{

    UsageCategory = None;
    Caption = 'Receipt Book Card';
    PageType = Card;
    SourceTable = "BET FN Receipt Book";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Receipt Book" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                }
                field("Vendor/Customer"; Rec."Vendor/Customer")
                {
                }
                field("Vendor/Customer No."; Rec."Vendor/Customer No.")
                {
                }
                field(Name; Rec.Name)
                {
                    Editable = false;
                }
                field("Source Document"; Rec."Source Document")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                }
                field(LocationCode; Rec."Location Code")
                {
                }
                field("Units Of Measure"; Rec."Units Of Measure")
                {
                }
                field("Qty. Units Of Measure"; Rec."Qty. Units Of Measure")
                {
                }
                field("Hang/Lie Goods"; Rec."Hang/Lie Goods")
                {
                }
                field(Costs; Rec.Costs)
                {
                }
                field("Package Nos."; Rec."Package Nos.")
                {
                }
                field(Comment; Rec.Comment)
                {
                }
                field("Time"; Rec.SystemCreatedAt)
                {
                    Caption = 'Time';
                    ToolTip = 'Specifies the Time.';
                }
                field("User ID"; FNHelperFuncs.GetUserNameFromSecurityId(Rec."SystemCreatedBy"))
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the User ID.';
                }
                field(Status; Rec.Status)
                {
                }
                field("Receipt Qty."; Rec."Receipt Qty.")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
            }
            group(Comments)
            {
                Caption = 'Comments';
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                }
                field("<Comment_>"; Rec.Comment)
                {
                }
                field("<Package Nos._>"; Rec."Package Nos.")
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
        area(Processing)
        {
            group("F&unction")
            {
                Caption = 'Function';

                action("Create Whse. Receipt")
                {
                    Caption = 'Create Whse. Receipt';
                    ToolTip = 'Create Whse. Receipt';
                    Image = NewReceipt;

                    trigger OnAction()
                    begin
                        Rec.CreateWhseReceipt(Rec);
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
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}


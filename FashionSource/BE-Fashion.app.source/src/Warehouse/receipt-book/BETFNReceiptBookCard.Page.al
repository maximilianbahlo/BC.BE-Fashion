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
                field(Description; Rec.Description)
                {
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                    Importance = Promoted;
                }
                field("Time"; Rec.SystemCreatedAt)
                {
                    Caption = 'Time';
                    ToolTip = 'Specifies the time of the receipt.';
                    Editable = false;
                }
                field("User ID"; FNHelperFuncs.GetUserNameFromSecurityId(Rec."SystemCreatedBy"))
                {
                    Caption = 'Created by User';
                    ToolTip = 'Specifies the user who created the receipt.';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Importance = Promoted;
                }
                field("End Date"; Rec."End Date")
                {
                    Editable = false;
                }
            }

            group(Source)
            {
                Caption = 'Source';

                group(ReceiptFrom)
                {
                    ShowCaption = false;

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
                        Editable = false;
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#37887 Pending removal - Replace by field "Vendor/Customer Name" (will be removed in [30])';
                        ObsoleteTag = '28.2';
                    }
                    field("Shipping Agent Code"; Rec."Shipping Agent Code")
                    {
                    }
                }
                group(SourceDoc)
                {
                    ShowCaption = false;

                    field("Source Document"; Rec."Source Document")
                    {
                    }
                    field("Source Document No."; Rec."Source Document No.")
                    {
                    }
                    field(LocationCode; Rec."Location Code")
                    {
                    }
                }
            }

            group(ReceiptDetails)
            {
                Caption = 'Receipt Details';

                field("Hang/Lie Goods"; Rec."Hang/Lie Goods")
                {
                }
                field("Units Of Measure"; Rec."Units Of Measure")
                {
                }
                field("Qty. Units Of Measure"; Rec."Qty. Units Of Measure")
                {
                }
                field(Costs; Rec.Costs)
                {
                }
                field("Receipt Qty."; Rec."Receipt Qty.")
                {
                }
                field("Package Nos."; Rec."Package Nos.")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37887 Pending removal - Double usage (will be removed in [30])';
                    ObsoleteTag = '28.2';
                }
                field(Comment; Rec.Comment)
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37887 Pending removal - Double usage (will be removed in [30])';
                    ObsoleteTag = '28.2';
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
                AccessByPermission = tabledata "BET FN Deficiency Header" = R;
                Caption = 'Deficiency Lists';
                ToolTip = 'Shows the List of Deficiency Documents created from the Receipt Book.';
                Image = CheckList;
                RunObject = page "BET FN Deficiency List";
                RunPageLink = "Source Type" = const(5079390),
                              "Source No." = field("No.");
            }
            action("Whse. &Receipts")
            {
                AccessByPermission = tabledata "Warehouse Receipt Line" = R;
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
            group(Category_New)
            {
                Caption = 'New';

                actionref("Create Whse. Receipt_Promoted"; "Create Whse. Receipt")
                {
                }
                actionref("Create &Deficiency List_Promoted"; "Create &Deficiency List")
                {
                }
            }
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

    trigger OnAfterGetRecord()
    begin

    end;

    var
        ReceiptBook_GT: Record "BET FN Receipt Book";
        FNHelperFuncs: Codeunit "BET FN Helpers General";
}


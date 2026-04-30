/// <summary>
/// [pmde]
/// </summary>
page 5407735 "BET FN Advc Imp Info Buffer"
{
    Caption = 'Expected Whse. Receipts';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Advc Info Buffer MDE";
    SourceTableTemporary = true;
    SourceTableView = sorting("Expected Receipt Date");
    ApplicationArea = All;
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "Purchase Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                Editable = false;
                FreezeColumn = Quantity;
                IndentationColumn = Rec.Identation;
                ShowAsTree = true;
                field(Identation; Rec.Identation)
                {
                    Visible = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    Style = Strong;
                    StyleExpr = true;
                    Visible = false;
                }
                field("Source Type Description Int."; Rec."Source Type Description Int.")
                {
                    Style = Strong;
                    StyleExpr = true;
                    Visible = false;
                }
                field("Source Type Description"; Rec."Source Type Description")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Source No."; Rec."Source No.")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Order No. (First)"; Rec."Order No. (First)")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                    StyleExpr = DateStyleExpr_G;
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                    StyleExpr = DateStyleExpr_G;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    StyleExpr = DateStyleExpr_G;
                }
                field(Quantity; Rec.Quantity)
                {
                    StyleExpr = DateStyleExpr_G;
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Location Name"; Rec."Location Name")
                {
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                }
                field("Target Location Name"; Rec."Target Location Name")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Visible = false;
                }
                field("Main Waregroup Description"; Rec."Main Waregroup Description")
                {
                    Visible = false;
                }
                field(Division; Rec.Division)
                {
                    Visible = false;
                }
                field("Division Description"; Rec."Division Description")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Transport Method"; Rec."Transport Method")
                {
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
                {
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                }
                field("Shipping Agent Description"; Rec."Shipping Agent Description")
                {
                }
                field("Buy-from Country/Region Code"; Rec."Buy-from Country/Region Code")
                {
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                }
                field("Container No."; Rec."Container No.")
                {
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                }
                field(Weight; Rec.Weight)
                {
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
                {
                }
                field("Container Type"; Rec."Container Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
                    ObsoleteTag = '27.4';
                    Visible = false;
                    Enabled = false;
                    Editable = false;
                }
                field("Container Type 2"; Rec."Container Type 2")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Create Whs. Receipt")
                {
                    Caption = 'Create Whse. Receipt';
                    Image = NewReceipt;
                    ToolTip = 'Create a warehouse receipt to start a receive and put-away process according to an advanced warehouse configuration.';

                    trigger OnAction()
                    var
                        BETFNAdviceHeader: Record "BET FN Advice Header";
                        PurchaseHeader: Record "Purchase Header";
                        BETFNAdviceMgt: Codeunit "BET FN Advice Mgt";
                        GetSourceDocInbound: Codeunit "Get Source Doc. Inbound";
                    begin

                        case Rec."Source Type" of
                            Database::"Purchase Header":
                                begin
                                    PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, Rec."Source No.");
                                    GetSourceDocInbound.CreateFromPurchOrder(PurchaseHeader);
                                end;

                            Database::"Purchase Line":
                                begin
                                    PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, Rec."Source No.");
                                    GetSourceDocInbound.CreateFromPurchOrder(PurchaseHeader);
                                end;

                            Database::"BET FN Advice Header":
                                begin
                                    BETFNAdviceHeader.Get(Rec."Source No.");
                                    BETFNAdviceMgt.CreateWhsReceiptFromAdviceOrder(BETFNAdviceHeader, true);
                                end;

                            Database::"BET FN Advice Line":
                                begin
                                    BETFNAdviceHeader.Get(Rec."Source No.");
                                    BETFNAdviceMgt.CreateWhsReceiptFromAdviceOrder(BETFNAdviceHeader, true);
                                end;
                        end;
                    end;
                }
                action("Physical Whse. Receipt")
                {
                    Caption = 'Calculate Expected Whse. Receipts';
                    Image = Calculate;
                    ToolTip = 'Calculate Expected Whse. Receipts.';

                    trigger OnAction()
                    var
                        BETFNAdviceImportInfoMgt: Codeunit "BET FN Advice Import Info Mgt";
                    begin
                        BETFNAdviceImportInfoMgt.CreateAndShowBufferForPurchaseOrdersAndAdvicesReturn(Rec, true);
                    end;
                }
            }
        }
        area(Navigation)
        {
            action("Open Document")
            {
                Caption = 'Open Document';
                Image = View;
                ToolTip = 'Opens the source document.';

                trigger OnAction()
                var
                    BETFNAdviceImportInfoMgt: Codeunit "BET FN Advice Import Info Mgt";
                begin
                    BETFNAdviceImportInfoMgt.OpenDocument(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Open Document_Promoted"; "Open Document")
                {
                }
                actionref("Create Whs. Receipt_Promoted"; "Create Whs. Receipt")
                {
                }
                actionref("Physical Whse. Receipt_Promoted"; "Physical Whse. Receipt")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Expected Receipt Date" < CalcDate(CalcDate_Lbl, WorkDate()) then
            DateStyleExpr_G := Format(PageStyle::Attention)
        else
            DateStyleExpr_G := Format(PageStyle::Favorable);
    end;

    var
        CalcDate_Lbl: Label '<-5d>';
        DateStyleExpr_G: Text;

    /// <summary>
    /// SetRecords.
    /// </summary>
    /// <param name="AdviceInformationBuffer_PTT">Temporary VAR Record "BET FN Advc Info Buffer MDE".</param>
    procedure SetRecords(var AdviceInformationBuffer_PTT: Record "BET FN Advc Info Buffer MDE" temporary)
    begin
        if AdviceInformationBuffer_PTT.FindSet() then
            repeat
                Rec := AdviceInformationBuffer_PTT;
                Rec.Insert();
            until AdviceInformationBuffer_PTT.Next() = 0;
    end;
}


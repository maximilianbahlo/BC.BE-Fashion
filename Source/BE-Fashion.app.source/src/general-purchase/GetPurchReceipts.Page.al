page 5232564 "Get Purch. Receipts"
{
    // Fashion beterna SFI 06.07.18 Permissions TableData Purch. Rcpt. Header=rm

    Caption = 'Get Purch. Receipts';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    Permissions = TableData "Purch. Rcpt. Header" = rm;
    SourceTable = "Purch. Rcpt. Header";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Pick To Invoice"; "Pick To Invoice")
                {
                    Editable = true;
                }
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Order No."; "Order No.")
                {
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    Editable = false;
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                    Editable = false;
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                    Editable = false;
                }
                field("Whse. Receipt No."; "Whse. Receipt No.")
                {
                    Editable = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Currency CodeAttention";
                }
                field("Currency Factor"; "Currency Factor")
                {
                    Editable = false;
                }
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                    Editable = false;
                }
                field("Pay-to Name"; "Pay-to Name")
                {
                    Editable = false;
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    Editable = false;
                }
                field("Order Date"; "Order Date")
                {
                    Editable = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = false;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    Editable = false;
                }
                field("Posting Description"; "Posting Description")
                {
                    Editable = false;
                }
                field("Qty. Rcd. Not Invoiced"; "Qty. Rcd. Not Invoiced")
                {
                }
                field("Quantity in Invoice"; "Quantity in Invoice")
                {
                }
                field("Due Date"; "Due Date")
                {
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Due DateAttention";
                }
                field("Payment Discount %"; "Payment Discount %")
                {
                    Editable = false;
                }
                field("Pmt. Discount Date"; "Pmt. Discount Date")
                {
                    Editable = false;
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Receipt")
            {
                Caption = '&Receipt';
                action(Card)
                {
                    Caption = 'Card';
                    Image = EditLines;
                    RunObject = Page "Posted Purchase Receipt";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'Shift+F7';
                }
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Purchase Receipt Statistics";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'F7';
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Purch. Comment Sheet";
                    RunPageLink = "Document Type" = CONST(Receipt),
                                  "No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            action(Transfer)
            {
                Caption = 'Get Receipts';
                Image = SelectLineToApply;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    TransferPurchReceiptsQst: Label 'Do you really want to transfer marked Purchase Receipt to Invoice? (Purchase Receipt with different currency will be ignored.)', Comment = '%1';
                begin
                    PurchRcptHeader_GTT.Reset();
                    PurchRcptHeader_GTT.SetRange("Pick To Invoice", true);
                    if not PurchRcptHeader_GTT.IsEmpty() then
                        if Confirm(TransferPurchReceiptsQst, false) then
                            CreateInvLines();
                    CurrPage.Close();
                end;
            }
            action("&Navigate")
            {
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Navigate();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrencyCodeOnFormat();
        DueDateOnFormat();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        PurchRcptHeader_GTT.Copy(Rec);
        Found_L := PurchRcptHeader_GTT.Find(Which);
        Rec := PurchRcptHeader_GTT;
        exit(Found_L);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        ModifyTempRecord();
        exit(false);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        PurchRcptHeader_GTT.Copy(Rec);
        ResultSteps_L := PurchRcptHeader_GTT.Next(Steps);
        Rec := PurchRcptHeader_GTT;
        exit(ResultSteps_L);
    end;

    var
        PurchRcptHeader_GTT: Record "Purch. Rcpt. Header" temporary;
        PurchInvHeader_GT: Record "Purchase Header";
        InitialCalled_G: Boolean;
        [InDataSet]
        "Currency CodeAttention": Boolean;
        [InDataSet]
        "Due DateAttention": Boolean;

    [Scope('OnPrem')]
    procedure FillTempRecord(PurchInvHeader_PT: Record "Purchase Header")
    var
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
    begin
        InitialCalled_G := true;
        PurchInvHeader_PT.TestField("Buy-from Vendor No.");
        PurchInvHeader_GT := PurchInvHeader_PT;

        PurchRcptHeader_GTT.Reset();
        PurchRcptHeader_GTT.DeleteAll();

        PurchRcptHeader_LT.Reset();
        if PurchInvHeader_PT."Buy-from Vendor No." = PurchInvHeader_PT."Pay-to Vendor No." then begin
            PurchRcptHeader_LT.SetCurrentKey("Buy-from Vendor No.");
            PurchRcptHeader_LT.SetRange("Buy-from Vendor No.", PurchInvHeader_PT."Buy-from Vendor No.");
        end else begin
            PurchRcptHeader_LT.SetCurrentKey("Pay-to Vendor No.");
            PurchRcptHeader_LT.SetRange("Pay-to Vendor No.", PurchInvHeader_PT."Pay-to Vendor No.");
        end;
        if PurchRcptHeader_LT.Find('-') then begin
            repeat
                PurchRcptLine_LT.Reset();
                PurchRcptLine_LT.SetRange("Document No.", PurchRcptHeader_LT."No.");
                PurchRcptLine_LT.SetFilter("Qty. Rcd. Not Invoiced", '<>%1', 0);
                PurchRcptLine_LT.SetRange("Complete in Invoice", false);
                if not PurchRcptLine_LT.IsEmpty() then
                    if not PurchRcptHeader_GTT.Get(PurchRcptHeader_LT."No.") then begin
                        PurchRcptHeader_GTT.TransferFields(PurchRcptHeader_LT);
                        PurchRcptHeader_GTT.Insert();
                    end;
            until PurchRcptHeader_LT.Next() = 0;
            Commit();
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateInvLines()
    var
        PurchRcptLines_LT: Record "Purch. Rcpt. Line";
        PurchInvLines_LT: Record "Purchase Line";
        PurchGetReceipts_LC: Codeunit "Purch.-Get Receipt";
        Window_L: Dialog;
        Counter_L: Integer;
        Total_L: Integer;
        FirstRcpt_L: Boolean;
        InitErr: Label 'Error during Initialize.';
        GetPurchReceiptsLbl: Label 'Get Purchase Receipts.';
        ContinueQst: Label 'Actual %1 from invoice is different to %1 from purchase receipt. Continue anyway?', Comment = '%1';
    begin
        if not InitialCalled_G then
            Error(InitErr);

        PurchRcptHeader_GTT.Reset();
        PurchRcptHeader_GTT.SetRange("Pick To Invoice", true);
        if PurchRcptHeader_GTT.Find('-') then begin
            Window_L.Open(GetPurchReceiptsLbl + ' ' + '@1@@@@@@@@@@@@@@@');
            Total_L := PurchRcptHeader_GTT.Count();
            FirstRcpt_L := true;
            repeat
                PurchRcptLines_LT.Reset();
                PurchRcptLines_LT.SetRange("Document No.", PurchRcptHeader_GTT."No.");
                PurchRcptLines_LT.SetRange("Pay-to Vendor No.", PurchInvHeader_GT."Pay-to Vendor No.");
                PurchRcptLines_LT.SetFilter("Qty. Rcd. Not Invoiced", '<>0');
                PurchRcptLines_LT.SetRange("Complete in Invoice", false);
                PurchRcptLines_LT.SetRange("Currency Code", PurchInvHeader_GT."Currency Code");
                if PurchRcptLines_LT.FindSet() then begin
                    if FirstRcpt_L then begin
                        if PurchInvHeader_GT."Currency Factor" <> PurchRcptHeader_GTT."Currency Factor" then begin
                            PurchInvLines_LT.Reset();
                            PurchInvLines_LT.SetRange("Document Type", PurchInvHeader_GT."Document Type");
                            PurchInvLines_LT.SetRange("Document No.", PurchInvHeader_GT."No.");
                            PurchInvLines_LT.SetFilter("Receipt No.", '<>%1', '');
                            if PurchInvLines_LT.IsEmpty() then begin
                                PurchInvHeader_GT."Currency Factor" := PurchRcptHeader_GTT."Currency Factor";
                                PurchInvHeader_GT.Modify();
                            end;
                        end;
                        FirstRcpt_L := false;
                    end;

                    if PurchInvHeader_GT."Currency Factor" <> PurchRcptHeader_GTT."Currency Factor" then
                        if not Confirm(StrSubstNo(ContinueQst, PurchRcptHeader_GTT.FieldCaption("Currency Factor")), false) then
                            exit;

                    PurchGetReceipts_LC.SetPurchHeader(PurchInvHeader_GT);
                    PurchGetReceipts_LC.CreateInvLines(PurchRcptLines_LT);
                end;
                Counter_L += 1;
                Window_L.Update(1, Round(Counter_L / Total_L * 10000, 1));
            until PurchRcptHeader_GTT.Next() = 0;
            Window_L.Close();
        end;

        PurchRcptHeader_GTT.Reset();
        PurchRcptHeader_GTT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure ModifyTempRecord()
    begin
        PurchRcptHeader_GTT := Rec;
        PurchRcptHeader_GTT.Modify();
    end;

    local procedure CurrencyCodeOnFormat()
    begin
        if PurchRcptHeader_GTT."Currency Code" <> PurchInvHeader_GT."Currency Code" then
            "Currency CodeAttention" := true;
    end;

    local procedure DueDateOnFormat()
    begin
        if "Due Date" < WorkDate() then
            "Due DateAttention" := true;
    end;
}


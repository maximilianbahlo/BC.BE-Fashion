/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
page 5232564 "BET FN Get Purchase Receipts"
{
    // Fashion beterna SFI 06.07.18 Permissions TableData Purch. Rcpt. Header=rm

    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Pick To Invoice"; Rec."BET FN Pick To Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is selected for the invoice.';
                    Editable = true;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Editable = false;
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                    Editable = false;
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Shipment No.';
                    Editable = false;
                }
                field("Vendor Order No."; Rec."Vendor Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No.';
                    Editable = false;
                }
                field("Whse. Receipt No."; Rec."BET FN Warehouse Receipt No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whse. Receipt No.';
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Currency CodeAttention";
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor.';
                    Editable = false;
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Vendor No.';
                    Editable = false;
                }
                field("Pay-to Name"; Rec."Pay-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Name.';
                    Editable = false;
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                    Editable = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Editable = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    Editable = false;
                }
                field("Posting Description"; Rec."Posting Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Description.';
                    Editable = false;
                }
                field("Qty. Rcd. Not Invoiced"; Rec."BET FN Quantity Rcd Not Invd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity that is received but not invoiced.';
                }
                field("Quantity in Invoice"; Rec."BET FN Quantity In Invoice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is alreade contained in an invoice.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Due Date.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = "Due DateAttention";
                }
                field("Payment Discount %"; Rec."Payment Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Discount %.';
                    Editable = false;
                }
                field("Pmt. Discount Date"; Rec."Pmt. Discount Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pmt. Discount Date.';
                    Editable = false;
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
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
                    ApplicationArea = All;
                    Caption = 'Card';
                    Tooltip = 'Card';
                    Image = EditLines;
                    RunObject = Page "Posted Purchase Receipt";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'Shift+F7';
                }
                action(Statistics)
                {
                    ApplicationArea = All;
                    Caption = 'Statistics';
                    Tooltip = 'Statistics';
                    Image = Statistics;
                    RunObject = Page "Purchase Receipt Statistics";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'F7';
                }
                action("Co&mments")
                {
                    ApplicationArea = All;
                    Caption = 'Co&mments';
                    Tooltip = 'Co&mments';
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
                ApplicationArea = All;
                Caption = 'Get Receipts';
                Tooltip = 'Get Receipts';
                Image = SelectLineToApply;

                trigger OnAction()
                var
                    TransferPurchReceiptsQst: Label 'Do you really want to transfer marked Purchase Receipt to Invoice? (Purchase Receipt with different currency will be ignored.)', Comment = '%1';
                begin
                    TempPurchRcptHeader_GTT.Reset();
                    TempPurchRcptHeader_GTT.SetRange("BET FN Pick To Invoice", true);
                    if not TempPurchRcptHeader_GTT.IsEmpty() then begin
                        if Confirm(TransferPurchReceiptsQst, false) then
                            CreateInvLines();
                    end;
                    CurrPage.Close();
                end;
            }
            action("&Navigate")
            {
                ApplicationArea = All;
                Caption = '&Navigate';
                Tooltip = '&Navigate';
                Image = Navigate;

                trigger OnAction()
                begin
                    Rec.Navigate();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Transfer_Promoted; Transfer)
                {
                }
                actionref("&Navigate_Promoted"; "&Navigate")
                {
                }
                actionref(Statistics_Promoted; Statistics)
                {
                }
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
        TempPurchRcptHeader_GTT.Copy(Rec);
        Found_L := TempPurchRcptHeader_GTT.Find(Which);
        Rec := TempPurchRcptHeader_GTT;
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
        TempPurchRcptHeader_GTT.Copy(Rec);
        ResultSteps_L := TempPurchRcptHeader_GTT.Next(Steps);
        Rec := TempPurchRcptHeader_GTT;
        exit(ResultSteps_L);
    end;

    var
        TempPurchRcptHeader_GTT: Record "Purch. Rcpt. Header" temporary;
        PurchInvHeader_GT: Record "Purchase Header";
        InitialCalled_G: Boolean;
        [InDataSet]
        "Currency CodeAttention": Boolean;
        [InDataSet]
        "Due DateAttention": Boolean;

    procedure FillTempRecord(PurchInvHeader_PT: Record "Purchase Header")
    var
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
    begin
        InitialCalled_G := true;
        PurchInvHeader_PT.TestField("Buy-from Vendor No.");
        PurchInvHeader_GT := PurchInvHeader_PT;

        TempPurchRcptHeader_GTT.Reset();
        TempPurchRcptHeader_GTT.DeleteAll();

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
                PurchRcptLine_LT.SetRange("BET FN Complete In Invoice", false);
                if not PurchRcptLine_LT.IsEmpty() then begin
                    if not TempPurchRcptHeader_GTT.Get(PurchRcptHeader_LT."No.") then begin
                        TempPurchRcptHeader_GTT.TransferFields(PurchRcptHeader_LT);
                        TempPurchRcptHeader_GTT.Insert();
                    end;
                end;
            until PurchRcptHeader_LT.Next() = 0;
            Commit();
        end;
    end;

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

        TempPurchRcptHeader_GTT.Reset();
        TempPurchRcptHeader_GTT.SetRange("BET FN Pick To Invoice", true);
        if TempPurchRcptHeader_GTT.Find('-') then begin
            Window_L.Open(GetPurchReceiptsLbl + ' ' + '@1@@@@@@@@@@@@@@@');
            Total_L := TempPurchRcptHeader_GTT.Count();
            FirstRcpt_L := true;
            repeat
                PurchRcptLines_LT.Reset();
                PurchRcptLines_LT.SetRange("Document No.", TempPurchRcptHeader_GTT."No.");
                PurchRcptLines_LT.SetRange("Pay-to Vendor No.", PurchInvHeader_GT."Pay-to Vendor No.");
                PurchRcptLines_LT.SetFilter("Qty. Rcd. Not Invoiced", '<>0');
                PurchRcptLines_LT.SetRange("BET FN Complete In Invoice", false);
                PurchRcptLines_LT.SetRange("Currency Code", PurchInvHeader_GT."Currency Code");
                if PurchRcptLines_LT.FindSet() then begin
                    if FirstRcpt_L then begin
                        if PurchInvHeader_GT."Currency Factor" <> TempPurchRcptHeader_GTT."Currency Factor" then begin
                            PurchInvLines_LT.Reset();
                            PurchInvLines_LT.SetRange("Document Type", PurchInvHeader_GT."Document Type");
                            PurchInvLines_LT.SetRange("Document No.", PurchInvHeader_GT."No.");
                            PurchInvLines_LT.SetFilter("Receipt No.", '<>%1', '');
                            if PurchInvLines_LT.IsEmpty() then begin
                                PurchInvHeader_GT."Currency Factor" := TempPurchRcptHeader_GTT."Currency Factor";
                                PurchInvHeader_GT.Modify();
                            end;
                        end;
                        FirstRcpt_L := false;
                    end;

                    if PurchInvHeader_GT."Currency Factor" <> TempPurchRcptHeader_GTT."Currency Factor" then begin
                        if not Confirm(StrSubstNo(ContinueQst, TempPurchRcptHeader_GTT.FieldCaption("Currency Factor")), false) then
                            exit;
                    end;

                    PurchGetReceipts_LC.SetPurchHeader(PurchInvHeader_GT);
                    PurchGetReceipts_LC.CreateInvLines(PurchRcptLines_LT);
                end;
                Counter_L += 1;
                Window_L.Update(1, Round(Counter_L / Total_L * 10000, 1));
            until TempPurchRcptHeader_GTT.Next() = 0;
            Window_L.Close();
        end;

        TempPurchRcptHeader_GTT.Reset();
        TempPurchRcptHeader_GTT.DeleteAll();
    end;

    procedure ModifyTempRecord()
    begin
        TempPurchRcptHeader_GTT := Rec;
        TempPurchRcptHeader_GTT.Modify();
    end;

    local procedure CurrencyCodeOnFormat()
    begin
        if TempPurchRcptHeader_GTT."Currency Code" <> PurchInvHeader_GT."Currency Code" then
            "Currency CodeAttention" := true;
    end;

    local procedure DueDateOnFormat()
    begin
        if Rec."Due Date" < WorkDate() then
            "Due DateAttention" := true;
    end;
}


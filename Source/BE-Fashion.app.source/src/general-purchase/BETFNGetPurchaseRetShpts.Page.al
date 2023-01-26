/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
page 5407530 "BET FN Get Purchase Ret Shpts"
{
    // Fashion BEDAV USC 28.01.2015 aus Olymp übernommen

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Get Purch. Return Shipments';
    PageType = List;
    SourceTable = "Return Shipment Header";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control5079223)
            {
                ShowCaption = false;
                field("Pick To Cr. Memo"; Rec."BET FN Pick To Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is selected for the Credit Memo.';
                    Editable = true;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Editable = false;
                }
                field("Return Order No."; Rec."Return Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Order Number.';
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
                field("Vendor Shipment No."; Rec."BET FN Vendor Shipment No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Shipment No.';
                    Editable = false;
                }
                field("Vendor Authorization No."; Rec."Vendor Authorization No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Authorization No.';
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
                    StyleExpr = CurrencyCodeAttention_G;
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
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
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
                    StyleExpr = DueDateAttention_G;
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
                Caption = 'Transfer';
                Tooltip = 'Transfer';
                Image = SelectLineToApply;

                trigger OnAction()
                var
                    TransferReturnShipmentQst: Label 'Do you really want to transfer marked Return Shipments to Cr Memo? (Return Shipments with different currency will be ignored.)';
                begin
                    Rec.Reset();
                    Rec.SetRange("BET FN Pick To Credit Memo", true);
                    if not Rec.IsEmpty() then begin
                        if Confirm(TransferReturnShipmentQst, false) then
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

    var
        PurchCrMemoHeader_GT: Record "Purchase Header";
        InitialCalled_G: Boolean;
        [InDataSet]
        CurrencyCodeAttention_G: Boolean;
        [InDataSet]
        DueDateAttention_G: Boolean;

    procedure FillTempRecord(PurchaseCrMemoHeader_PT: Record "Purchase Header")
    var
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
    begin
        InitialCalled_G := true;
        PurchaseCrMemoHeader_PT.TestField("Buy-from Vendor No.");
        PurchCrMemoHeader_GT := PurchaseCrMemoHeader_PT;

        ReturnShipmentHeader_LT.Reset();
        if PurchaseCrMemoHeader_PT."Buy-from Vendor No." = PurchaseCrMemoHeader_PT."Pay-to Vendor No." then begin
            ReturnShipmentHeader_LT.SetCurrentKey("Buy-from Vendor No.");
            ReturnShipmentHeader_LT.SetRange("Buy-from Vendor No.", PurchaseCrMemoHeader_PT."Buy-from Vendor No.");
        end else begin
            ReturnShipmentHeader_LT.SetCurrentKey("Pay-to Vendor No.");
            ReturnShipmentHeader_LT.SetRange("Pay-to Vendor No.", PurchaseCrMemoHeader_PT."Pay-to Vendor No.");
        end;
        if ReturnShipmentHeader_LT.Find('-') then begin
            repeat
                ReturnShipmentLine_LT.Reset();
                ReturnShipmentLine_LT.SetRange("Document No.", ReturnShipmentHeader_LT."No.");
                ReturnShipmentLine_LT.SetFilter("Return Qty. Shipped Not Invd.", '<>%1', 0);
                ReturnShipmentLine_LT.SetRange("BET FN Complete In Cr Memo", false);
                if not ReturnShipmentLine_LT.IsEmpty() then begin
                    if not Rec.Get(ReturnShipmentHeader_LT."No.") then begin
                        Rec.TransferFields(ReturnShipmentHeader_LT);
                        Rec.Insert();
                    end;
                end;
            until ReturnShipmentHeader_LT.Next() = 0;
            Commit();
        end;
    end;

    procedure CreateInvLines()
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        PurchCrMemoLines_LT: Record "Purchase Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        GetReturnShipments_LC: Codeunit "Purch.-Get Return Shipments";
        FirstRcpt_L: Boolean;
        InitErr: Label 'Error during Initialize.';
        GetPurchReceiptsLbl: Label 'Get Purchase Receipts.';
        ContinueQst: Label 'Actual %1 from Cr.Memo  is different to %1 from return shipment. Continue anyway?', Comment = '%1';
    begin
        if not InitialCalled_G then
            Error(InitErr);

        Rec.Reset();
        Rec.SetRange("BET FN Pick To Credit Memo", true);
        if Rec.Find('-') then begin
            DialogMgt_LC.OpenDialog(Rec.Count(), GetPurchReceiptsLbl);
            FirstRcpt_L := true;
            repeat
                DialogMgt_LC.UpdateDialog(1);

                ReturnShipmentLine_LT.Reset();
                ReturnShipmentLine_LT.SetRange("Document No.", Rec."No.");
                ReturnShipmentLine_LT.SetRange("Pay-to Vendor No.", PurchCrMemoHeader_GT."Pay-to Vendor No.");
                ReturnShipmentLine_LT.SetFilter("Return Qty. Shipped Not Invd.", '<>0');
                ReturnShipmentLine_LT.SetRange("BET FN Complete In Cr Memo", false);
                ReturnShipmentLine_LT.SetRange("Currency Code", PurchCrMemoHeader_GT."Currency Code");
                if ReturnShipmentLine_LT.FindSet() then begin
                    if FirstRcpt_L then begin
                        if PurchCrMemoHeader_GT."Currency Factor" <> Rec."Currency Factor" then begin
                            PurchCrMemoLines_LT.Reset();
                            PurchCrMemoLines_LT.SetRange("Document Type", PurchCrMemoHeader_GT."Document Type");
                            PurchCrMemoLines_LT.SetRange("Document No.", PurchCrMemoHeader_GT."No.");
                            PurchCrMemoLines_LT.SetFilter("Receipt No.", '<>%1', '');
                            if PurchCrMemoLines_LT.IsEmpty() then begin
                                PurchCrMemoHeader_GT."Currency Factor" := Rec."Currency Factor";
                                PurchCrMemoHeader_GT.Modify();
                            end;
                        end;
                        FirstRcpt_L := false;
                    end;

                    if PurchCrMemoHeader_GT."Currency Factor" <> Rec."Currency Factor" then begin
                        if not Confirm(StrSubstNo(ContinueQst, Rec.FieldCaption("Currency Factor")), false) then
                            exit;
                    end;
                    GetReturnShipments_LC.SetPurchHeader(PurchCrMemoHeader_GT);
                    GetReturnShipments_LC.CreateInvLines(ReturnShipmentLine_LT);
                end;
            until Rec.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        Rec.Reset();
        Rec.DeleteAll();
    end;

    local procedure CurrencyCodeOnFormat()
    begin
        CurrencyCodeAttention_G := (Rec."Currency Code" <> PurchCrMemoHeader_GT."Currency Code");
    end;

    local procedure DueDateOnFormat()
    begin
        DueDateAttention_G := (Rec."Due Date" < WorkDate());
    end;
}


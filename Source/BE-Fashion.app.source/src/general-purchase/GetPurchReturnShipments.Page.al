page 5407530 "Get Purch. Return Shipments"
{
    // Fashion BEDAV USC 28.01.2015 aus Olymp übernommen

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
                field("Pick To Cr. Memo"; "Pick To Cr. Memo")
                {
                    Editable = true;
                }
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Return Order No."; "Return Order No.")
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
                field("Vendor Authorization No."; "Vendor Authorization No.")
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
                    StyleExpr = CurrencyCodeAttention_G;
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
                field("Document Date"; "Document Date")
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
                    StyleExpr = DueDateAttention_G;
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
                Caption = 'Transfer';
                Image = SelectLineToApply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    TransferReturnShipmentQst: Label 'Do you really want to transfer marked Return Shipments to Cr Memo? (Return Shipments with different currency will be ignored.)';
                begin
                    Reset();
                    SetRange("Pick To Cr. Memo", true);
                    if not IsEmpty() then
                        if Confirm(TransferReturnShipmentQst, false) then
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

    var
        PurchCrMemoHeader_GT: Record "Purchase Header";
        InitialCalled_G: Boolean;
        [InDataSet]
        CurrencyCodeAttention_G: Boolean;
        [InDataSet]
        DueDateAttention_G: Boolean;

    [Scope('OnPrem')]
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
                ReturnShipmentLine_LT.SetRange("Complete in Cr. Memo", false);
                if not ReturnShipmentLine_LT.IsEmpty() then
                    if not Get(ReturnShipmentHeader_LT."No.") then begin
                        TransferFields(ReturnShipmentHeader_LT);
                        Insert();
                    end;
            until ReturnShipmentHeader_LT.Next() = 0;
            Commit();
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateInvLines()
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        PurchCrMemoLines_LT: Record "Purchase Line";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        GetReturnShipments_LC: Codeunit "Purch.-Get Return Shipments";
        FirstRcpt_L: Boolean;
        InitErr: Label 'Error during Initialize.';
        GetPurchReceiptsLbl: Label 'Get Purchase Receipts.';
        ContinueQst: Label 'Actual %1 from Cr.Memo  is different to %1 from return shipment. Continue anyway?', Comment = '%1';
    begin
        if not InitialCalled_G then
            Error(InitErr);

        Reset();
        SetRange("Pick To Cr. Memo", true);
        if Find('-') then begin
            DialogMgt_LC.OpenDialog(Count(), GetPurchReceiptsLbl);
            FirstRcpt_L := true;
            repeat
                DialogMgt_LC.UpdateDialog(1);

                ReturnShipmentLine_LT.Reset();
                ReturnShipmentLine_LT.SetRange("Document No.", "No.");
                ReturnShipmentLine_LT.SetRange("Pay-to Vendor No.", PurchCrMemoHeader_GT."Pay-to Vendor No.");
                ReturnShipmentLine_LT.SetFilter("Return Qty. Shipped Not Invd.", '<>0');
                ReturnShipmentLine_LT.SetRange("Complete in Cr. Memo", false);
                ReturnShipmentLine_LT.SetRange("Currency Code", PurchCrMemoHeader_GT."Currency Code");
                if ReturnShipmentLine_LT.FindSet() then begin
                    if FirstRcpt_L then begin
                        if PurchCrMemoHeader_GT."Currency Factor" <> "Currency Factor" then begin
                            PurchCrMemoLines_LT.Reset();
                            PurchCrMemoLines_LT.SetRange("Document Type", PurchCrMemoHeader_GT."Document Type");
                            PurchCrMemoLines_LT.SetRange("Document No.", PurchCrMemoHeader_GT."No.");
                            PurchCrMemoLines_LT.SetFilter("Receipt No.", '<>%1', '');
                            if PurchCrMemoLines_LT.IsEmpty() then begin
                                PurchCrMemoHeader_GT."Currency Factor" := "Currency Factor";
                                PurchCrMemoHeader_GT.Modify();
                            end;
                        end;
                        FirstRcpt_L := false;
                    end;

                    if PurchCrMemoHeader_GT."Currency Factor" <> "Currency Factor" then
                        if not Confirm(StrSubstNo(ContinueQst, FieldCaption("Currency Factor")), false) then
                            exit;
                    GetReturnShipments_LC.SetPurchHeader(PurchCrMemoHeader_GT);
                    GetReturnShipments_LC.CreateInvLines(ReturnShipmentLine_LT);
                end;
            until Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        Reset();
        DeleteAll();
    end;

    local procedure CurrencyCodeOnFormat()
    begin
        CurrencyCodeAttention_G := ("Currency Code" <> PurchCrMemoHeader_GT."Currency Code");
    end;

    local procedure DueDateOnFormat()
    begin
        DueDateAttention_G := ("Due Date" < WorkDate());
    end;
}


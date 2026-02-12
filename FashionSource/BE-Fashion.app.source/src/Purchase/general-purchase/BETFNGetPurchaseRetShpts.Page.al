/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
page 5407530 "BET FN Get Purchase Ret Shpts"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Get Purch. Return Shipments';
    PageType = List;
    SourceTable = "Return Shipment Header";
    SourceTableTemporary = true;
    Extensible = true;
    Permissions = tabledata "Purchase Header" = rm,
                      tabledata "Purchase Line" = r,
                      tabledata "Return Shipment Header" = r,
                      tabledata "Return Shipment Line" = r;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Control5079223)
            {
                ShowCaption = false;

                field("Pick To Cr. Memo"; Rec."BET FN Pick To Credit Memo")
                {
                    Editable = true;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Editable = false;
                }
                field("Return Order No."; Rec."Return Order No.")
                {
                    ToolTip = 'Specifies the Return Order Number.';
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                    Editable = false;
                }
                field("Vendor Shipment No."; Rec."BET FN Vendor Shipment No")
                {
                    Editable = false;
                }
                field("Vendor Authorization No."; Rec."Vendor Authorization No.")
                {
                    ToolTip = 'Specifies the Vendor Authorization No.';
                    Editable = false;
                }
                field("Whse. Receipt No."; Rec."BET FN Warehouse Receipt No")
                {
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = CurrencyCodeAttention_G;
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                    ToolTip = 'Specifies the Currency Factor.';
                    Editable = false;
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    ToolTip = 'Specifies the Pay-to Vendor No.';
                    Editable = false;
                }
                field("Pay-to Name"; Rec."Pay-to Name")
                {
                    ToolTip = 'Specifies the Pay-to Name.';
                    Editable = false;
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ToolTip = 'Specifies the Ship-to Code.';
                    Editable = false;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                    Editable = false;
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                    Editable = false;
                }
                field("Posting Description"; Rec."Posting Description")
                {
                    ToolTip = 'Specifies the Posting Description.';
                    Editable = false;
                }
                field("Qty. Rcd. Not Invoiced"; Rec."BET FN Quantity Rcd Not Invd")
                {
                    ObsoleteReason = '#35122 Field will be replaced by "Qty. Rcd. Not Inv".';
                    ObsoleteState = Pending;
                    ObsoleteTag = '25.2';
                    Visible = false;
                }
                field("Quantity in Invoice"; Rec."BET FN Quantity In Invoice")
                {
                    Visible = false;
                    ObsoleteReason = '#35122 Field will be replaced by 5079201; "Quantity In Inv".';
                    ObsoleteState = Pending;
                    ObsoleteTag = '25.2';
                }
                field("Qty. Rcd. Not Inv"; Rec."BET FN Quantity Rcd Not Inv")
                {
                }
                field("Quantity in Inv"; Rec."BET FN Quantity In Inv")
                {
                }
                field("Due Date"; Rec."Due Date")
                {
                    ToolTip = 'Specifies the Due Date.';
                    Editable = false;
                    Style = Attention;
                    StyleExpr = DueDateAttention_G;
                }
                field("Payment Discount %"; Rec."Payment Discount %")
                {
                    ToolTip = 'Specifies the Payment Discount %.';
                    Editable = false;
                }
                field("Pmt. Discount Date"; Rec."Pmt. Discount Date")
                {
                    ToolTip = 'Specifies the Pmt. Discount Date.';
                    Editable = false;
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Receipt")
            {
                Caption = 'Receipt';
                action(Card)
                {
                    Caption = 'Card';
                    ToolTip = 'Card';
                    Image = EditLines;
                    RunObject = page "Posted Purchase Receipt";
                    RunPageLink = "No." = field("No.");
                    ShortcutKey = 'Shift+F7';
                }
                action(Statistics)
                {
                    Caption = 'Statistics';
                    ToolTip = 'Statistics';
                    Image = Statistics;
                    RunObject = page "Purchase Receipt Statistics";
                    RunPageLink = "No." = field("No.");
                    ShortcutKey = 'F7';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39895 Pending removal - In promoted actions moved to "Stats".';
                    ObsoleteTag = '26.5';
                }
                action("Co&mments")
                {
                    Caption = 'Comments';
                    ToolTip = 'Comments';
                    Image = ViewComments;
                    RunObject = page "Purch. Comment Sheet";
                    RunPageLink = "Document Type" = const(Receipt),
                                  "No." = field("No.");
                }
            }
        }
        area(Processing)
        {
            action(Transfer)
            {
                Caption = 'Transfer';
                ToolTip = 'Transfer';
                Image = SelectLineToApply;

                trigger OnAction()
                var
                    ConfirmManagement: Codeunit "Confirm Management";
                    TransferReturnShipmentQst: Label 'Do you really want to transfer marked Return Shipments to Cr Memo? (Return Shipments with different currency will be ignored.)';
                begin
                    Rec.Reset();
                    Rec.SetRange("BET FN Pick To Credit Memo", true);
                    if not Rec.IsEmpty() then
                        if ConfirmManagement.GetResponse(TransferReturnShipmentQst, false) then
                            CreateInvLines();
                    CurrPage.Close();
                end;
            }
            action("&Navigate")
            {
                Caption = 'Navigate';
                ToolTip = 'Navigate';
                Image = Navigate;

                trigger OnAction()
                begin
                    Rec.Navigate();
                end;
            }
            action(Stats)
            {
                Caption = 'Statistics';
                ToolTip = 'Statistics';
                Image = Statistics;
                RunObject = page "Purchase Receipt Statistics";
                RunPageLink = "No." = field("No.");
                ShortcutKey = 'F7';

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
                actionref(Statistics_Promoted; Stats)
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
        CurrencyCodeAttention_G: Boolean;
        DueDateAttention_G: Boolean;
        InitialCalled_G: Boolean;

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
                if not ReturnShipmentLine_LT.IsEmpty() then
                    if not Rec.Get(ReturnShipmentHeader_LT."No.") then begin
                        Rec.TransferFields(ReturnShipmentHeader_LT);
                        Rec.Insert();
                    end;
            until ReturnShipmentHeader_LT.Next() = 0;
            Commit();
        end;
    end;

    procedure CreateInvLines()
    var
        PurchCrMemoLines_LT: Record "Purchase Line";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        GetReturnShipments_LC: Codeunit "Purch.-Get Return Shipments";
        FirstRcpt_L: Boolean;
        ContinueQst: Label 'Actual %1 from Cr.Memo  is different to %1 from return shipment. Continue anyway?', Comment = '%1';
        GetPurchReceiptsLbl: Label 'Get Purchase Receipts.';
        InitErr: Label 'Error during Initialize.';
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

                    if PurchCrMemoHeader_GT."Currency Factor" <> Rec."Currency Factor" then
                        if not ConfirmManagement.GetResponse(StrSubstNo(ContinueQst, Rec.FieldCaption("Currency Factor")), false) then
                            exit;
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


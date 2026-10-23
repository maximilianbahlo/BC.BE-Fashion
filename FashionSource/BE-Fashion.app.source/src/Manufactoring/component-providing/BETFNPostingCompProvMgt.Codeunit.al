/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407733 "BET FN Posting Comp Prov Mgt"
{
    Access = Public;
    TableNo = "BET FN Post Consumptions";
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Comp Prov Post Entry" = rimd,
        tabledata "BET FN Component Prov Dtl Ln" = r,
        tabledata "BET FN Component Providing Hdr" = r,
        tabledata "BET FN Component Providing Ln" = r,
        tabledata "BET FN Post Consumptions" = rim,
        tabledata "BET FN Posted Purchase Comp Ln" = i,
        tabledata "BET FN Providing Setup" = r,
        tabledata "BET FN Purchase Component Line" = rm,
        tabledata "BET FN Size Runs Assigned" = r,
        tabledata "BET FN Sizes Assigned" = r,
        tabledata "Item Journal Batch" = r,
        tabledata "Posted Whse. Shipment Line" = r,
        tabledata "Purch. Rcpt. Line" = r,
        tabledata "Purchase Header" = r,
        tabledata "Reservation Entry" = rmd,
        tabledata "Transfer Shipment Header" = r,
        tabledata "Transfer Shipment Line" = r;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    trigger OnRun()
    begin
        if PostConsumptions(Rec."Purchase Order No.", Rec."Purch. Rcpt. No.") then begin
            Rec.Posted := true;
            Rec."Posted at" := CurrentDateTime();
            Rec."Has Error" := false;
            Rec."Error Text" := '';
        end else
            Rec."Not Needed" := true;
        Rec.Modify();
    end;

    /// <summary>
    /// OnAfterPurchRcptLineInsert.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="PurchRcpHdrNo_P">Code[20].</param>
    /// <param name="RetShptHdrNo_P">Code[20].</param>
    /// <param name="PurchInvHdrNo_P">Code[20].</param>
    /// <param name="PurchCrMemoHdrNo_P">Code[20].</param>
    procedure OnAfterPurchRcptLineInsert(PurchaseHeader_PT: Record "Purchase Header"; PurchRcpHdrNo_P: Code[20]; RetShptHdrNo_P: Code[20]; PurchInvHdrNo_P: Code[20]; PurchCrMemoHdrNo_P: Code[20])
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
    begin
        if PurchRcpHdrNo_P = '' then
            exit;

        if not ProvidingSetup_LT.Get() then
            exit;

        if not ProvidingSetup_LT."Component Providing active" then
            exit;

        if PurchInvHdrNo_P <> '' then
            exit;
        ProvidingSetup_LT.Get();
        if ProvidingSetup_LT."Post Consumption with NAS" then
            CreatePostConsumptionEntry(PurchRcpHdrNo_P, PurchaseHeader_PT."No.")
        else
            PostConsumptions(PurchaseHeader_PT."No.", PurchRcpHdrNo_P);
    end;

    local procedure UpdateComponentLines(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; var PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; ConsQty_P: Decimal)
    begin
        PurchaseComponentLine_PT."Purchase Outstanding Qty." := PurchaseComponentLine_PT."Purchase Outstanding Qty." - PurchRcptLine_PT.Quantity;
        PurchaseComponentLine_PT."Purch. Outstanding Qty. (Base)" := PurchaseComponentLine_PT."Purch. Outstanding Qty. (Base)" - PurchRcptLine_PT."Quantity (Base)";
        PurchaseComponentLine_PT.Validate("Consumed Quantity", PurchaseComponentLine_PT."Consumed Quantity" + ConsQty_P);
        PurchaseComponentLine_PT.Modify();
    end;

    local procedure PostComponentAdjustment(PurchaseHeader_PT: Record "Purchase Header"; PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; ConsQty_P: Decimal; LotNo: Code[50])
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemJournalBatch: Record "Item Journal Batch";
        PurchaseHeader: Record "Purchase Header";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        ProvidingSetup_LT.Get();
        if ProvidingSetup_LT."Comp. neg.Adj. GenB.Post. Grp." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Comp. neg.Adj. GenB.Post. Grp."));
        if ProvidingSetup_LT."Comp. neg.Adj. Reason Code" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Comp. neg.Adj. Reason Code"));
        ProvidingSetup_LT.TestField("Journal Template Name");
        ProvidingSetup_LT.TestField("Journal Batch Name");

        ItemJournalLine_LT.Init();
        ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::"Negative Adjmt.";
        ItemJournalLine_LT.Validate("Item No.", PurchaseComponentLine_PT."Item No.");
        ItemJournalLine_LT.Validate("Variant Code", PurchaseComponentLine_PT."Variant Code");
        ItemJournalLine_LT.Validate("Unit of Measure Code", PurchaseComponentLine_PT."Unit of Measure Code");

        ItemJournalLine_LT."Posting Date" := PurchRcptLine_PT."Posting Date";
        ItemJournalLine_LT."Reason Code" := CopyStr(ProvidingSetup_LT."Comp. neg.Adj. Reason Code", 1, 10);

        ItemJournalLine_LT.Validate("Location Code", PurchaseComponentLine_PT."Vendor Component Location Code");
        ItemJournalLine_LT.Validate("Gen. Bus. Posting Group", ProvidingSetup_LT."Comp. neg.Adj. GenB.Post. Grp.");
        ItemJournalLine_LT.Validate(Quantity, ConsQty_P);
        ItemJournalLine_LT.Validate("Unit Amount", PurchaseComponentLine_PT."Unit Cost (LCY)");
        ItemJournalLine_LT."Source Type" := ItemJournalLine_LT."Source Type"::Vendor;
        ItemJournalLine_LT."Source No." := PurchRcptLine_PT."Buy-from Vendor No.";
        ItemJournalLine_LT."Document Type" := ItemJournalLine_LT."Document Type"::"Purchase Receipt";
        ItemJournalLine_LT."Document No." := PurchRcptLine_PT."Document No.";
        ItemJournalLine_LT."Document Line No." := PurchRcptLine_PT."Line No.";
        ItemJournalLine_LT."Order No." := PurchRcptLine_PT."Order No.";
        ItemJournalLine_LT."Order Line No." := PurchRcptLine_PT."Order Line No.";
        ItemJournalLine_LT."BET FN Warehouse Source Type" := Database::"Purchase Line";
        ItemJournalLine_LT."BET FN Warehouse Source Subt" := PurchaseHeader_PT."Document Type".AsInteger();
        ItemJournalLine_LT."BET FN Warehouse Source No" := PurchaseHeader_PT."No.";
        ItemJournalLine_LT."BET FN Warehouse Source Ln No" := PurchRcptLine_PT."Order Line No.";
        ItemJournalLine_LT."BET FN Warehouse Src Subl No" := 0;
        case PurchaseHeader_PT."Document Type" of
            PurchaseHeader_PT."Document Type"::Order:
                ItemJournalLine_LT."BET FN Warehouse Source Doc" := ItemJournalLine_LT."BET FN Warehouse Source Doc"::"P. Order";
            PurchaseHeader_PT."Document Type"::Invoice:
                ItemJournalLine_LT."BET FN Warehouse Source Doc" := ItemJournalLine_LT."BET FN Warehouse Source Doc"::"P. Invoice";
            PurchaseHeader_PT."Document Type"::"Credit Memo":
                ItemJournalLine_LT."BET FN Warehouse Source Doc" := ItemJournalLine_LT."BET FN Warehouse Source Doc"::"P. Credit Memo";
            PurchaseHeader_PT."Document Type"::"Return Order":
                ItemJournalLine_LT."BET FN Warehouse Source Doc" := ItemJournalLine_LT."BET FN Warehouse Source Doc"::"P. Return Order";
        end;

        // get dimensions from pruchase header:
        if PurchaseHeader.Get(PurchaseComponentLine_PT."Document Type", PurchaseComponentLine_PT."Document No.") then begin
            ItemJournalLine_LT."Dimension Set ID" := PurchaseHeader."Dimension Set ID";
            ItemJournalLine_LT."Shortcut Dimension 1 Code" := PurchaseHeader."Shortcut Dimension 1 Code";
            ItemJournalLine_LT."Shortcut Dimension 2 Code" := PurchaseHeader."Shortcut Dimension 2 Code";
        end;

        ItemJournalBatch.Get(ProvidingSetup_LT."Journal Template Name", ProvidingSetup_LT."Journal Batch Name");
        ItemJournalLine_LT."Journal Template Name" := ItemJournalBatch."Journal Template Name";
        ItemJournalLine_LT."Journal Batch Name" := ItemJournalBatch.Name;

        SetItemJournalLineItemTracking(ItemJournalLine_LT, LotNo);

        OnBeforePostItemJnlLine(ItemJournalLine_LT, PurchRcptLine_PT, PurchaseComponentLine_PT);

        Clear(ItemJnlPostLine_LC);
        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
        InsertReceiptConsumptionPostingEntry(PurchRcptLine_PT, PurchaseComponentLine_PT, ConsQty_P, LotNo);
    end;

    local procedure CreatePstdComponentLine(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; ConsQty_P: Decimal)
    var
        BETFNPostedPurchaseCompLn_LT: Record "BET FN Posted Purchase Comp Ln";
    begin
        BETFNPostedPurchaseCompLn_LT.Init();
        BETFNPostedPurchaseCompLn_LT.TransferFields(PurchaseComponentLine_PT);
        BETFNPostedPurchaseCompLn_LT."Document No." := PurchRcptLine_PT."Document No.";
        BETFNPostedPurchaseCompLn_LT."Document Line No." := PurchRcptLine_PT."Line No.";
        BETFNPostedPurchaseCompLn_LT.Validate(Quantity, ConsQty_P);
        BETFNPostedPurchaseCompLn_LT."Unit Amount (LCY)" := BETFNPostedPurchaseCompLn_LT."Unit Cost (LCY)" * BETFNPostedPurchaseCompLn_LT.Quantity;
        BETFNPostedPurchaseCompLn_LT."Source Type" := Database::"Purchase Line";
        BETFNPostedPurchaseCompLn_LT."Source Subtype" := 1;
        BETFNPostedPurchaseCompLn_LT."Source No." := PurchRcptLine_PT."Order No.";
        BETFNPostedPurchaseCompLn_LT."Source Line No." := PurchRcptLine_PT."Order Line No.";
        BETFNPostedPurchaseCompLn_LT.Insert();
    end;

    local procedure PostConsumptions(PurchaseOrderNo_P: Code[20]; PurchRcpHdrNo_P: Code[20]): Boolean
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        PurchPurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
        ConsQty_L: Decimal;
        InventoryQty: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostConsumptions(PurchaseOrderNo_P, PurchRcpHdrNo_P, IsHandled);
        if IsHandled then
            exit(false);

        //Call from NAS or from heare
        if PurchRcpHdrNo_P = '' then
            exit(false);

        if PurchaseOrderNo_P = '' then
            exit(false);

        PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, PurchaseOrderNo_P);

        PurchPurchRcptLine.Reset();
        PurchPurchRcptLine.SetRange("Document No.", PurchRcpHdrNo_P);
        PurchPurchRcptLine.SetRange(Type, PurchPurchRcptLine.Type::Item);
        PurchPurchRcptLine.SetFilter(Quantity, '<>%1', 0);
        if PurchPurchRcptLine.FindSet() then
            repeat
                BETFNPurchaseComponentLine.Reset();
                BETFNPurchaseComponentLine.SetRange("Document Type", BETFNPurchaseComponentLine."Document Type"::Order);
                BETFNPurchaseComponentLine.SetRange("Document No.", PurchPurchRcptLine."Order No.");
                BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchPurchRcptLine."Order Line No.");
                if BETFNPurchaseComponentLine.IsEmpty() then
                    exit(false);

                BETFNPurchaseComponentLine.FindSet(true);
                repeat
                    BETFNPurchaseComponentLine.TestField("Qty. per Unit of Measure");
                    ConsQty_L := Round(PurchPurchRcptLine."Quantity (Base)" * BETFNPurchaseComponentLine."Component Quantity", 0.01);


                    // bei Überlieferung nur bis zur bereitgestellten Menge verbuchen
                    if ConsQty_L > BETFNPurchaseComponentLine."Qty. Prov. not Consumed (Base)" then
                        ConsQty_L := BETFNPurchaseComponentLine."Qty. Prov. not Consumed (Base)";

                    // wenn Bestand kleiner als Verbrauch, dann nur Bestand ausbuchen
                    InventoryQty := CalculateInventory(BETFNPurchaseComponentLine);
                    if InventoryQty < ConsQty_L then
                        ConsQty_L := InventoryQty;

                    OnBeforePostComponentAdjustment(PurchaseHeader, BETFNPurchaseComponentLine, ConsQty_L);

                    if ConsQty_L <> 0 then
                        if BETFNPurchaseComponentLine.HasItemTrackingAssignment() then
                            ConsQty_L := PostComponentAdjustmentByTracking(PurchaseHeader, PurchPurchRcptLine, BETFNPurchaseComponentLine, ConsQty_L)
                        else
                            PostComponentAdjustment(PurchaseHeader, PurchPurchRcptLine, BETFNPurchaseComponentLine, ConsQty_L, BETFNPurchaseComponentLine."Lot No.");
                    UpdateComponentLines(PurchPurchRcptLine, BETFNPurchaseComponentLine, ConsQty_L);
                    CreatePstdComponentLine(PurchPurchRcptLine, BETFNPurchaseComponentLine, ConsQty_L);
                until BETFNPurchaseComponentLine.Next() = 0;
            until PurchPurchRcptLine.Next() = 0;

        OnAfterPostConsumptions(PurchaseOrderNo_P);

        IsHandled := false;
        OnBeforeFinishPurchaseOrder(PurchaseOrderNo_P, PurchRcpHdrNo_P, IsHandled);
        if not IsHandled then
            BETFNPurchaseComponentMgt.FinishComponentProviding(PurchaseHeader, false);

        exit(true);
    end;

    local procedure CalculateInventory(ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]): Decimal
    var
        BETFNCompProvInventory: Query "BET FN Comp. Prov. Inventory";
        InventoryQty: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCalculateInventory(ItemNo, VariantCode, LotNo, LocationCode, InventoryQty, IsHandled);
        if IsHandled then
            exit(InventoryQty);

        Clear(BETFNCompProvInventory);
        BETFNCompProvInventory.SetRange(ItemNo, ItemNo);
        BETFNCompProvInventory.SetRange(VariantCode, VariantCode);
        BETFNCompProvInventory.SetFilter(LotNoFilter, LotNo);
        BETFNCompProvInventory.SetFilter(LocationCode, LocationCode);
        BETFNCompProvInventory.Open();
        if BETFNCompProvInventory.Read() then
            InventoryQty := BETFNCompProvInventory.Quantity
        else
            InventoryQty := 0;
        exit(InventoryQty);
    end;

    /// <summary>
    /// CreatePostConsumptionEntry.
    /// </summary>
    /// <param name="PurchRcpHdrNo">Code[20].</param>
    /// <param name="PurchaseOrderNo">Code[20].</param>
    procedure CreatePostConsumptionEntry(PurchRcpHdrNo: Code[20]; PurchaseOrderNo: Code[20])
    var
        BETFNPostConsumptions: Record "BET FN Post Consumptions";
    begin
        if (PurchRcpHdrNo <> '') and not BETFNPostConsumptions.Get(PurchRcpHdrNo) then begin
            BETFNPostConsumptions.Init();
            BETFNPostConsumptions."Purch. Rcpt. No." := PurchRcpHdrNo;
#pragma warning disable AL0432
            BETFNPostConsumptions."Created at" := CurrentDateTime();
            BETFNPostConsumptions."Created from" := BETFNHelpersGeneral.ReturnUserId();
#pragma warning restore AL0432
            BETFNPostConsumptions."Purchase Order No." := PurchaseOrderNo;
            BETFNPostConsumptions.Insert();
        end;
    end;

    procedure HandleTransferShipmentPosting(TransferShipmentLine: Record "Transfer Shipment Line")
    var
        TransferShipmentHeader: Record "Transfer Shipment Header";
    begin
        if TransferShipmentLine."BET FN Source Type" <> Database::"BET FN Component Providing Ln" then
            exit;

        if TransferShipmentLine.Quantity = 0 then
            exit;

        TransferShipmentHeader.Get(TransferShipmentLine."Document No.");
        ApplyTransferShipmentToComponentProviding(TransferShipmentLine, TransferShipmentHeader."Posting Date");
    end;

    procedure ProcessTransferShipmentHeader(TransferShipmentHeader: Record "Transfer Shipment Header")
    var
        TransferShipmentLine: Record "Transfer Shipment Line";
    begin
        TransferShipmentLine.SetRange("Document No.", TransferShipmentHeader."No.");
        if not TransferShipmentLine.FindSet() then
            exit;

        repeat
            HandleTransferShipmentPosting(TransferShipmentLine);
        until TransferShipmentLine.Next() = 0;
    end;

    procedure HandlePostedWarehouseShipment(PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
        QtyRemaining: Decimal;
        QtyToAssign: Decimal;
    begin
        if PostedWhseShipmentLine."Source Type" <> Database::"Transfer Line" then
            exit;

        if PostedWhseShipmentLine.Quantity = 0 then
            exit;

        QtyRemaining := Abs(PostedWhseShipmentLine.Quantity);
        PostingEntry.SetCurrentKey("Transfer Order No.", "Transfer Order Line No.", "Entry No.");
        PostingEntry.SetRange("Transfer Order No.", PostedWhseShipmentLine."Source No.");
        PostingEntry.SetRange("Transfer Order Line No.", PostedWhseShipmentLine."Source Line No.");
        PostingEntry.SetRange("Warehouse Shipment No.", '');
        if PostingEntry.FindLast() then
            repeat
                if PostingEntry."Source Type" <> PostingEntry."Source Type"::"Transfer Shipment" then
                    continue;

                QtyToAssign := MinDecimal(Abs(PostingEntry.Quantity), QtyRemaining);
                if QtyToAssign <= 0 then
                    continue;

                PostingEntry."Warehouse Shipment No." := PostedWhseShipmentLine."Whse. Shipment No.";
                PostingEntry."Posted Warehouse Shipment No." := PostedWhseShipmentLine."No.";
                PostingEntry.Modify();

                QtyRemaining -= QtyToAssign;
                if QtyRemaining <= 0 then
                    break;
            until PostingEntry.Next(-1) = 0;
    end;

    procedure ProcessPostedWarehouseShipmentHeader(WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
    begin
        if WarehouseShipmentHeader."Shipping No." = '' then
            exit;

        PostedWhseShipmentLine.SetRange("No.", WarehouseShipmentHeader."Shipping No.");
        if not PostedWhseShipmentLine.FindSet() then
            exit;

        repeat
            HandlePostedWarehouseShipment(PostedWhseShipmentLine);
        until PostedWhseShipmentLine.Next() = 0;
    end;

    procedure ShowPostingEntriesForComponentProviding(ComponentProvidingHeader: Record "BET FN Component Providing Hdr")
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
    begin
        PostingEntry.SetRange("Component Prov. Document No.", ComponentProvidingHeader."No.");
        Page.Run(Page::"BET FN Comp Prov Post Entries", PostingEntry);
    end;

    procedure ShowPostingEntriesForComponentProvidingLine(ComponentProvidingLine: Record "BET FN Component Providing Ln")
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
    begin
        PostingEntry.SetRange("Component Prov. Document No.", ComponentProvidingLine."Document No.");
        PostingEntry.SetRange("Component Prov. Doc. Line No.", ComponentProvidingLine."Line No.");
        Page.Run(Page::"BET FN Comp Prov Post Entries", PostingEntry);
    end;

    procedure ShowPostingEntriesForPurchaseOrder(PurchaseHeader: Record "Purchase Header")
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
    begin
        PostingEntry.SetRange("Purchase Document Type", PurchaseHeader."Document Type");
        PostingEntry.SetRange("Purchase Document No.", PurchaseHeader."No.");
        Page.Run(Page::"BET FN Comp Prov Post Entries", PostingEntry);
    end;

    /// <summary>
    /// ResetErrorsPostConsumptionEntry.
    /// </summary>
    /// <param name="BETFNPostConsumptions">Record "BET FN Post Consumptions".</param>
    procedure ResetErrorsPostConsumptionEntry(BETFNPostConsumptions: Record "BET FN Post Consumptions")
    begin
        BETFNPostConsumptions."Has Error" := false;
        BETFNPostConsumptions."Error Text" := '';
        BETFNPostConsumptions.Modify();
    end;

    local procedure ApplyTransferShipmentToComponentProviding(TransferShipmentLine: Record "Transfer Shipment Line"; PostingDate: Date)
    var
        ComponentProvidingLine: Record "BET FN Component Providing Ln";
        CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
        PurchaseComponentLine: Record "BET FN Purchase Component Line";
        TempTransferTrackingSplit: Record "Reservation Entry" temporary;
        RemainingTransferCapacityBase: Decimal;
        TotalPostedTransferQtyBase: Decimal;
        TotalTransferQtyBase: Decimal;
        QtyRemaining: Decimal;
        QtyToApply: Decimal;
        QtyToApplyBase: Decimal;
        PlannedQtyBase: Decimal;
        PostedQtyBase: Decimal;
        TransferQtyTooLargeErr: Label 'Posted transfer shipment quantity exceeds the planned component-providing distribution for document %1, line %2.', Comment = '%1 %2';
    begin
        if not ComponentProvidingLine.Get(TransferShipmentLine."BET FN Source No", TransferShipmentLine."BET FN Source Line No") then
            exit;

        TotalTransferQtyBase := Round(Abs(TransferShipmentLine."Quantity (Base)"), 0.00001);
        QtyRemaining := TotalTransferQtyBase;
        TotalPostedTransferQtyBase := Round(GetPostedTransferShipmentQtyBase(ComponentProvidingLine), 0.00001);
        BuildTransferShipmentTrackingSplit(TransferShipmentLine, TempTransferTrackingSplit);

        CompProvidingDetailLine.SetRange("Document No.", ComponentProvidingLine."Document No.");
        CompProvidingDetailLine.SetRange("Document Line No.", ComponentProvidingLine."Line No.");
        if CompProvidingDetailLine.FindSet(true) then
            repeat
                if QtyRemaining <= 0.00001 then begin
                    QtyRemaining := 0;
                    break;
                end;

                PurchaseComponentLine.Get(
                    CompProvidingDetailLine."Purch. Comp. Document Type",
                    CompProvidingDetailLine."Purch. Comp. Document No.",
                    CompProvidingDetailLine."Purch. Comp. Document Line No.",
                    CompProvidingDetailLine."Purch. Comp. Line No.");

                PlannedQtyBase := Round(CompProvidingDetailLine."Transfer Qty. Planned" * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);
                PostedQtyBase := Round(CompProvidingDetailLine."Transfer Qty. Posted" * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);
                QtyToApplyBase := Round(PlannedQtyBase - PostedQtyBase, 0.00001);
                if QtyToApplyBase <= 0.00001 then
                    continue;

                QtyToApplyBase := MinDecimal(QtyToApplyBase, QtyRemaining);
                QtyToApply := CalcQty(PurchaseComponentLine, QtyToApplyBase);

                PurchaseComponentLine.Validate("Quantity Provided", PurchaseComponentLine."Quantity Provided" + QtyToApply);
                PurchaseComponentLine.Modify();

                CompProvidingDetailLine."Transfer Qty. Posted" += QtyToApply;
                CompProvidingDetailLine."Posted Quantity" := CompProvidingDetailLine."Transfer Qty. Posted";
                CompProvidingDetailLine.Modify();

                InsertTransferShipmentPostingEntries(TransferShipmentLine, PostingDate, CompProvidingDetailLine, PurchaseComponentLine, QtyToApplyBase, TempTransferTrackingSplit);
                QtyRemaining := Round(QtyRemaining - QtyToApplyBase, 0.00001);
            until CompProvidingDetailLine.Next() = 0;

        if QtyRemaining <= 0.00001 then
            QtyRemaining := 0;

        if QtyRemaining > 0 then begin
            RemainingTransferCapacityBase := Round(
                Abs(ComponentProvidingLine."Quantity to Transfer (Base)") -
                TotalPostedTransferQtyBase -
                (TotalTransferQtyBase - QtyRemaining), 0.00001);

            if RemainingTransferCapacityBase + 0.00001 < QtyRemaining then
                Error(TransferQtyTooLargeErr, ComponentProvidingLine."Document No.", ComponentProvidingLine."Line No.");

            InsertTransferShipmentStoragePostingEntry(TransferShipmentLine, PostingDate, ComponentProvidingLine, QtyRemaining);
            exit;
        end;

        if QtyRemaining > 0 then
            Error(TransferQtyTooLargeErr, ComponentProvidingLine."Document No.", ComponentProvidingLine."Line No.");
    end;

    internal procedure PostComponentAdjustment(PurchaseHeader: Record "Purchase Header"; FinishedManually: Boolean)
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        AdditionalQtyToConsume: Decimal;
        ProcessLbl: Label 'Post component adjustment';
        DocumentNo: Code[20];
        ConsQty: Decimal;
        InventoryQty: Decimal;
        ModifyRecord: Boolean;
    begin
        Clear(BETFNDialogMgt);
        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseHeader."Document Type");
        BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseHeader."No.");
        if BETFNPurchaseComponentLine.FindSet(true) then begin
            if FinishedManually then
                BETFNDialogMgt.OpenDialog(BETFNPurchaseComponentLine.Count(), ProcessLbl);
            repeat
                ModifyRecord := false;

                if FinishedManually then
                    BETFNDialogMgt.UpdateDialog(0);

                if (BETFNPurchaseComponentLine."Quantity Provided not Consumed" +
                    BETFNPurchaseComponentLine."Canceled Qty. to Provide" +
                    BETFNPurchaseComponentLine."Additional Prov. Qty.") > 0 then begin

                    AdditionalQtyToConsume := GetRemainingAdditionalQtyForCompletion(BETFNPurchaseComponentLine);

                    ConsQty := BETFNPurchaseComponentLine."Quantity Provided not Consumed" +        // beigestellt, nicht verbraucht
                                BETFNPurchaseComponentLine."Canceled Qty. to Provide" +             // beigestellt storniert
                                AdditionalQtyToConsume;                                              // beigestellt Zusatz ohne bereits umgelagerten offenen Anteil

                    InventoryQty := CalculateInventory(BETFNPurchaseComponentLine);
                    if InventoryQty < ConsQty then
                        ConsQty := InventoryQty;
                    if ConsQty > 0 then
                        if BETFNPurchaseComponentLine.HasItemTrackingAssignment() then
                            ConsQty := PostComponentAdjustmentSingleLineByTracking(BETFNPurchaseComponentLine, PurchaseHeader, ConsQty, DocumentNo)
                        else
                            PostComponentAdjustmentSingleLine(BETFNPurchaseComponentLine, PurchaseHeader, ConsQty, BETFNPurchaseComponentLine."Lot No.", DocumentNo);

                    // Komponentenbestellzeile auf 0 setzen: 
                    if BETFNPurchaseComponentLine."Additional Prov. Qty." > 0 then begin
                        BETFNPurchaseComponentLine."Cons. Add. Prov. Qty." := BETFNPurchaseComponentLine."Additional Prov. Qty.";
                        BETFNPurchaseComponentLine.Validate("Additional Prov. Qty.", 0);
                        ModifyRecord := true;
                    end;

                    if BETFNPurchaseComponentLine."Quantity Provided not Consumed" > 0 then begin
                        BETFNPurchaseComponentLine."Quantity Provided not Consumed" := 0;
                        BETFNPurchaseComponentLine."Qty. Prov. not Consumed (Base)" := 0;
                        ModifyRecord := true;
                    end;

                    if BETFNPurchaseComponentLine."Outstanding Quantity" > 0 then begin
                        BETFNPurchaseComponentLine."Outstanding Quantity" := 0;
                        BETFNPurchaseComponentLine."Outstanding Quantity (Base)" := 0;
                        ModifyRecord := true;
                    end;

                    if ModifyRecord then
                        BETFNPurchaseComponentLine.Modify();
                end;
            until BETFNPurchaseComponentLine.Next() = 0;
            if FinishedManually then
                BETFNDialogMgt.CloseDialog();
        end;
    end;

    local procedure GetRemainingAdditionalQtyForCompletion(BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"): Decimal
    var
        AdditionalQtyCoveredByProvidedQty: Decimal;
        RemainingAdditionalQty: Decimal;
    begin
        if BETFNPurchaseComponentLine."Additional Prov. Qty." <= 0 then
            exit(0);

        AdditionalQtyCoveredByProvidedQty := MinDecimal(
            BETFNPurchaseComponentLine."Additional Prov. Qty.",
            BETFNPurchaseComponentLine."Quantity Provided not Consumed");

        RemainingAdditionalQty := BETFNPurchaseComponentLine."Additional Prov. Qty." - AdditionalQtyCoveredByProvidedQty;
        if RemainingAdditionalQty < 0 then
            exit(0);

        exit(RemainingAdditionalQty);
    end;

    local procedure CalculateInventory(BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
        BETFNAdvancedInvInfoLotNo: Query "BET FN AdvancedInvInfo LotNo";
        InventoryQty: Decimal;
    begin
        if BETFNPurchaseComponentLine.HasItemTrackingAssignment() then begin
            BETFNPurchaseComponentLine.SetItemTrackingSourceFilter(ReservationEntry);
            ReservationEntry.SetRange(Positive, false);
            ReservationEntry.SetFilter("Lot No.", '<>%1', '');
            if ReservationEntry.FindSet() then
                repeat
                    InventoryQty += CalculateInventory(BETFNPurchaseComponentLine."Item No.", BETFNPurchaseComponentLine."Variant Code", ReservationEntry."Lot No.", BETFNPurchaseComponentLine."Vendor Component Location Code");
                until ReservationEntry.Next() = 0;

            exit(InventoryQty);
        end;

        InventoryQty := 0;
        Clear(BETFNAdvancedInvInfoLotNo);
        BETFNAdvancedInvInfoLotNo.SetRange(Item_No_, BETFNPurchaseComponentLine."Item No.");
        BETFNAdvancedInvInfoLotNo.SetRange(Variant_Code, BETFNPurchaseComponentLine."Variant Code");
        BETFNAdvancedInvInfoLotNo.SetRange(Lot_No_, BETFNPurchaseComponentLine."Lot No.");
        BETFNAdvancedInvInfoLotNo.SetFilter(Location_Code, BETFNPurchaseComponentLine."Vendor Component Location Code");
        BETFNAdvancedInvInfoLotNo.Open();
        while BETFNAdvancedInvInfoLotNo.Read() do
            InventoryQty += BETFNAdvancedInvInfoLotNo.Sum_Quantity;
        exit(InventoryQty);
    end;

    local procedure PostComponentAdjustmentSingleLine(BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; PurchaseHeader: Record "Purchase Header"; ConsQty: Decimal; LotNo: Code[50]; var DocumentNo: Code[20])
    var
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        ItemJournalLine: Record "Item Journal Line";
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
    begin
        BETFNProvidingSetup.Get();

        BETFNProvidingSetup.TestField("Comp. neg.Adj. GenB.Post. Grp.");
        BETFNProvidingSetup.TestField("Comp. neg.Adj. Reason Code");
        BETFNProvidingSetup.TestField("Journal Template Name");
        BETFNProvidingSetup.TestField("Journal Batch Name");

        ItemJournalLine.Init();
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Negative Adjmt.";
        ItemJournalLine.Validate("Item No.", BETFNPurchaseComponentLine."Item No.");
        ItemJournalLine.Validate("Variant Code", BETFNPurchaseComponentLine."Variant Code");
        ItemJournalLine.Validate("Unit of Measure Code", BETFNPurchaseComponentLine."Unit of Measure Code");
        ItemJournalLine."Posting Date" := WorkDate();
        ItemJournalLine."Reason Code" := CopyStr(BETFNProvidingSetup."Comp. neg.Adj. Reason Code", 1, 10);
        ItemJournalLine.Validate("Location Code", BETFNPurchaseComponentLine."Vendor Component Location Code");
        ItemJournalLine.Validate("Gen. Bus. Posting Group", BETFNProvidingSetup."Comp. neg.Adj. GenB.Post. Grp.");
        ItemJournalLine.Validate(Quantity, ConsQty);
        ItemJournalLine.Validate("Unit Amount", BETFNPurchaseComponentLine."Unit Cost (LCY)");
        ItemJournalLine."Source Type" := ItemJournalLine."Source Type"::Vendor;
        ItemJournalLine."Source No." := PurchaseHeader."Buy-from Vendor No.";

        // one document no. for all adjustments of a purchase order completion:
        if DocumentNo = '' then
            DocumentNo := GetComponentAdjustmentDocumentNo(BETFNProvidingSetup);
        ItemJournalLine."Document No." := DocumentNo;

        ItemJournalLine."Order No." := BETFNPurchaseComponentLine."Document No.";
        ItemJournalLine."Order Line No." := BETFNPurchaseComponentLine."Document Line No.";

        ItemJournalLine."BET FN Warehouse Source Type" := Database::"Purchase Line";
        ItemJournalLine."BET FN Warehouse Source Subt" := PurchaseHeader."Document Type".AsInteger();
        ItemJournalLine."BET FN Warehouse Source No" := PurchaseHeader."No.";
        ItemJournalLine."BET FN Warehouse Source Ln No" := BETFNPurchaseComponentLine."Document Line No.";
        ItemJournalLine."BET FN Warehouse Src Subl No" := BETFNPurchaseComponentLine."Line No.";
        ItemJournalLine."BET FN Warehouse Source Doc" := ItemJournalLine."BET FN Warehouse Source Doc"::"P. Order";

        ItemJournalBatch.Get(BETFNProvidingSetup."Journal Template Name", BETFNProvidingSetup."Journal Batch Name");
        ItemJournalLine."Journal Template Name" := ItemJournalBatch."Journal Template Name";
        ItemJournalLine."Journal Batch Name" := ItemJournalBatch.Name;

        // get dimensions from pruchase header:
        ItemJournalLine."Dimension Set ID" := PurchaseHeader."Dimension Set ID";
        ItemJournalLine."Shortcut Dimension 1 Code" := PurchaseHeader."Shortcut Dimension 1 Code";
        ItemJournalLine."Shortcut Dimension 2 Code" := PurchaseHeader."Shortcut Dimension 2 Code";

        SetItemJournalLineItemTracking(ItemJournalLine, LotNo);

        OnBeforePostItemJnlLine2(ItemJournalLine, BETFNPurchaseComponentLine);

        Clear(ItemJnlPostLine);
        ItemJnlPostLine.Run(ItemJournalLine);
        InsertCompletionOutboundPostingEntry(PurchaseHeader, BETFNPurchaseComponentLine, ConsQty, LotNo);
    end;

    local procedure PostComponentAdjustmentByTracking(PurchaseHeader: Record "Purchase Header"; PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchaseComponentLine: Record "BET FN Purchase Component Line"; ConsQty: Decimal): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
        InventoryQty: Decimal;
        PostedQty: Decimal;
        QtyToPost: Decimal;
        RemainingQty: Decimal;
    begin
        RemainingQty := ConsQty;
        PurchaseComponentLine.SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if ReservationEntry.FindSet(true) then
            repeat
                if RemainingQty <= 0 then
                    break;

                InventoryQty := CalculateInventory(PurchaseComponentLine."Item No.", PurchaseComponentLine."Variant Code", ReservationEntry."Lot No.", PurchaseComponentLine."Vendor Component Location Code");
                QtyToPost := MinDecimal(Abs(ReservationEntry."Quantity (Base)"), RemainingQty);
                QtyToPost := MinDecimal(QtyToPost, InventoryQty);
                if QtyToPost <= 0 then
                    continue;

                PostComponentAdjustment(PurchaseHeader, PurchRcptLine, PurchaseComponentLine, QtyToPost, ReservationEntry."Lot No.");
                ReducePurchaseComponentTracking(PurchaseComponentLine, ReservationEntry, QtyToPost);
                PostedQty += QtyToPost;
                RemainingQty -= QtyToPost;
            until ReservationEntry.Next() = 0;

        exit(PostedQty);
    end;

    local procedure PostComponentAdjustmentSingleLineByTracking(var BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; PurchaseHeader: Record "Purchase Header"; ConsQty: Decimal; var DocumentNo: Code[20]): Decimal
    var
        ReservationEntry: Record "Reservation Entry";
        InventoryQty: Decimal;
        PostedQty: Decimal;
        QtyToPost: Decimal;
        RemainingQty: Decimal;
    begin
        RemainingQty := ConsQty;
        BETFNPurchaseComponentLine.SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if ReservationEntry.FindSet(true) then
            repeat
                if RemainingQty <= 0 then
                    break;

                InventoryQty := CalculateInventory(BETFNPurchaseComponentLine."Item No.", BETFNPurchaseComponentLine."Variant Code", ReservationEntry."Lot No.", BETFNPurchaseComponentLine."Vendor Component Location Code");
                QtyToPost := MinDecimal(Abs(ReservationEntry."Quantity (Base)"), RemainingQty);
                QtyToPost := MinDecimal(QtyToPost, InventoryQty);
                if QtyToPost <= 0 then
                    continue;

                PostComponentAdjustmentSingleLine(BETFNPurchaseComponentLine, PurchaseHeader, QtyToPost, ReservationEntry."Lot No.", DocumentNo);
                ReducePurchaseComponentTracking(BETFNPurchaseComponentLine, ReservationEntry, QtyToPost);
                PostedQty += QtyToPost;
                RemainingQty -= QtyToPost;
            until ReservationEntry.Next() = 0;

        exit(PostedQty);
    end;

    local procedure GetComponentAdjustmentDocumentNo(BETFNProvidingSetup: Record "BET FN Providing Setup"): Code[20]
    var
        NoSeries: Codeunit "No. Series";
        ComponentAdjustmentDocNoTok: Label 'KBS', Locked = true;
    begin
        if BETFNProvidingSetup."Comp. neg.Adj. Nos." = '' then
            exit(ComponentAdjustmentDocNoTok);

        exit(NoSeries.GetNextNo(BETFNProvidingSetup."Comp. neg.Adj. Nos.", WorkDate()));
    end;

    local procedure SetItemJournalLineItemTracking(var ItemJournalLine: Record "Item Journal Line"; LotNo: Code[50])
    var
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJnlLineReserve: Codeunit "Item Jnl. Line-Reserve";
    begin
        if LotNo = '' then
            exit;

        ItemJournalBatch.Get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name");
        ItemJournalBatch.TestField("Item Tracking on Lines");

        ItemJournalLine.Validate("Lot No.", LotNo);
        ItemJnlLineReserve.CreateItemTracking(ItemJournalLine);
        ItemJournalLine.ClearTracking();
        ItemJournalLine.ClearDates();
    end;

    local procedure ReducePurchaseComponentTracking(var PurchaseComponentLine: Record "BET FN Purchase Component Line"; var ReservationEntry: Record "Reservation Entry"; QtyBase: Decimal)
    var
        RemainingQtyBase: Decimal;
    begin
        RemainingQtyBase := Abs(ReservationEntry."Quantity (Base)") - QtyBase;
        if RemainingQtyBase <= 0 then
            ReservationEntry.Delete(true)
        else begin
            ReservationEntry."Quantity (Base)" := -RemainingQtyBase;
            ReservationEntry.Quantity := -CalcQty(PurchaseComponentLine, RemainingQtyBase);
            ReservationEntry."Qty. to Handle (Base)" := -RemainingQtyBase;
            ReservationEntry."Qty. to Invoice (Base)" := -RemainingQtyBase;
            ReservationEntry.Modify();
        end;

        PurchaseComponentLine.ClearLotNoHelper();
    end;

    local procedure CalcQty(PurchaseComponentLine: Record "BET FN Purchase Component Line"; QtyBase: Decimal): Decimal
    begin
        PurchaseComponentLine.TestField("Qty. per Unit of Measure");
        exit(Round(QtyBase / PurchaseComponentLine."Qty. per Unit of Measure", 0.00001));
    end;

    local procedure MinDecimal(Value1: Decimal; Value2: Decimal): Decimal
    begin
        if Value1 < Value2 then
            exit(Value1);

        exit(Value2);
    end;

    local procedure CopySignDecimal(Value: Decimal; SignValue: Decimal): Decimal
    begin
        if SignValue < 0 then
            exit(-Abs(Value));

        exit(Abs(Value));
    end;

    local procedure InsertTransferShipmentPostingEntries(TransferShipmentLine: Record "Transfer Shipment Line"; PostingDate: Date; CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln"; PurchaseComponentLine: Record "BET FN Purchase Component Line"; QtyToApplyBase: Decimal; var TempTransferTrackingSplit: Record "Reservation Entry" temporary)
    var
        RemainingQtyBase: Decimal;
    begin
        RemainingQtyBase := QtyToApplyBase;
        if (RemainingQtyBase <= 0) then
            exit;

        if TempTransferTrackingSplit.IsEmpty() then begin
            InsertTransferShipmentPostingEntry(TransferShipmentLine, PostingDate, CompProvidingDetailLine, PurchaseComponentLine, CalcQty(PurchaseComponentLine, RemainingQtyBase), RemainingQtyBase, '');
            exit;
        end;

        while RemainingQtyBase > 0 do
            if not InsertTransferShipmentPostingEntryFromTrackingSplit(TransferShipmentLine, PostingDate, CompProvidingDetailLine, PurchaseComponentLine, TempTransferTrackingSplit, RemainingQtyBase) then begin
                InsertTransferShipmentPostingEntry(TransferShipmentLine, PostingDate, CompProvidingDetailLine, PurchaseComponentLine, CalcQty(PurchaseComponentLine, RemainingQtyBase), RemainingQtyBase, '');
                exit;
            end;
    end;

    local procedure InsertTransferShipmentPostingEntryFromTrackingSplit(TransferShipmentLine: Record "Transfer Shipment Line"; PostingDate: Date; CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln"; PurchaseComponentLine: Record "BET FN Purchase Component Line"; var TempTransferTrackingSplit: Record "Reservation Entry" temporary; var RemainingQtyBase: Decimal): Boolean
    var
        LotNo: Code[50];
        QtyChunkBase: Decimal;
    begin
        if RemainingQtyBase <= 0 then
            exit(false);

        TempTransferTrackingSplit.Reset();
        TempTransferTrackingSplit.SetFilter("Quantity (Base)", '<>%1', 0);
        if not TempTransferTrackingSplit.FindFirst() then
            exit(false);

        LotNo := TempTransferTrackingSplit."Lot No.";
        QtyChunkBase := MinDecimal(Abs(TempTransferTrackingSplit."Quantity (Base)"), RemainingQtyBase);
        if QtyChunkBase <= 0 then
            exit(false);

        InsertTransferShipmentPostingEntry(TransferShipmentLine, PostingDate, CompProvidingDetailLine, PurchaseComponentLine, CalcQty(PurchaseComponentLine, QtyChunkBase), QtyChunkBase, LotNo);

        TempTransferTrackingSplit."Quantity (Base)" := CopySignDecimal(Abs(TempTransferTrackingSplit."Quantity (Base)") - QtyChunkBase, TempTransferTrackingSplit."Quantity (Base)");
        TempTransferTrackingSplit."Qty. to Handle (Base)" := TempTransferTrackingSplit."Quantity (Base)";
        TempTransferTrackingSplit."Qty. to Invoice (Base)" := TempTransferTrackingSplit."Quantity (Base)";
        if TempTransferTrackingSplit."Quantity (Base)" = 0 then
            TempTransferTrackingSplit.Delete()
        else
            TempTransferTrackingSplit.Modify();

        RemainingQtyBase -= QtyChunkBase;
        exit(true);
    end;

    local procedure InsertTransferShipmentPostingEntry(TransferShipmentLine: Record "Transfer Shipment Line"; PostingDate: Date; CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln"; PurchaseComponentLine: Record "BET FN Purchase Component Line"; QtyToApply: Decimal; QtyToApplyBase: Decimal; PreferredLotNo: Code[50])
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
        TransferShipmentHeader: Record "Transfer Shipment Header";
    begin
        TransferShipmentHeader.Get(TransferShipmentLine."Document No.");

        PostingEntry.Init();
        PostingEntry."Source Type" := PostingEntry."Source Type"::"Transfer Shipment";
        PostingEntry."Posting Date" := PostingDate;
        PostingEntry."Posting DateTime" := CurrentDateTime();
        FillEntryFromDetailLine(PostingEntry, CompProvidingDetailLine);
        FillEntryFromPurchaseComponentLine(PostingEntry, PurchaseComponentLine);
        PostingEntry."Transfer Order No." := TransferShipmentLine."Transfer Order No.";
        PostingEntry."Transfer Order Line No." := TransferShipmentLine."Line No.";
        PostingEntry."Transfer Shipment No." := TransferShipmentLine."Document No.";
        PostingEntry."Component Location Code" := TransferShipmentHeader."Transfer-from Code";
        PostingEntry.Quantity := QtyToApply;
        PostingEntry."Quantity (Base)" := QtyToApplyBase;
        PostingEntry."Lot No." := ResolvePostingEntryLotNo(PurchaseComponentLine, CompProvidingDetailLine, PreferredLotNo);
        PostingEntry.Insert();
    end;

    local procedure InsertTransferShipmentStoragePostingEntry(TransferShipmentLine: Record "Transfer Shipment Line"; PostingDate: Date; ComponentProvidingLine: Record "BET FN Component Providing Ln"; QtyToApplyBase: Decimal)
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
        TransferShipmentHeader: Record "Transfer Shipment Header";
    begin
        if QtyToApplyBase <= 0 then
            exit;

        TransferShipmentHeader.Get(TransferShipmentLine."Document No.");

        PostingEntry.Init();
        PostingEntry."Source Type" := PostingEntry."Source Type"::"Transfer Shipment";
        PostingEntry."Posting Date" := PostingDate;
        PostingEntry."Posting DateTime" := CurrentDateTime();
        FillEntryFromComponentProvidingLine(PostingEntry, ComponentProvidingLine);
        PostingEntry."Transfer Order No." := TransferShipmentLine."Transfer Order No.";
        PostingEntry."Transfer Order Line No." := TransferShipmentLine."Line No.";
        PostingEntry."Transfer Shipment No." := TransferShipmentLine."Document No.";
        PostingEntry."Component Location Code" := TransferShipmentHeader."Transfer-from Code";
        PostingEntry.Quantity := CalcComponentProvidingQty(ComponentProvidingLine, QtyToApplyBase);
        PostingEntry."Quantity (Base)" := QtyToApplyBase;
        PostingEntry.Insert();
    end;

    local procedure InsertReceiptConsumptionPostingEntry(PurchRcptLine: Record "Purch. Rcpt. Line"; PurchaseComponentLine: Record "BET FN Purchase Component Line"; ConsQty: Decimal; LotNo: Code[50])
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
        CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
    begin
        PostingEntry.Init();
        PostingEntry."Source Type" := PostingEntry."Source Type"::"Receipt Consumption";
        PostingEntry."Posting Date" := PurchRcptLine."Posting Date";
        PostingEntry."Posting DateTime" := CurrentDateTime();
        FillEntryFromPurchaseComponentLine(PostingEntry, PurchaseComponentLine);
        if FindComponentProvidingDetailLine(PurchaseComponentLine, CompProvidingDetailLine) then
            FillEntryFromDetailLine(PostingEntry, CompProvidingDetailLine);
        PostingEntry.Quantity := -ConsQty;
        PostingEntry."Quantity (Base)" := -Round(ConsQty * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);
        PostingEntry."Lot No." := ResolvePostingEntryLotNo(PurchaseComponentLine, CompProvidingDetailLine, LotNo);
        PostingEntry.Insert();
    end;

    local procedure InsertCompletionOutboundPostingEntry(PurchaseHeader: Record "Purchase Header"; PurchaseComponentLine: Record "BET FN Purchase Component Line"; ConsQty: Decimal; LotNo: Code[50])
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
        CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
    begin
        PostingEntry.Init();
        PostingEntry."Source Type" := PostingEntry."Source Type"::"Order Completion Outbound";
        PostingEntry."Posting Date" := WorkDate();
        PostingEntry."Posting DateTime" := CurrentDateTime();
        FillEntryFromPurchaseComponentLine(PostingEntry, PurchaseComponentLine);
        if FindComponentProvidingDetailLine(PurchaseComponentLine, CompProvidingDetailLine) then
            FillEntryFromDetailLine(PostingEntry, CompProvidingDetailLine);
        PostingEntry."Purchase Document Type" := PurchaseHeader."Document Type";
        PostingEntry."Purchase Document No." := PurchaseHeader."No.";
        PostingEntry.Quantity := -ConsQty;
        PostingEntry."Quantity (Base)" := -Round(ConsQty * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);
        PostingEntry."Lot No." := ResolvePostingEntryLotNo(PurchaseComponentLine, CompProvidingDetailLine, LotNo);
        PostingEntry.Insert();
    end;

    local procedure FillEntryFromPurchaseComponentLine(var PostingEntry: Record "BET FN Comp Prov Post Entry"; PurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
        PostingEntry."Purchase Document Type" := PurchaseComponentLine."Document Type";
        PostingEntry."Purchase Document No." := PurchaseComponentLine."Document No.";
        PostingEntry."Purchase Document Line No." := PurchaseComponentLine."Document Line No.";
        PostingEntry."Purchase Component Line No." := PurchaseComponentLine."Line No.";
        PostingEntry."Item No." := PurchaseComponentLine."Item No.";
        PostingEntry."Item No. 2" := PurchaseComponentLine."Item No. 2";
        PostingEntry."Colour Code" := PurchaseComponentLine."Colour Code";
        PostingEntry."Size Run" := PurchaseComponentLine."Size Run";
        PostingEntry.Size := PurchaseComponentLine.Size;
        PostingEntry."Variant Code" := PurchaseComponentLine."Variant Code";
        PostingEntry."Component Location Code" := PurchaseComponentLine."Component Location Code";
        PostingEntry."Vendor Component Location Code" := PurchaseComponentLine."Vendor Component Location Code";
    end;

    local procedure FillEntryFromComponentProvidingLine(var PostingEntry: Record "BET FN Comp Prov Post Entry"; ComponentProvidingLine: Record "BET FN Component Providing Ln")
    begin
        PostingEntry."Component Prov. Document No." := ComponentProvidingLine."Document No.";
        PostingEntry."Component Prov. Doc. Line No." := ComponentProvidingLine."Line No.";
        PostingEntry."Item No." := ComponentProvidingLine."Item No.";
        PostingEntry."Item No. 2" := ComponentProvidingLine."Item No. 2";
        PostingEntry."Colour Code" := ComponentProvidingLine.Colour;
        PostingEntry."Size Run" := ComponentProvidingLine."Size Run";
        PostingEntry.Size := ComponentProvidingLine.Size;
        PostingEntry."Variant Code" := ComponentProvidingLine."Variant Code";
        PostingEntry."Component Location Code" := ComponentProvidingLine."Component Location Code";
        PostingEntry."Vendor Component Location Code" := ComponentProvidingLine."Vendor Component Location Code";
    end;

    local procedure FillEntryFromDetailLine(var PostingEntry: Record "BET FN Comp Prov Post Entry"; CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln")
    begin
        PostingEntry."Component Prov. Document No." := CompProvidingDetailLine."Document No.";
        PostingEntry."Component Prov. Doc. Line No." := CompProvidingDetailLine."Document Line No.";
        PostingEntry."Detail Line No." := CompProvidingDetailLine."Line No.";
        if CompProvidingDetailLine."Lot No." <> '' then
            PostingEntry."Lot No." := CompProvidingDetailLine."Lot No.";
        PostingEntry."Vendor Component Location Code" := CompProvidingDetailLine."Vendor Component Location Code";
    end;

    local procedure ResolvePostingEntryLotNo(PurchaseComponentLine: Record "BET FN Purchase Component Line"; CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln"; PreferredLotNo: Code[50]): Code[50]
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        if PreferredLotNo <> '' then
            exit(PreferredLotNo);

        if CompProvidingDetailLine."Lot No." <> '' then
            exit(CompProvidingDetailLine."Lot No.");

        if PurchaseComponentLine."Lot No." <> '' then
            exit(PurchaseComponentLine."Lot No.");

        PurchaseComponentLine.SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if ReservationEntry.FindFirst() then
            exit(ReservationEntry."Lot No.");

        exit('');
    end;

    local procedure BuildTransferShipmentTrackingSplit(TransferShipmentLine: Record "Transfer Shipment Line"; var TempTransferTrackingSplit: Record "Reservation Entry" temporary)
    var
        ItemEntryRelation: Record "Item Entry Relation";
        ItemLedgerEntry: Record "Item Ledger Entry";
        NextEntryNo: Integer;
    begin
        TempTransferTrackingSplit.Reset();
        TempTransferTrackingSplit.DeleteAll();

        ItemEntryRelation.SetCurrentKey("Source ID", "Source Type");
        ItemEntryRelation.SetRange("Source Type", Database::"Transfer Shipment Line");
        ItemEntryRelation.SetRange("Source ID", TransferShipmentLine."Document No.");
        ItemEntryRelation.SetRange("Source Ref. No.", TransferShipmentLine."Line No.");
        if not ItemEntryRelation.FindSet() then
            exit;

        repeat
            if not ItemLedgerEntry.Get(ItemEntryRelation."Item Entry No.") then
                continue;
            if ItemLedgerEntry."Lot No." = '' then
                continue;

            NextEntryNo += 1;
            Clear(TempTransferTrackingSplit);
            TempTransferTrackingSplit.Init();
            TempTransferTrackingSplit."Entry No." := NextEntryNo;
            TempTransferTrackingSplit.Positive := false;
            TempTransferTrackingSplit."Lot No." := ItemLedgerEntry."Lot No.";
            TempTransferTrackingSplit.Quantity := -Abs(ItemLedgerEntry.Quantity);
            TempTransferTrackingSplit."Quantity (Base)" := -Abs(ItemLedgerEntry.Quantity);
            TempTransferTrackingSplit."Qty. to Handle (Base)" := TempTransferTrackingSplit."Quantity (Base)";
            TempTransferTrackingSplit."Qty. to Invoice (Base)" := TempTransferTrackingSplit."Quantity (Base)";
            TempTransferTrackingSplit.Insert();
        until ItemEntryRelation.Next() = 0;
    end;

    local procedure GetPostedTransferShipmentQtyBase(ComponentProvidingLine: Record "BET FN Component Providing Ln"): Decimal
    var
        PostingEntry: Record "BET FN Comp Prov Post Entry";
        TotalPostedTransferQtyBase: Decimal;
    begin
        PostingEntry.SetRange("Source Type", PostingEntry."Source Type"::"Transfer Shipment");
        PostingEntry.SetRange("Component Prov. Document No.", ComponentProvidingLine."Document No.");
        PostingEntry.SetRange("Component Prov. Doc. Line No.", ComponentProvidingLine."Line No.");
        if PostingEntry.FindSet() then
            repeat
                TotalPostedTransferQtyBase += Abs(PostingEntry."Quantity (Base)");
            until PostingEntry.Next() = 0;

        exit(TotalPostedTransferQtyBase);
    end;

    local procedure CalcComponentProvidingQty(ComponentProvidingLine: Record "BET FN Component Providing Ln"; QtyBase: Decimal): Decimal
    begin
        ComponentProvidingLine.TestField("Qty. per Unit of Measure");
        exit(Round(QtyBase / ComponentProvidingLine."Qty. per Unit of Measure", 0.00001));
    end;

    local procedure FindComponentProvidingDetailLine(PurchaseComponentLine: Record "BET FN Purchase Component Line"; var CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln"): Boolean
    begin
        CompProvidingDetailLine.Reset();
        CompProvidingDetailLine.SetRange("Purch. Comp. Document Type", PurchaseComponentLine."Document Type");
        CompProvidingDetailLine.SetRange("Purch. Comp. Document No.", PurchaseComponentLine."Document No.");
        CompProvidingDetailLine.SetRange("Purch. Comp. Document Line No.", PurchaseComponentLine."Document Line No.");
        CompProvidingDetailLine.SetRange("Purch. Comp. Line No.", PurchaseComponentLine."Line No.");
        exit(CompProvidingDetailLine.FindFirst());
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostItemJnlLine(var ItemJournalLine: Record "Item Journal Line"; PurchRcptLine: Record "Purch. Rcpt. Line"; PurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostConsumptions(PurchaseOrderNo: Code[20]; PurchRcpHdrNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostConsumptions(PurchaseOrderNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostComponentAdjustment(PurchaseHeader: Record "Purchase Header"; BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; var ConsumptionQty: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishPurchaseOrder(PurchaseOrderNo: Code[20]; PurchRcpHdrNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostItemJnlLine2(var ItemJournalLine: Record "Item Journal Line"; BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculateInventory(ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]; var InventoryQty: Decimal; var IsHandled: Boolean)
    begin
    end;
}
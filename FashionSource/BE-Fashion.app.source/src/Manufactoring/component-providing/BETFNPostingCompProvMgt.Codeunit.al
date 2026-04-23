/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407733 "BET FN Posting Comp Prov Mgt"
{
    Access = Public;
    TableNo = "BET FN Post Consumptions";
    Permissions = tabledata "BET FN Post Consumptions" = rim,
                              tabledata "BET FN Posted Purchase Comp Ln" = ri,
                              tabledata "BET FN Providing Setup" = r,
                              tabledata "BET FN Purchase Component Line" = rm,
                              tabledata "Item Journal Line" = r,
                              tabledata "Item Journal Batch" = r,
                              tabledata "Purch. Rcpt. Line" = r,
                              tabledata "Purchase Header" = r;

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

    local procedure PostComponentAdjustment(PurchaseHeader_PT: Record "Purchase Header"; PurchRcptLine_PT: Record "Purch. Rcpt. Line"; PurchaseComponentLine_PT: Record "BET FN Purchase Component Line"; ConsQty_P: Decimal)
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        ItemJournalLine_LT: Record "Item Journal Line";
        PurchaseHeader: Record "Purchase Header";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        ItemJnlLineReserve: Codeunit "Item Jnl. Line-Reserve";
    begin
        ProvidingSetup_LT.Get();
        if ProvidingSetup_LT."Comp. neg.Adj. GenB.Post. Grp." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Comp. neg.Adj. GenB.Post. Grp."));
        if ProvidingSetup_LT."Comp. neg.Adj. Reason Code" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", ProvidingSetup_LT.FieldNo("Comp. neg.Adj. Reason Code"));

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

        // using lot no.:
        if PurchaseComponentLine_PT."Lot No." <> '' then begin
            ItemJournalLine_LT.Validate("Lot No.", PurchaseComponentLine_PT."Lot No.");

            // create temp. item tracking lines:
            ItemJnlLineReserve.CreateItemTracking(ItemJournalLine_LT);
            ItemJournalLine_LT.ClearTracking();
            ItemJournalLine_LT.ClearDates();
        end;

        OnBeforePostItemJnlLine(ItemJournalLine_LT, PurchRcptLine_PT, PurchaseComponentLine_PT);

        Clear(ItemJnlPostLine_LC);
        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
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
                    InventoryQty := CalculateInventory(BETFNPurchaseComponentLine."Item No.", BETFNPurchaseComponentLine."Variant Code", BETFNPurchaseComponentLine."Lot No.", BETFNPurchaseComponentLine."Vendor Component Location Code");
                    if InventoryQty < ConsQty_L then
                        ConsQty_L := InventoryQty;

                    OnBeforePostComponentAdjustment(PurchaseHeader, BETFNPurchaseComponentLine, ConsQty_L);

                    if ConsQty_L <> 0 then
                        PostComponentAdjustment(PurchaseHeader, PurchPurchRcptLine, BETFNPurchaseComponentLine, ConsQty_L);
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

    internal procedure PostComponentAdjustment(PurchaseHeader: Record "Purchase Header"; FinishedManually: Boolean)
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ProcessLbl: Label 'Post component adjustment';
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

                    ConsQty := BETFNPurchaseComponentLine."Quantity Provided not Consumed" +        // beigestellt, nicht verbraucht
                                BETFNPurchaseComponentLine."Canceled Qty. to Provide" +             // beigestellt storniert
                                BETFNPurchaseComponentLine."Additional Prov. Qty.";                 // beigestellt Zusatz

                    InventoryQty := CalculateInventory(BETFNPurchaseComponentLine);
                    if InventoryQty < ConsQty then
                        ConsQty := InventoryQty;
                    if ConsQty > 0 then
                        PostComponentAdjustmentSingleLine(BETFNPurchaseComponentLine, PurchaseHeader, ConsQty);

                    // Komponentenbestellzeile auf 0 setzen: 
                    if BETFNPurchaseComponentLine."Additional Prov. Qty." > 0 then begin
                        BETFNPurchaseComponentLine."Cons. Add. Prov. Qty." := BETFNPurchaseComponentLine."Additional Prov. Qty.";
                        BETFNPurchaseComponentLine."Additional Prov. Qty." := 0;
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

    local procedure CalculateInventory(BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"): Decimal
    var
        BETFNAdvancedInvInfoLotNo: Query "BET FN AdvancedInvInfo LotNo";
        InventoryQty: Decimal;
    begin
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

    local procedure PostComponentAdjustmentSingleLine(BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; PurchaseHeader: Record "Purchase Header"; ConsQty: Decimal)
    var
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        ItemJournalLine: Record "Item Journal Line";
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        ItemJnlLineReserve: Codeunit "Item Jnl. Line-Reserve";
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

        ItemJournalLine."Document No." := 'KBS';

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

        // using lot no.:
        if BETFNPurchaseComponentLine."Lot No." <> '' then begin
            ItemJournalLine.Validate("Lot No.", BETFNPurchaseComponentLine."Lot No.");

            // create temp. item tracking lines:
            ItemJnlLineReserve.CreateItemTracking(ItemJournalLine);
            ItemJournalLine.ClearTracking();
            ItemJournalLine.ClearDates();
        end;

        OnBeforePostItemJnlLine2(ItemJournalLine, BETFNPurchaseComponentLine);

        Clear(ItemJnlPostLine);
        ItemJnlPostLine.Run(ItemJournalLine);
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
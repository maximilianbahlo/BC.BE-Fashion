/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407732 "BET FN Register Component Prov"
{
    Access = Public;
    TableNo = "BET FN Component Providing Hdr";
    Permissions = tabledata "BET FN Component Prov Dtl Ln" = rmi,
        tabledata "BET FN Component Providing Hdr" = rm,
        tabledata "BET FN Component Providing Ln" = rm,
        tabledata "BET FN Providing Setup" = r,
        tabledata "Reservation Entry" = rimd,
        tabledata "Tracking Specification" = rimd,
        tabledata "BET FN Purchase Component Line" = rm,
        tabledata "Location" = r,
        tabledata "Purchase Header" = r,
        tabledata "Transfer Header" = rimd,
        tabledata "Transfer Line" = rmi,
        tabledata "Transfer Shipment Header" = r,
        tabledata "Warehouse Shipment Header" = rd;

    trigger OnRun()
    begin
        Code(Rec);
    end;

    local procedure "Code"(var ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr")
    var
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
        Location_LT: Record Location;
        TransferHeader_LT: Record "Transfer Header";
        ComponentProvidingMgt_LC: Codeunit "BET FN Component Providing Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        GetSourceDocOutbound_LC: Codeunit "Get Source Doc. Outbound";
        ReleaseTransferDocument_LC: Codeunit "Release Transfer Document";
        NextLineNo_L: Integer;
        RegisterDocumentLbl: Label 'Register Document';
        IsHandled: Boolean;
    begin
        OnBeforeRegisterDocument(ComponentProvidingHeader_PT, IsHandled);
        if IsHandled then
            exit;
        ComponentProvidingHeader_PT.TestField("Providing Registered", false);
        ComponentProvidingHeader_PT.TestField("Vendor Component Location Code");

        TestItemTrackingAssignments(ComponentProvidingHeader_PT);

        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
        if ComponentProvidingLine_LT.FindSet(true) then begin
            DialogMgt_LC.OpenDialog(ComponentProvidingLine_LT.Count(), RegisterDocumentLbl);
            Clear(TransferHeader_LT);

            repeat
                //Bereitstellung reservieren
                UpdateComponentLines(ComponentProvidingLine_LT);
                ComponentProvidingLine_LT."Item Tracking Status" := ComponentProvidingLine_LT.GetItemTrackingStatusText();
                ComponentProvidingLine_LT."Item Tracking Status Style" := ComponentProvidingLine_LT.GetItemTrackingStatusStyle();
                ComponentProvidingLine_LT.Modify();

                //Umlagerungsaufträge erstellen
                if ComponentProvidingLine_LT."Quantity to Transfer" <> 0 then begin
                    ComponentProvidingLine_LT.TestField("Component Location Code");

                    Clear(ComponentProvidingMgt_LC);
                    ComponentProvidingMgt_LC.CheckAvailableInventory(ComponentProvidingLine_LT, true);

                    //UA Kopf Suchen oder Anlegen
                    if (TransferHeader_LT."Transfer-from Code" <> ComponentProvidingLine_LT."Component Location Code") or
                       (TransferHeader_LT."Transfer-to Code" <> ComponentProvidingHeader_PT."Vendor Component Location Code")
                    then
                        if not GetTransferHeader(ComponentProvidingHeader_PT, ComponentProvidingLine_LT, TransferHeader_LT, NextLineNo_L) then begin
                            InsertTransferHeader(ComponentProvidingHeader_PT, ComponentProvidingLine_LT, TransferHeader_LT);
                            NextLineNo_L := 10000;
                            OnAfterInsertTransferHeader(ComponentProvidingHeader_PT, ComponentProvidingLine_LT, TransferHeader_LT, NextLineNo_L);
                        end;

                    //UA Zeile anlegen
                    InsertTransferLine(ComponentProvidingHeader_PT, ComponentProvidingLine_LT, TransferHeader_LT, NextLineNo_L);
                    OnAfterInsertTransferLine(ComponentProvidingHeader_PT, ComponentProvidingLine_LT, TransferHeader_LT, NextLineNo_L);
                end;

                DeleteComponentProvidingItemTracking(ComponentProvidingLine_LT);

                DialogMgt_LC.UpdateDialog(0);
            until ComponentProvidingLine_LT.Next() = 0;

            DialogMgt_LC.CloseDialog();

            TransferHeader_LT.Reset();
            TransferHeader_LT.SetCurrentKey("BET FN Source Type", "BET FN Source No", "Transfer-from Code", "Transfer-to Code");
            TransferHeader_LT.SetRange("BET FN Source Type", Database::"BET FN Component Providing Hdr");
            TransferHeader_LT.SetRange("BET FN Source No", ComponentProvidingHeader_PT."No.");
            if TransferHeader_LT.FindSet() then
                repeat
                    //### für UA Warenausgang errichten
                    ReleaseTransferDocument_LC.Run(TransferHeader_LT);

                    Location_LT.Get(TransferHeader_LT."Transfer-from Code");
                    if Location_LT."Require Shipment" then
                        //GetSourceDocOutbound_LC.SetSkipOpenWhsShipment(true);
                        GetSourceDocOutbound_LC.CreateFromOutbndTransferOrder(TransferHeader_LT);
                until TransferHeader_LT.Next() = 0;

            ComponentProvidingHeader_PT.Validate("Providing Registered", true);
            ComponentProvidingHeader_PT.Modify();
            OnAfterModifyComponentProvidingHeader(ComponentProvidingHeader_PT);
        end;
        OnAfterRegisterDocument(ComponentProvidingHeader_PT);
    end;

    local procedure TestItemTrackingAssignments(ComponentProvidingHeader: Record "BET FN Component Providing Hdr")
    var
        ComponentProvidingLine: Record "BET FN Component Providing Ln";
    begin
        ComponentProvidingLine.SetRange("Document No.", ComponentProvidingHeader."No.");
        if not ComponentProvidingLine.FindSet() then
            exit;

        repeat
            ComponentProvidingLine.TestItemTrackingAssignmentsForRegistration();
        until ComponentProvidingLine.Next() = 0;
    end;

    /// <summary>
    /// GetTransferHeader.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    /// <param name="ComponentProvidingLine_PT">Record "BET FN Component Providing Ln".</param>
    /// <param name="TransferHeader_PT">VAR Record "Transfer Header".</param>
    /// <param name="NextLineNo_P">VAR Integer.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetTransferHeader(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr"; ComponentProvidingLine_PT: Record "BET FN Component Providing Ln"; var TransferHeader_PT: Record "Transfer Header"; var NextLineNo_P: Integer): Boolean
    var
        TransferLine_LT: Record "Transfer Line";
    begin
        TransferHeader_PT.Reset();
        TransferHeader_PT.SetCurrentKey("BET FN Source Type", "BET FN Source No", "Transfer-from Code", "Transfer-to Code");
        TransferHeader_PT.SetRange("Transfer-from Code", ComponentProvidingLine_PT."Component Location Code");
        TransferHeader_PT.SetRange("Transfer-to Code", ComponentProvidingHeader_PT."Vendor Component Location Code");
        TransferHeader_PT.SetRange("BET FN Source Type", Database::"BET FN Component Providing Hdr");
        TransferHeader_PT.SetRange("BET FN Source No", ComponentProvidingHeader_PT."No.");
        TransferHeader_PT.SetRange(Status, TransferHeader_PT.Status::Open);
        if TransferHeader_PT.FindFirst() then begin
            TransferLine_LT.Reset();
            TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
            if TransferLine_LT.FindLast() then
                NextLineNo_P := TransferLine_LT."Line No." + 10000
            else
                NextLineNo_P := 10000;
            exit(true);
        end;

        exit(false);
    end;

    /// <summary>
    /// InsertTransferHeader.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    /// <param name="ComponentProvidingLine_PT">Record "BET FN Component Providing Ln".</param>
    /// <param name="TransferHeader_PT">VAR Record "Transfer Header".</param>
    procedure InsertTransferHeader(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr"; ComponentProvidingLine_PT: Record "BET FN Component Providing Ln"; var TransferHeader_PT: Record "Transfer Header")
    var
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        TransferHeader_PT.Init();
        TransferHeader_PT."No." := '';
        TransferHeader_PT.Insert(true);
        TransferHeader_PT.Validate("Transfer-from Code", ComponentProvidingLine_PT."Component Location Code");
        TransferHeader_PT.Validate("Transfer-to Code", ComponentProvidingHeader_PT."Vendor Component Location Code");
        TransferHeader_PT.Validate("Shipment Date", ComponentProvidingHeader_PT."Shipment Date");
        if TransferHeader_PT."In-Transit Code" = '' then
            TransferHeader_PT.Validate("Direct Transfer", true);
        TransferHeader_PT."BET FN Source Type" := Database::"BET FN Component Providing Hdr";
        TransferHeader_PT."BET FN Source No" := ComponentProvidingHeader_PT."No.";

        BETFNProvidingSetup.Get();
        if BETFNProvidingSetup."Comp. Transfer GenB.Post. Grp." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Providing Setup", BETFNProvidingSetup.FieldNo("Comp. Transfer GenB.Post. Grp."));
        TransferHeader_PT.Validate("BET FN General Bus Post Gr", BETFNProvidingSetup."Comp. Transfer GenB.Post. Grp.");

        FillTransHeaderDimensionValues(TransferHeader_PT, ComponentProvidingHeader_PT);

        OnBeforeInsertTransferHeader(TransferHeader_PT, ComponentProvidingHeader_PT);

        TransferHeader_PT.Modify();
    end;

    /// <summary>
    /// InsertTransferLine.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    /// <param name="ComponentProvidingLine_PT">Record "BET FN Component Providing Ln".</param>
    /// <param name="TransferHeader_PT">Record "Transfer Header".</param>
    /// <param name="NextLineNo_P">VAR Integer.</param>
    procedure InsertTransferLine(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr"; ComponentProvidingLine_PT: Record "BET FN Component Providing Ln"; TransferHeader_PT: Record "Transfer Header"; var NextLineNo_P: Integer)
    var
        TransferLine_LT: Record "Transfer Line";
        ItemTrackingManagement: Codeunit "Item Tracking Management";
        TransferInboundRowID: Text[250];
        TransferOutboundRowID: Text[250];
    begin
        TransferLine_LT.Init();
        TransferLine_LT."Document No." := TransferHeader_PT."No.";
        TransferLine_LT."Line No." := NextLineNo_P;
        NextLineNo_P := NextLineNo_P + 10000;
        TransferLine_LT.Insert(true);

        TransferLine_LT.Validate("Item No.", ComponentProvidingLine_PT."Item No.");
        TransferLine_LT.Validate("Variant Code", ComponentProvidingLine_PT."Variant Code");
        //TransferLine_LT.Validate("BET FN Lot No.", ComponentProvidingLine_PT."Lot No.");
        TransferLine_LT.Validate("Shipment Date", ComponentProvidingHeader_PT."Shipment Date");
        TransferLine_LT.Validate("Unit of Measure Code", ComponentProvidingLine_PT."Providing Unit of Measure");
        TransferLine_LT.Validate(Quantity, ComponentProvidingLine_PT."Quantity to Transfer");

        TransferLine_LT."BET FN Source Type" := Database::"BET FN Component Providing Ln";
        TransferLine_LT."BET FN Source No" := ComponentProvidingLine_PT."Document No.";
        TransferLine_LT."BET FN Source Line No" := ComponentProvidingLine_PT."Line No.";

        TransferLine_LT."Dimension Set ID" := TransferHeader_PT."Dimension Set ID";
        TransferLine_LT."Shortcut Dimension 1 Code" := TransferHeader_PT."Shortcut Dimension 1 Code";
        TransferLine_LT."Shortcut Dimension 2 Code" := TransferHeader_PT."Shortcut Dimension 2 Code";

        OnBeforeInsertTransferLine(TransferLine_LT, ComponentProvidingLine_PT);

        TransferLine_LT.Modify();

        if ComponentProvidingLine_PT.HasItemTrackingAssignment() then begin
            TransferOutboundRowID := TransferLine_LT.RowID1(Enum::"Transfer Direction"::Outbound);
            TransferInboundRowID := TransferLine_LT.RowID1(Enum::"Transfer Direction"::Inbound);
            ItemTrackingManagement.CopyItemTracking(ComponentProvidingLine_PT.RowID1ForLocation(ComponentProvidingLine_PT."Component Location Code"), TransferOutboundRowID, false);
            ReduceTransferLineItemTrackingToQty(TransferLine_LT, ComponentProvidingLine_PT."Quantity to Transfer (Base)");
            ItemTrackingManagement.CopyItemTracking(TransferOutboundRowID, TransferInboundRowID, true);
        end;
    end;

    local procedure ReduceTransferLineItemTrackingToQty(TransferLine: Record "Transfer Line"; TargetQtyBase: Decimal)
    var
        ReservationEntry: Record "Reservation Entry";
        RemainingQtyBase: Decimal;
        ReservationQtyBase: Decimal;
    begin
        ReservationEntry.SetPointer(TransferLine.RowID1(Enum::"Transfer Direction"::Outbound));
        ReservationEntry.SetPointerFilter();
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');

        if TargetQtyBase <= 0 then begin
            if not ReservationEntry.IsEmpty() then
                ReservationEntry.DeleteAll(true);
            exit;
        end;

        RemainingQtyBase := TargetQtyBase;
        if ReservationEntry.FindSet(true) then
            repeat
                ReservationQtyBase := Abs(ReservationEntry."Quantity (Base)");
                if RemainingQtyBase <= 0 then begin
                    ReservationEntry.Delete(true);
                    continue;
                end;

                if ReservationQtyBase > RemainingQtyBase then begin
                    SetReservationEntryQtyBase(ReservationEntry, TransferLine, RemainingQtyBase);
                    RemainingQtyBase := 0;
                end else
                    RemainingQtyBase -= ReservationQtyBase;
            until ReservationEntry.Next() = 0;
    end;

    local procedure SetReservationEntryQtyBase(var ReservationEntry: Record "Reservation Entry"; TransferLine: Record "Transfer Line"; QtyBase: Decimal)
    begin
        ReservationEntry."Quantity (Base)" := -QtyBase;
        ReservationEntry.Quantity := -CalcQtyFromTransferLineBaseQty(TransferLine, QtyBase);
        ReservationEntry."Qty. to Handle (Base)" := -QtyBase;
        ReservationEntry."Qty. to Invoice (Base)" := -QtyBase;
        ReservationEntry.Modify();
    end;

    local procedure CalcQtyFromTransferLineBaseQty(TransferLine: Record "Transfer Line"; QtyBase: Decimal): Decimal
    begin
        TransferLine.TestField("Qty. per Unit of Measure");
        exit(Round(QtyBase / TransferLine."Qty. per Unit of Measure", 0.00001));
    end;

    local procedure UpdateComponentLines(ComponentProvidingLine_PT: Record "BET FN Component Providing Ln")
    var
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        TempItemTrackingSplit: Record "Reservation Entry" temporary;
        BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
        QuantityRest_L: Decimal;
        DetailPlannedQtyBase: Decimal;
        QuantityToProvideTooLargeErr: Label 'Quantity to provide is too large for component "%1" (colour: %2, size: %3).', Comment = '%1 %2 %3';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdateComponentLines(ComponentProvidingLine_PT, IsHandled);
        if IsHandled then
            exit;

        if ComponentProvidingLine_PT."Canceled" then
            exit;

        if ComponentProvidingLine_PT.HasItemTrackingAssignment() then begin
            BuildItemTrackingSplit(ComponentProvidingLine_PT, TempItemTrackingSplit);
            ApplyItemTrackingSplitToPurchaseComponents(ComponentProvidingLine_PT, TempItemTrackingSplit);
            IsHandled := false;
            OnBeforeProcessAdditionalQty(ComponentProvidingLine_PT, IsHandled);
            if not IsHandled then
                BETFNComponentProvidingMgt.ProcessAdditionalQtyByTracking(ComponentProvidingLine_PT, TempItemTrackingSplit);
            SplitDetailPlannedQuantities(ComponentProvidingLine_PT, true);
            if IsExtendedComponentProvidingLogicEnabled() then
                SyncDirectProvidedQtyToPurchaseComponents(ComponentProvidingLine_PT);
            OnAfterUpdateComponentLines(ComponentProvidingLine_PT);
            exit;
        end;

        QuantityRest_L := ComponentProvidingLine_PT."Quantity to Provide (Base)";

        CompProvidingDetailLine_LT.Reset();
        CompProvidingDetailLine_LT.SetRange("Document No.", ComponentProvidingLine_PT."Document No.");
        CompProvidingDetailLine_LT.SetRange("Document Line No.", ComponentProvidingLine_PT."Line No.");
        if CompProvidingDetailLine_LT.FindSet() then
            repeat
                PurchaseComponentLine_LT.Get(CompProvidingDetailLine_LT."Purch. Comp. Document Type",
                                              CompProvidingDetailLine_LT."Purch. Comp. Document No.",
                                              CompProvidingDetailLine_LT."Purch. Comp. Document Line No.",
                                              CompProvidingDetailLine_LT."Purch. Comp. Line No.");
                PurchaseComponentLine_LT.TestField("Item No.", ComponentProvidingLine_PT."Item No.");
                PurchaseComponentLine_LT.TestField("Variant Code", ComponentProvidingLine_PT."Variant Code");
                DetailPlannedQtyBase := 0;
                if (ComponentProvidingLine_PT."Quantity to Provide (Base)" <> 0) or (QuantityRest_L > 0) then begin
                    DetailPlannedQtyBase := MinDecimal(PurchaseComponentLine_LT."Outstanding Quantity (Base)", QuantityRest_L);
                    QuantityRest_L -= DetailPlannedQtyBase;
                end;
                CompProvidingDetailLine_LT."Quantity Provided" := CalcQtyFromBaseQty(PurchaseComponentLine_LT, DetailPlannedQtyBase);
                CompProvidingDetailLine_LT."Posted Quantity" := 0;
                CompProvidingDetailLine_LT."Transfer Qty. Posted" := 0;
                CompProvidingDetailLine_LT.Modify();
                PurchaseComponentLine_LT."In Providing Document" := false;
                PurchaseComponentLine_LT.Modify();
            until CompProvidingDetailLine_LT.Next() = 0;

        if QuantityRest_L > 0 then
            Error(QuantityToProvideTooLargeErr, GetComponentIdentifier(ComponentProvidingLine_PT), ComponentProvidingLine_PT.Colour, ComponentProvidingLine_PT.Size);

        IsHandled := false;
        OnBeforeProcessAdditionalQty(ComponentProvidingLine_PT, IsHandled);
        if not IsHandled then
            BETFNComponentProvidingMgt.ProcessAdditionalQty(ComponentProvidingLine_PT);

        SplitDetailPlannedQuantities(ComponentProvidingLine_PT, false);
        if IsExtendedComponentProvidingLogicEnabled() then
            SyncDirectProvidedQtyToPurchaseComponents(ComponentProvidingLine_PT);

        OnAfterUpdateComponentLines(ComponentProvidingLine_PT);
    end;

    local procedure IsExtendedComponentProvidingLogicEnabled(): Boolean
    var
        ProvidingSetup: Record "BET FN Providing Setup";
    begin
        if not ProvidingSetup.Get() then
            exit(false);

        exit(ProvidingSetup."Enable Ext. Comp. Prov. Logic");
    end;

    local procedure SyncDirectProvidedQtyToPurchaseComponents(ComponentProvidingLine: Record "BET FN Component Providing Ln")
    var
        CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
        PurchaseComponentLine: Record "BET FN Purchase Component Line";
    begin
        CompProvidingDetailLine.SetRange("Document No.", ComponentProvidingLine."Document No.");
        CompProvidingDetailLine.SetRange("Document Line No.", ComponentProvidingLine."Line No.");
        if not CompProvidingDetailLine.FindSet(true) then
            exit;

        repeat
            PurchaseComponentLine.Get(
                CompProvidingDetailLine."Purch. Comp. Document Type",
                CompProvidingDetailLine."Purch. Comp. Document No.",
                CompProvidingDetailLine."Purch. Comp. Document Line No.",
                CompProvidingDetailLine."Purch. Comp. Line No.");

            SyncProvidedQuantitiesToPurchaseComponent(ComponentProvidingLine, PurchaseComponentLine);
        until CompProvidingDetailLine.Next() = 0;
    end;

    local procedure SyncProvidedQuantitiesToPurchaseComponent(ComponentProvidingLine: Record "BET FN Component Providing Ln"; var PurchaseComponentLine: Record "BET FN Purchase Component Line")
    var
        CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
        OtherComponentProvidingHeader: Record "BET FN Component Providing Hdr";
        DirectProvidedQty: Decimal;
        TotalAdditionalQty: Decimal;
        TotalProvidedQty: Decimal;
    begin
        CompProvidingDetailLine.SetRange("Purch. Comp. Document Type", PurchaseComponentLine."Document Type");
        CompProvidingDetailLine.SetRange("Purch. Comp. Document No.", PurchaseComponentLine."Document No.");
        CompProvidingDetailLine.SetRange("Purch. Comp. Document Line No.", PurchaseComponentLine."Document Line No.");
        CompProvidingDetailLine.SetRange("Purch. Comp. Line No.", PurchaseComponentLine."Line No.");
        if not CompProvidingDetailLine.FindSet() then
            exit;

        repeat
            if CompProvidingDetailLine."Document No." <> ComponentProvidingLine."Document No." then begin
                if not OtherComponentProvidingHeader.Get(CompProvidingDetailLine."Document No.") then
                    continue;
                if not OtherComponentProvidingHeader."Providing Registered" then
                    continue;
                if OtherComponentProvidingHeader.Canceled then
                    continue;
            end;

            DirectProvidedQty := CompProvidingDetailLine."Direct Provided Qty." - CompProvidingDetailLine."Additional Prov. Qty.";
            if DirectProvidedQty < 0 then
                DirectProvidedQty := 0;

            TotalProvidedQty += DirectProvidedQty + CompProvidingDetailLine."Posted Quantity";
            TotalAdditionalQty += CompProvidingDetailLine."Additional Prov. Qty.";
        until CompProvidingDetailLine.Next() = 0;

        PurchaseComponentLine.Validate("Quantity Provided", TotalProvidedQty);
        PurchaseComponentLine.Validate("Additional Prov. Qty.", TotalAdditionalQty);
        PurchaseComponentLine.Modify();
    end;

    local procedure BuildItemTrackingSplit(ComponentProvidingLine: Record "BET FN Component Providing Ln"; var TempItemTrackingSplit: Record "Reservation Entry" temporary)
    var
        ReservationEntry: Record "Reservation Entry";
        NextEntryNo: Integer;
    begin
        TempItemTrackingSplit.Reset();
        TempItemTrackingSplit.DeleteAll();

        ComponentProvidingLine.SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if not ReservationEntry.FindSet() then
            exit;

        repeat
            NextEntryNo += 1;
            TempItemTrackingSplit := ReservationEntry;
            TempItemTrackingSplit."Entry No." := NextEntryNo;
            TempItemTrackingSplit.Insert();
        until ReservationEntry.Next() = 0;
    end;

    local procedure DeleteComponentProvidingItemTracking(ComponentProvidingLine: Record "BET FN Component Providing Ln")
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        ComponentProvidingLine.SetItemTrackingSourceFilter(ReservationEntry);
        if ReservationEntry.IsEmpty() then
            exit;

        ReservationEntry.DeleteAll(true);
    end;

    local procedure RestoreComponentProvidingItemTrackingFromTransfer(TransferHeader: Record "Transfer Header")
    var
        ComponentProvidingLine: Record "BET FN Component Providing Ln";
        TransferLine: Record "Transfer Line";
        ItemTrackingManagement: Codeunit "Item Tracking Management";
    begin
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("BET FN Source Type", Database::"BET FN Component Providing Ln");
        if TransferLine.FindSet() then
            repeat
                if not ComponentProvidingLine.Get(TransferLine."BET FN Source No", TransferLine."BET FN Source Line No") then
                    continue;

                DeleteComponentProvidingItemTracking(ComponentProvidingLine);
                ItemTrackingManagement.CopyItemTracking(TransferLine.RowID1(Enum::"Transfer Direction"::Outbound), ComponentProvidingLine.RowID1ForLocation(ComponentProvidingLine."Component Location Code"), false);
                ComponentProvidingLine.SetItemTrackingNonAvailabilityRelevant();
                ComponentProvidingLine."Item Tracking Status" := ComponentProvidingLine.GetItemTrackingStatusText();
                ComponentProvidingLine."Item Tracking Status Style" := ComponentProvidingLine.GetItemTrackingStatusStyle();
                ComponentProvidingLine.Modify();
            until TransferLine.Next() = 0;
    end;

    local procedure ApplyItemTrackingSplitToPurchaseComponents(ComponentProvidingLine: Record "BET FN Component Providing Ln"; var TempItemTrackingSplit: Record "Reservation Entry" temporary)
    var
        CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
        LastCompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
        PurchaseComponentLine: Record "BET FN Purchase Component Line";
        OriginalLastLineNo: Integer;
        QuantityRestBase: Decimal;
        ProvidedQty: Decimal;
        QuantityToProvideTooLargeErr: Label 'Quantity to provide is too large for component "%1" (colour: %2, size: %3).', Comment = '%1 %2 %3';
    begin
        QuantityRestBase := ComponentProvidingLine."Quantity to Provide (Base)";

        CompProvidingDetailLine.SetRange("Document No.", ComponentProvidingLine."Document No.");
        CompProvidingDetailLine.SetRange("Document Line No.", ComponentProvidingLine."Line No.");
        LastCompProvidingDetailLine.CopyFilters(CompProvidingDetailLine);
        if LastCompProvidingDetailLine.FindLast() then
            OriginalLastLineNo := LastCompProvidingDetailLine."Line No.";
        CompProvidingDetailLine.SetFilter("Line No.", '..%1', OriginalLastLineNo);
        if not CompProvidingDetailLine.FindSet(true) then
            exit;

        repeat
            PurchaseComponentLine.Get(
                CompProvidingDetailLine."Purch. Comp. Document Type",
                CompProvidingDetailLine."Purch. Comp. Document No.",
                CompProvidingDetailLine."Purch. Comp. Document Line No.",
                CompProvidingDetailLine."Purch. Comp. Line No.");

            PurchaseComponentLine.TestField("Item No.", ComponentProvidingLine."Item No.");
            PurchaseComponentLine.TestField("Variant Code", ComponentProvidingLine."Variant Code");

            if PurchaseComponentLine."Outstanding Quantity (Base)" = 0 then begin
                PurchaseComponentLine."In Providing Document" := false;
                PurchaseComponentLine.Modify();
                CompProvidingDetailLine."Quantity Provided" := 0;
                CompProvidingDetailLine."Additional Prov. Qty." := 0;
                CompProvidingDetailLine."Lot No." := '';
                CompProvidingDetailLine.Modify();
                continue;
            end;

            if QuantityRestBase <= 0 then begin
                PurchaseComponentLine."In Providing Document" := false;
                PurchaseComponentLine.Modify();
                CompProvidingDetailLine."Quantity Provided" := 0;
                CompProvidingDetailLine."Additional Prov. Qty." := 0;
                CompProvidingDetailLine."Lot No." := '';
                CompProvidingDetailLine.Modify();
                continue;
            end;

            if not TempItemTrackingSplit.FindSet() then
                Error(QuantityToProvideTooLargeErr, GetComponentIdentifier(ComponentProvidingLine), ComponentProvidingLine.Colour, ComponentProvidingLine.Size);

            PurchaseComponentLine."In Providing Document" := false;
            ProvidedQty := ApplyItemTrackingSplitToSingleComponentLine(PurchaseComponentLine, TempItemTrackingSplit, QuantityRestBase);
            PurchaseComponentLine.Modify();

            CompProvidingDetailLine."Quantity Provided" := ProvidedQty;
            CompProvidingDetailLine."Additional Prov. Qty." := 0;
            CompProvidingDetailLine."Lot No." := ResolvePurchaseComponentLotNo(PurchaseComponentLine);
            CompProvidingDetailLine.Modify();


        until CompProvidingDetailLine.Next() = 0;

        if QuantityRestBase > 0 then
            Error(QuantityToProvideTooLargeErr, GetComponentIdentifier(ComponentProvidingLine), ComponentProvidingLine.Colour, ComponentProvidingLine.Size);
    end;

    local procedure ApplyItemTrackingSplitToSingleComponentLine(var PurchaseComponentLine: Record "BET FN Purchase Component Line"; var TempItemTrackingSplit: Record "Reservation Entry" temporary; var QuantityRestBase: Decimal): Decimal
    var
        TempPurchaseComponentTracking: Record "Reservation Entry" temporary;
        NextEntryNo: Integer;
        OutstandingRestBase: Decimal;
        ProvidedQty: Decimal;
        ProvidedQtyBase: Decimal;
        QtyToApplyBase: Decimal;
    begin
        OutstandingRestBase := PurchaseComponentLine."Outstanding Quantity (Base)";
        TempItemTrackingSplit.FindSet();
        repeat
            if (QuantityRestBase <= 0) or (OutstandingRestBase <= 0) then
                break;

            QtyToApplyBase := Abs(TempItemTrackingSplit."Quantity (Base)");
            QtyToApplyBase := MinDecimal(QtyToApplyBase, QuantityRestBase);
            QtyToApplyBase := MinDecimal(QtyToApplyBase, OutstandingRestBase);
            if QtyToApplyBase <= 0 then
                continue;

            NextEntryNo += 1;
            TempPurchaseComponentTracking := TempItemTrackingSplit;
            TempPurchaseComponentTracking."Entry No." := NextEntryNo;
            TempPurchaseComponentTracking."Quantity (Base)" := QtyToApplyBase;
            TempPurchaseComponentTracking.Insert();

            ProvidedQtyBase += QtyToApplyBase;
            OutstandingRestBase -= QtyToApplyBase;
            QuantityRestBase -= QtyToApplyBase;

            TempItemTrackingSplit."Quantity (Base)" := Abs(TempItemTrackingSplit."Quantity (Base)") - QtyToApplyBase;
            if TempItemTrackingSplit."Quantity (Base)" = 0 then
                TempItemTrackingSplit.Delete()
            else begin
                TempItemTrackingSplit."Quantity (Base)" := -TempItemTrackingSplit."Quantity (Base)";
                TempItemTrackingSplit.Modify();
            end;
        until TempItemTrackingSplit.Next() = 0;

        if ProvidedQtyBase <> 0 then begin
            ProvidedQty := CalcQtyFromBaseQty(PurchaseComponentLine, ProvidedQtyBase);
            PurchaseComponentLine.AppendItemTrackingFromReservationEntries(TempPurchaseComponentTracking, ProvidedQtyBase);
            PurchaseComponentLine.Modify();
        end;

        exit(ProvidedQty);
    end;

    local procedure SplitDetailPlannedQuantities(ComponentProvidingLine: Record "BET FN Component Providing Ln"; KeepPostedValues: Boolean)
    var
        CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
        PurchaseComponentLine: Record "BET FN Purchase Component Line";
        DirectQtyRestBase: Decimal;
        TransferQtyRestBase: Decimal;
        TotalProvideQtyBase: Decimal;
        TotalPostedTransferQtyBase: Decimal;
        DetailPlannedQtyBase: Decimal;
        AdditionalQtyBase: Decimal;
        DirectQtyBase: Decimal;
        TransferQtyBase: Decimal;
        PostedTransferQtyBase: Decimal;
        DirectProvidedQty: Decimal;
    begin
        TotalProvideQtyBase := ComponentProvidingLine."Quantity to Provide (Base)";
        if ComponentProvidingLine."Additional Prov. Qty." <> 0 then begin
            ComponentProvidingLine.TestField("Qty. per Unit of Measure");
            TotalProvideQtyBase += Round(ComponentProvidingLine."Additional Prov. Qty." * ComponentProvidingLine."Qty. per Unit of Measure", 0.00001);
        end;

        TransferQtyRestBase := MinDecimal(ComponentProvidingLine."Quantity to Transfer (Base)", TotalProvideQtyBase);

        CompProvidingDetailLine.SetRange("Document No.", ComponentProvidingLine."Document No.");
        CompProvidingDetailLine.SetRange("Document Line No.", ComponentProvidingLine."Line No.");
        if CompProvidingDetailLine.IsEmpty() then
            exit;

        if KeepPostedValues then begin
            if CompProvidingDetailLine.FindSet() then
                repeat
                    PurchaseComponentLine.Get(
                        CompProvidingDetailLine."Purch. Comp. Document Type",
                        CompProvidingDetailLine."Purch. Comp. Document No.",
                        CompProvidingDetailLine."Purch. Comp. Document Line No.",
                        CompProvidingDetailLine."Purch. Comp. Line No.");

                    TotalPostedTransferQtyBase += Round(CompProvidingDetailLine."Posted Quantity" * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);
                until CompProvidingDetailLine.Next() = 0;

            if TotalPostedTransferQtyBase > TransferQtyRestBase then
                TransferQtyRestBase := TotalPostedTransferQtyBase;
        end;

        DirectQtyRestBase := TotalProvideQtyBase - TransferQtyRestBase;
        if DirectQtyRestBase < 0 then
            DirectQtyRestBase := 0;

        if not CompProvidingDetailLine.FindSet(true) then
            exit;

        repeat
            PurchaseComponentLine.Get(
                CompProvidingDetailLine."Purch. Comp. Document Type",
                CompProvidingDetailLine."Purch. Comp. Document No.",
                CompProvidingDetailLine."Purch. Comp. Document Line No.",
                CompProvidingDetailLine."Purch. Comp. Line No.");

            DetailPlannedQtyBase := Round(CompProvidingDetailLine."Quantity Provided" * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);
            AdditionalQtyBase := Round(CompProvidingDetailLine."Additional Prov. Qty." * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);
            DetailPlannedQtyBase += AdditionalQtyBase;

            PostedTransferQtyBase := 0;
            if KeepPostedValues then
                PostedTransferQtyBase := Round(CompProvidingDetailLine."Posted Quantity" * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);

            if PostedTransferQtyBase > DetailPlannedQtyBase then
                DetailPlannedQtyBase := PostedTransferQtyBase;

            DirectQtyBase := MinDecimal(DetailPlannedQtyBase, DirectQtyRestBase);
            TransferQtyBase := MinDecimal(DetailPlannedQtyBase - DirectQtyBase, TransferQtyRestBase);
            if PostedTransferQtyBase > TransferQtyBase then begin
                TransferQtyBase := PostedTransferQtyBase;
                DirectQtyBase := DetailPlannedQtyBase - TransferQtyBase;
            end;

            DirectProvidedQty := CalcQtyFromBaseQty(PurchaseComponentLine, DetailPlannedQtyBase - TransferQtyBase);
            CompProvidingDetailLine."Direct Provided Qty." := DirectProvidedQty;
            CompProvidingDetailLine."Transfer Qty. Planned" := CalcQtyFromBaseQty(PurchaseComponentLine, TransferQtyBase);
            if KeepPostedValues then
                CompProvidingDetailLine."Transfer Qty. Posted" := CompProvidingDetailLine."Posted Quantity"
            else begin
                CompProvidingDetailLine."Posted Quantity" := 0;
                CompProvidingDetailLine."Transfer Qty. Posted" := 0;
            end;
            CompProvidingDetailLine.Modify();

            DirectQtyRestBase -= DirectQtyBase;
            if DirectQtyRestBase < 0 then
                DirectQtyRestBase := 0;

            TransferQtyRestBase -= TransferQtyBase;
            if TransferQtyRestBase < 0 then
                TransferQtyRestBase := 0;
        until CompProvidingDetailLine.Next() = 0;
    end;

    local procedure MinDecimal(Value1: Decimal; Value2: Decimal): Decimal
    begin
        if Value1 < Value2 then
            exit(Value1);

        exit(Value2);
    end;

    local procedure CalcQtyFromBaseQty(PurchaseComponentLine: Record "BET FN Purchase Component Line"; QtyBase: Decimal): Decimal
    begin
        PurchaseComponentLine.TestField("Qty. per Unit of Measure");
        exit(Round(QtyBase / PurchaseComponentLine."Qty. per Unit of Measure", 0.00001));
    end;

    local procedure ResolvePurchaseComponentLotNo(PurchaseComponentLine: Record "BET FN Purchase Component Line"): Code[50]
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        if PurchaseComponentLine."Lot No." <> '' then
            exit(PurchaseComponentLine."Lot No.");

        PurchaseComponentLine.SetItemTrackingSourceFilter(ReservationEntry);
        ReservationEntry.SetRange(Positive, false);
        ReservationEntry.SetFilter("Lot No.", '<>%1', '');
        if ReservationEntry.FindFirst() then
            exit(ReservationEntry."Lot No.");

        exit('');
    end;

    local procedure ContainsSinglePurchOrder(BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    var
        BETFNComponentProvDtlLn: Record "BET FN Component Prov Dtl Ln";
        DifferentPurchOrderErr: Label 'The Component Providing Document must not contain lines from different Purchase Orders.';
    begin
        if BETFNComponentProvidingHdr."Purchase Order No." = '' then
            exit;

        BETFNComponentProvDtlLn.Reset();
        BETFNComponentProvDtlLn.SetRange("Document No.", BETFNComponentProvidingHdr."No.");
        if BETFNComponentProvDtlLn.IsEmpty() then
            exit;
        BETFNComponentProvDtlLn.FindFirst();
        BETFNComponentProvDtlLn.SetFilter("Purch. Comp. Document No.", '<>%1', BETFNComponentProvDtlLn."Purch. Comp. Document No.");
        if not BETFNComponentProvDtlLn.IsEmpty() then
            Error(DifferentPurchOrderErr);
    end;

    local procedure CheckAvailableInventory(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    var
        BETFNComponentProvidingLn: Record "BET FN Component Providing Ln";
        MissingInvErr: Label 'Missing inventory for item %1 colour %2 size %3.', Comment = '%1 %2 %3';
    begin
        begin
            BETFNComponentProvidingLn.Reset();
            BETFNComponentProvidingLn.SetRange("Document No.", BETFNComponentProvidingHdr."No.");
            if BETFNComponentProvidingLn.FindSet(false) then
                repeat
                    if BETFNComponentProvidingLn."Qty. To Provide" > (BETFNComponentProvidingLn."Inv. Qty. Comp. Loc. (Base)" + BETFNComponentProvidingLn."Avail. Qty. (Vendor) (Base)") then
                        Error(MissingInvErr, BETFNComponentProvidingLn."Item No.", BETFNComponentProvidingLn.Colour, BETFNComponentProvidingLn.Size);
                until BETFNComponentProvidingLn.Next() = 0;
        end;
    end;

    local procedure FillTransHeaderDimensionValues(var TransferHeader: Record "Transfer Header"; BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if not PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, BETFNComponentProvidingHdr."Purchase Order No.") then
            exit;

        TransferHeader."Dimension Set ID" := PurchaseHeader."Dimension Set ID";
        TransferHeader."Shortcut Dimension 1 Code" := PurchaseHeader."Shortcut Dimension 1 Code";
        TransferHeader."Shortcut Dimension 2 Code" := PurchaseHeader."Shortcut Dimension 2 Code";
    end;

    /// <summary>
    /// UndoRegistration.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    /// <param name="AskConfirm_P">Boolean.</param>
    procedure UndoRegistration(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr"; AskConfirm_P: Boolean)
    var
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
        ComponentProvidingHeader_LT: Record "BET FN Component Providing Hdr";
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        TransferHeader_LT: Record "Transfer Header";
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ComponentProvidingMgt_LC: Codeunit "BET FN Component Providing Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ReleaseTransferDocument_LC: Codeunit "Release Transfer Document";
        WhseShipmentRelease_LC: Codeunit "Whse.-Shipment Release";
        CannotUndoRegistrationErr: Label 'Cannot undo registration.\Transfer already posted';
        UndoRegistrationQst: Label 'Undo Registration for %1.\Continue?', Comment = '%1';
        IsHandled: Boolean;
    begin
        OnBeforeUndoRegistration(ComponentProvidingHeader_PT, AskConfirm_P, IsHandled);
        if IsHandled then
            exit;
        ComponentProvidingHeader_PT.TestField("Providing Registered", true);

        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(UndoRegistrationQst, ComponentProvidingHeader_PT."No."), false) then
                Error('');

        //### gibt es gebuchte Umlagerungen:
        TransferShipmentHeader_LT.Reset();
        TransferShipmentHeader_LT.SetRange("BET FN Source Type", Database::"BET FN Component Providing Hdr");
        TransferShipmentHeader_LT.SetRange("BET FN Source No", ComponentProvidingHeader_PT."No.");
        if not TransferShipmentHeader_LT.IsEmpty() then
            Error(CannotUndoRegistrationErr);

        //### Umlagerungsauftrag löschen:
        TransferHeader_LT.Reset();
        TransferHeader_LT.SetRange("BET FN Source Type", Database::"BET FN Component Providing Hdr");
        TransferHeader_LT.SetRange("BET FN Source No", ComponentProvidingHeader_PT."No.");
        if TransferHeader_LT.FindSet(true) then
            repeat
                if TransferHeader_LT.Status <> TransferHeader_LT.Status::Open then begin
                    Clear(ReleaseTransferDocument_LC);
                    ReleaseTransferDocument_LC.Reopen(TransferHeader_LT);
                end;

                //### WA löschen:
                WarehouseShipmentHeader_LT.Reset();
                WarehouseShipmentHeader_LT.SetCurrentKey("BET FN Source Type", "BET FN Source Subtype", "BET FN Source No");
                WarehouseShipmentHeader_LT.SetRange("BET FN Source Type", Database::"Transfer Line");
                WarehouseShipmentHeader_LT.SetRange("BET FN Source Subtype", 0);
                WarehouseShipmentHeader_LT.SetRange("BET FN Source Document", WarehouseShipmentHeader_LT."BET FN Source Document"::"Outbound Transfer");
                WarehouseShipmentHeader_LT.SetRange("BET FN Source No", TransferHeader_LT."No.");
                if WarehouseShipmentHeader_LT.FindSet(true) then
                    repeat
                        //### Status des WA zurücksetzen:
                        if WarehouseShipmentHeader_LT.Status <> WarehouseShipmentHeader_LT.Status::Open then begin
                            Clear(WhseShipmentRelease_LC);
                            WhseShipmentRelease_LC.Reopen(WarehouseShipmentHeader_LT);
                        end;

                        WarehouseShipmentHeader_LT.Delete(true);
                    until WarehouseShipmentHeader_LT.Next() = 0;
                RestoreComponentProvidingItemTrackingFromTransfer(TransferHeader_LT);
                TransferHeader_LT.Delete(true);
            until TransferHeader_LT.Next() = 0;

        //### bereitgestellte Menge löschen:
        CompProvidingDetailLine_LT.Reset();
        CompProvidingDetailLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
        if CompProvidingDetailLine_LT.FindSet(true) then
            repeat
                ComponentProvidingLine_LT.Get(CompProvidingDetailLine_LT."Document No.", CompProvidingDetailLine_LT."Document Line No.");
                PurchaseComponentLine_LT.Get(CompProvidingDetailLine_LT."Purch. Comp. Document Type",
                                              CompProvidingDetailLine_LT."Purch. Comp. Document No.",
                                              CompProvidingDetailLine_LT."Purch. Comp. Document Line No.",
                                              CompProvidingDetailLine_LT."Purch. Comp. Line No.");
                PurchaseComponentLine_LT.TestField("Item No.", ComponentProvidingLine_LT."Item No.");
                PurchaseComponentLine_LT.TestField("Variant Code", ComponentProvidingLine_LT."Variant Code");

                PurchaseComponentLine_LT.Validate("Additional Prov. Qty.", 0);

                OnBeforeCancelRegistrationSingleLine(PurchaseComponentLine_LT);

                RebuildPurchaseComponentLineAfterUndo(ComponentProvidingHeader_PT."No.", PurchaseComponentLine_LT);
                CompProvidingDetailLine_LT."Direct Provided Qty." := 0;
                CompProvidingDetailLine_LT."Transfer Qty. Planned" := 0;
                CompProvidingDetailLine_LT."Transfer Qty. Posted" := 0;
                CompProvidingDetailLine_LT."Posted Quantity" := 0;
                CompProvidingDetailLine_LT.Modify();
                PurchaseComponentLine_LT."In Providing Document" := true;
                PurchaseComponentLine_LT.Modify();
            until CompProvidingDetailLine_LT.Next() = 0;

        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
        if ComponentProvidingLine_LT.FindSet() then
            repeat
                ComponentProvidingMgt_LC.UpdateDetailAdditionalQtyPreview(ComponentProvidingLine_LT);
            until ComponentProvidingLine_LT.Next() = 0;

        //### Status zurücksetzen:
        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
        ComponentProvidingLine_LT.ModifyAll("Providing Registered", false);

        ComponentProvidingHeader_LT.Get(ComponentProvidingHeader_PT."No.");
        ComponentProvidingHeader_LT."Providing Registered" := false;
        ComponentProvidingHeader_LT.Modify();
        OnAfterUndoRegistration(ComponentProvidingHeader_LT);
    end;

    internal procedure CheckBeforeCallRegistration(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    begin
        CheckLotTracking(BETFNComponentProvidingHdr);

        BETFNComponentProvidingHdr.TestField("Shipment Date");

        ContainsSinglePurchOrder(BETFNComponentProvidingHdr);

        CheckAvailableInventory(BETFNComponentProvidingHdr);
    end;

    local procedure CheckLotTracking(BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    var
        BETFNComponentProvidingLn: Record "BET FN Component Providing Ln";
        ItemTrackingIncompleteErr: Label 'Item tracking is incomplete in line %1. Required quantity: %2, assigned quantity: %3.', Comment = '%1 = Line No.; %2 = Required Qty. Base; %3 = Assigned Qty. Base';
    begin
        BETFNComponentProvidingLn.SetRange("Document No.", BETFNComponentProvidingHdr."No.");
        if BETFNComponentProvidingLn.FindSet(false) then
            repeat
                if not BETFNComponentProvidingLn.HasLotItemTracking() then
                    continue;

                if BETFNComponentProvidingLn.GetItemTrackingRequiredQtyBase() = 0 then
                    continue;

                if BETFNComponentProvidingLn.IsItemTrackingComplete() then
                    continue;

                Error(
                    ItemTrackingIncompleteErr,
                    BETFNComponentProvidingLn."Line No.",
                    BETFNComponentProvidingLn.GetItemTrackingRequiredQtyBase(),
                    BETFNComponentProvidingLn.GetItemTrackingAssignedQtyBase());
            until BETFNComponentProvidingLn.Next() = 0;
    end;

    local procedure GetComponentIdentifier(ComponentProvidingLine: Record "BET FN Component Providing Ln"): Text[100]
    begin
        if ComponentProvidingLine."Item No. 2" <> '' then
            exit(ComponentProvidingLine."Item No. 2");

        if ComponentProvidingLine."Item No." <> '' then
            exit(ComponentProvidingLine."Item No.");

        exit(ComponentProvidingLine.Description);
    end;

    local procedure RebuildPurchaseComponentLineAfterUndo(UndoneDocumentNo: Code[20]; var PurchaseComponentLine: Record "BET FN Purchase Component Line")
    var
        CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln";
        TempReservationEntry: Record "Reservation Entry" temporary;
        DirectProvidedQty: Decimal;
        TotalAdditionalQty: Decimal;
        TotalProvidedQty: Decimal;
        TrackingQtyBase: Decimal;
        EntryNo: Integer;
    begin
        CompProvidingDetailLine.SetRange("Purch. Comp. Document Type", PurchaseComponentLine."Document Type");
        CompProvidingDetailLine.SetRange("Purch. Comp. Document No.", PurchaseComponentLine."Document No.");
        CompProvidingDetailLine.SetRange("Purch. Comp. Document Line No.", PurchaseComponentLine."Document Line No.");
        CompProvidingDetailLine.SetRange("Purch. Comp. Line No.", PurchaseComponentLine."Line No.");
        if CompProvidingDetailLine.FindSet() then
            repeat
                if not IncludeRegisteredPurchaseComponentDetailLine(CompProvidingDetailLine, UndoneDocumentNo) then
                    continue;

                DirectProvidedQty := CompProvidingDetailLine."Direct Provided Qty." - CompProvidingDetailLine."Additional Prov. Qty.";
                if DirectProvidedQty < 0 then
                    DirectProvidedQty := 0;

                TotalProvidedQty += DirectProvidedQty + CompProvidingDetailLine."Posted Quantity";
                TotalAdditionalQty += CompProvidingDetailLine."Additional Prov. Qty.";
                AddPurchaseComponentTrackingFromDetailLine(TempReservationEntry, EntryNo, TrackingQtyBase, PurchaseComponentLine, CompProvidingDetailLine);
            until CompProvidingDetailLine.Next() = 0;

        PurchaseComponentLine.Validate("Quantity Provided", TotalProvidedQty);
        PurchaseComponentLine.Validate("Additional Prov. Qty.", TotalAdditionalQty);
        PurchaseComponentLine.RegisterItemTrackingFromReservationEntries(TempReservationEntry, TrackingQtyBase);
    end;

    local procedure IncludeRegisteredPurchaseComponentDetailLine(CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln"; UndoneDocumentNo: Code[20]): Boolean
    var
        OtherComponentProvidingHeader: Record "BET FN Component Providing Hdr";
    begin
        if CompProvidingDetailLine."Document No." = UndoneDocumentNo then
            exit(false);

        if not OtherComponentProvidingHeader.Get(CompProvidingDetailLine."Document No.") then
            exit(false);

        exit(OtherComponentProvidingHeader."Providing Registered" and (not OtherComponentProvidingHeader.Canceled));
    end;

    local procedure AddPurchaseComponentTrackingFromDetailLine(var TempReservationEntry: Record "Reservation Entry" temporary; var EntryNo: Integer; var TrackingQtyBase: Decimal; PurchaseComponentLine: Record "BET FN Purchase Component Line"; CompProvidingDetailLine: Record "BET FN Component Prov Dtl Ln")
    var
        LineTrackingQtyBase: Decimal;
    begin
        if CompProvidingDetailLine."Lot No." = '' then
            exit;

        PurchaseComponentLine.TestField("Qty. per Unit of Measure");
        LineTrackingQtyBase := Round((CompProvidingDetailLine."Quantity Provided" + CompProvidingDetailLine."Additional Prov. Qty.") * PurchaseComponentLine."Qty. per Unit of Measure", 0.00001);
        if LineTrackingQtyBase <= 0 then
            exit;

        EntryNo += 1;
        TempReservationEntry.Init();
        TempReservationEntry."Entry No." := EntryNo;
        TempReservationEntry.Positive := false;
        TempReservationEntry."Lot No." := CompProvidingDetailLine."Lot No.";
        TempReservationEntry."Quantity (Base)" := -LineTrackingQtyBase;
        TempReservationEntry.Insert();

        TrackingQtyBase += LineTrackingQtyBase;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferHeader(var TransferHeader: Record "Transfer Header"; BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferLine(var TransferLine: Record "Transfer Line"; BETFNComponentProvidingLn: Record "BET FN Component Providing Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateComponentLines(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateComponentLines(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCancelRegistrationSingleLine(var BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRegisterDocument(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterRegisterDocument(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertTransferHeader(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; var BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; var TransferHeader: Record "Transfer Header"; var NextLineNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertTransferLine(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; var BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; varTransferHeader: Record "Transfer Header"; var NextLineNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyComponentProvidingHeader(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUndoRegistration(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; var AskConfirm: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUndoRegistration(var BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessAdditionalQty(ComponentProvidingLine_PT: Record "BET FN Component Providing Ln"; var IsHandled: Boolean)
    begin
    end;

}

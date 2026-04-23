/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407732 "BET FN Register Component Prov"
{
    Access = Public;
    TableNo = "BET FN Component Providing Hdr";
    Permissions = tabledata "BET FN Component Prov Dtl Ln" = r,
                      tabledata "BET FN Component Providing Hdr" = rm,
                      tabledata "BET FN Component Providing Ln" = rm,
                      tabledata "BET FN Providing Setup" = r,
                      tabledata "BET FN Purchase Component Line" = rm,
                      tabledata "Location" = r,
                      tabledata "Transfer Header" = rimd,
                      tabledata "Transfer Line" = rmi,
                      tabledata "Transfer Shipment Header" = r,
                      tabledata "Purchase Header" = r,
                      tabledata Item = r,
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

        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
        if ComponentProvidingLine_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(ComponentProvidingLine_LT.Count(), RegisterDocumentLbl);
            Clear(TransferHeader_LT);

            repeat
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

                //Bereitstellung reservieren
                UpdateComponentLines(ComponentProvidingLine_LT);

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
    end;

    local procedure UpdateComponentLines(ComponentProvidingLine_PT: Record "BET FN Component Providing Ln")
    var
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
        QuantityRest_L: Decimal;
        QuantityToProvideTooLargeErr: Label 'Quantity to provide is too large for component "%1" (colour: %2, size: %3).', Comment = '%1 %2 %3';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdateComponentLines(ComponentProvidingLine_PT, IsHandled);
        if IsHandled then
            exit;

        if ComponentProvidingLine_PT."Canceled" then
            exit;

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
                if (ComponentProvidingLine_PT."Quantity to Provide (Base)" <> 0) or (QuantityRest_L > 0) then
                    if PurchaseComponentLine_LT."Outstanding Quantity (Base)" >= QuantityRest_L then begin
                        PurchaseComponentLine_LT.Validate("Quantity Provided", PurchaseComponentLine_LT."Quantity Provided" + (QuantityRest_L * PurchaseComponentLine_LT."Qty. per Unit of Measure"));
                        QuantityRest_L := 0;
                    end else begin
                        QuantityRest_L -= PurchaseComponentLine_LT."Outstanding Quantity (Base)";
                        PurchaseComponentLine_LT.Validate("Quantity Provided", PurchaseComponentLine_LT."Quantity Provided" + PurchaseComponentLine_LT."Outstanding Quantity");
                    end;
                PurchaseComponentLine_LT."In Providing Document" := false;
                PurchaseComponentLine_LT.Modify();
            until CompProvidingDetailLine_LT.Next() = 0;

        if QuantityRest_L > 0 then
            Error(QuantityToProvideTooLargeErr, ComponentProvidingLine_PT."Item No. 2", ComponentProvidingLine_PT.Colour, ComponentProvidingLine_PT.Size);

        IsHandled := false;
        OnBeforeProcessAdditionalQty(ComponentProvidingLine_PT, IsHandled);
        if not IsHandled then
            BETFNComponentProvidingMgt.ProcessAdditionalQty(ComponentProvidingLine_PT);

        OnAfterUpdateComponentLines(ComponentProvidingLine_PT);
    end;

    // TODO-KBS-2.0...
    //local procedure CheckLotNos(BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    //var
    //BETFNComponentProvidingLn: Record "BET FN Component Providing Ln";
    //Item: Record Item;
    //MissingLotNoErr: Label 'Missing lot number in line %1 !', Comment = '%1 = Line No.';
    //begin
    //    BETFNComponentProvidingLn.Reset();
    //    BETFNComponentProvidingLn.SetRange("Document No.", BETFNComponentProvidingHdr."No.");
    //    if BETFNComponentProvidingLn.FindSet(false) then
    //        repeat
    //            Item.Get(BETFNComponentProvidingLn."Item No.");
    //            if (Item."Lot Nos." <> '') and (BETFNComponentProvidingLn."Lot No." = '') then
    //                Error(MissingLotNoErr, BETFNComponentProvidingLn."Line No.");
    //        until BETFNComponentProvidingLn.Next() = 0;
    //end;
    // ...TODO-KBS-2.0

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

                PurchaseComponentLine_LT."Additional Prov. Qty." := 0;

                OnBeforeCancelRegistrationSingleLine(PurchaseComponentLine_LT);

                if PurchaseComponentLine_LT."Quantity Provided" <> 0 then begin
                    PurchaseComponentLine_LT.Validate("Quantity Provided", PurchaseComponentLine_LT."Quantity Provided" - CompProvidingDetailLine_LT."Quantity Provided");
                    if PurchaseComponentLine_LT."Quantity Provided" < 0 then
                        PurchaseComponentLine_LT.Validate("Quantity Provided", 0);
                end;
                PurchaseComponentLine_LT."In Providing Document" := true;
                PurchaseComponentLine_LT.Modify();
            until CompProvidingDetailLine_LT.Next() = 0;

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
        // alle chargenpflichtigen Artikel müssen eine Charge eingetragen haben:
        //CheckLotNos(BETFNComponentProvidingHdr);      // TODO-KBS-2.0

        BETFNComponentProvidingHdr.TestField("Shipment Date");

        ContainsSinglePurchOrder(BETFNComponentProvidingHdr);

        CheckAvailableInventory(BETFNComponentProvidingHdr);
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


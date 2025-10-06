/// <summary>
/// [warehouse-shipment]
/// Modules: [pmde] 
/// </summary>
codeunit 5138677 "BET FN Whse Shpt Rlse Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Export Handler" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Package Header" = r,
                      tabledata "Customer" = r,
                      tabledata "Sales & Receivables Setup" = r,
                      tabledata "Warehouse Shipment Header" = rm,
                      tabledata "Warehouse Shipment Line" = rm,
                      tabledata "Whse. Pick Request" = rd;

    /// <summary>
    /// CheckCreditLimit_FN.
    /// </summary>
    /// <param name="WhseShptHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    procedure CheckCreditLimit_FN(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    var
        Cust_LT: Record Customer;
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
        WhseShipmentLine_LT: Record "Warehouse Shipment Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UsedCreditLimit_L: Decimal;
    begin
        // Prüfung Kreditlimit - aus COD7310.
        WhseShptHeader_PT."BET FN Blocked" := false;
        WhseShptHeader_PT.Modify();

        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Skip Whse. Ship. Credit Limit" then
            exit;

        SalesReceivablesSetup_LT.Get();
        if SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"No Warning" then
            exit;

        if (WhseShptHeader_PT."BET FN Destination Type" = WhseShptHeader_PT."BET FN Destination Type"::Customer) and
          Cust_LT.Get(WhseShptHeader_PT."BET FN Bill-to Customer No.")
        then begin
            WhseShptHeader_PT."BET FN Credit Limit Excdg Pctg" := 0;
            WhseShptHeader_PT."BET FN Due Balance" := false;
            // WhseShptHeader_PT.Blocked := false;
            UsedCreditLimit_L := 0;

            // Überfälliger Saldo
            Cust_LT.SetFilter("Date Filter", '..%1', WorkDate() - BETFNFashionSetup."Overdue Tolerance Days");
            Cust_LT.CalcFields("Balance Due (LCY)");
            if Cust_LT."Balance Due (LCY)" > 0 then
                WhseShptHeader_PT."BET FN Due Balance" := true;

            // Credit Limit
            if Cust_LT."Credit Limit (LCY)" <> 0 then begin  // 0 = unlimited

                Cust_LT.SetRange(Cust_LT."Date Filter");
                Cust_LT.CalcFields("Balance (LCY)", "Shipped Not Invoiced (LCY)");

                // This shipment
                WhseShptHeader_PT.CalcFields("BET FN Total Amount LCY");

                // All released Shipments
                WhseShipmentLine_LT.Reset();
                WhseShipmentLine_LT.SetCurrentKey("Destination No.", "Destination Type", "Source Type", "Source Subtype", "BET FN Header Status");
                WhseShipmentLine_LT.SetRange("Source Type", WhseShptHeader_PT."BET FN Source Type");
                WhseShipmentLine_LT.SetRange("Source Subtype", WhseShptHeader_PT."BET FN Source Subtype");
                WhseShipmentLine_LT.SetRange("Destination Type", WhseShptHeader_PT."BET FN Destination Type");
                WhseShipmentLine_LT.SetRange("BET FN Bill-to Customer No.", WhseShptHeader_PT."BET FN Bill-to Customer No.");
                WhseShipmentLine_LT.SetRange(WhseShipmentLine_LT."BET FN Header Status", WhseShipmentLine_LT."BET FN Header Status"::Released);
                if not WhseShipmentLine_LT.IsEmpty() then begin
                    WhseShipmentLine_LT.CalcSums("BET FN Amount LCY");
                    UsedCreditLimit_L := WhseShipmentLine_LT."BET FN Amount LCY";
                end;

                UsedCreditLimit_L := UsedCreditLimit_L + Cust_LT."Balance (LCY)" + Cust_LT."Shipped Not Invoiced (LCY)";

                if WhseShptHeader_PT.Status = WhseShptHeader_PT.Status::Open then  // only if recalc
                    UsedCreditLimit_L := UsedCreditLimit_L + WhseShptHeader_PT."BET FN Total Amount LCY";

                if Cust_LT."Credit Limit (LCY)" < UsedCreditLimit_L then
                    WhseShptHeader_PT."BET FN Credit Limit Excdg Pctg" := (UsedCreditLimit_L / Cust_LT."Credit Limit (LCY)" * 100) - 100;
            end;
            if (SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"Both Warnings")
                or (SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"Credit Limit") then
                if WhseShptHeader_PT."BET FN Credit Limit Excdg Pctg" > 0 then
                    WhseShptHeader_PT."BET FN Blocked" := true;


            if (SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"Both Warnings")
                or (SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"Overdue Balance") then
                if WhseShptHeader_PT."BET FN Due Balance" then
                    WhseShptHeader_PT."BET FN Blocked" := true;
            // statt:
            //  if WhseShptHeader_PT."Due Balance" OR (WhseShptHeader_PT."Credit Limit Exceeding %" > 0) then
            //    WhseShptHeader_PT.Blocked := true
            //  else
            //    WhseShptHeader_PT.Blocked := false;
            WhseShptHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// CheckIsBlocked.
    /// </summary>
    /// <param name="WhseShptHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    [Obsolete('Will be replaced, is moving into BETFNWhsePostShptFuncs.Codeunit.al', '24.4')]
    procedure CheckIsBlocked(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    var
        ErrorMessage: Text;
        WhseShipmentCannotBeReleasedErr: Label 'Warehouse Shipment %1 can not be released. Credit Limit of Customer %2 will be exceed.', Comment = '%1: Number %2: Customer name';
    begin
        // Prüfen ob durch Kreditlimit gesperrt
        if WhseShptHeader_PT."BET FN Blocked" then begin
            ErrorMessage := 'BET FN Blocked:' + StrSubstNo(WhseShipmentCannotBeReleasedErr, WhseShptHeader_PT."No.", WhseShptHeader_PT."BET FN Customer Name");
            Error(ErrorMessage);
        end;
    end;

    /// <summary>
    /// SendEdiOUTDocuments_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    [Obsolete('#37985 Pending removal - not used anywhere (will be removed on version 29.0)', '26.1')]
    procedure SendEdiOUTDocuments_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // OUT ORDRSP Erstellung
        EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Warehouse Shipment Header",
                                                    0,
                                                    WarehouseShipmentHeader_PT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    Enum::"BET FN EDI OUT Processing Type"::"Whse. Shipment Creation");
    end;

    /// <summary>
    /// FillFNFieldsOnRelease.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="WarehouseShipmentLine_PT">VAR Record "Warehouse Shipment Line".</param>
    procedure FillFNFieldsOnRelease(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        IsHandled: Boolean;
    begin
        OnBeforeFillFNFieldsOnRelease(WarehouseShipmentHeader_PT, WarehouseShipmentLine_PT, IsHandled);
        if IsHandled then
            exit;

        FashionSetup_LT.Get();

        // FN Felder bei Release füllen
        WarehouseShipmentLine_PT.FindSet(true);
        repeat
            if FashionSetup_LT."Init. Whse. Qty. to Ship" then
                WarehouseShipmentLine_PT.Validate("Qty. to Ship", 0);
            WarehouseShipmentLine_PT."BET FN Header Status" := WarehouseShipmentHeader_PT.Status;
            WarehouseShipmentLine_PT.Modify();
        until WarehouseShipmentLine_PT.Next() = 0;
    end;

    /// <summary>
    /// FillFNFieldsOnReopen.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    procedure FillFNFieldsOnReopen(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        IsHandled: Boolean;
    begin
        // FN Felder bei Reopen füllen
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        WarehouseShipmentLine_LT.SetFilter(Quantity, '<>0');

        IsHandled := false;
        OnFillFnFieldsOnReopenBeforeFindWhseShpLn(WarehouseShipmentHeader_PT, WarehouseShipmentLine_LT, IsHandled);
        if IsHandled then
            exit;

        WarehouseShipmentLine_LT.FindSet(true);
        repeat
            IsHandled := false;
            OnFillFNFieldsOnReopenBeforeValidateQtyToShip(WarehouseShipmentHeader_PT, WarehouseShipmentLine_LT, IsHandled);
            if not IsHandled then
                WarehouseShipmentLine_LT.Validate("Qty. to Ship", 0);
            WarehouseShipmentLine_LT."BET FN Header Status" := WarehouseShipmentHeader_PT.Status;
            WarehouseShipmentLine_LT.Modify();
        until WarehouseShipmentLine_LT.Next() = 0;

        WarehouseShipmentHeader_PT."BET FN Credit Limit Excdg Pctg" := 0;
        WarehouseShipmentHeader_PT."BET FN Due Balance" := false;
        WarehouseShipmentHeader_PT."BET FN Blocked" := false;
        WarehouseShipmentHeader_PT.Modify();
    end;

    /// <summary>
    /// CheckIfPackagesExists_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    procedure CheckIfPackagesExists_FN(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageHeader_LT: Record "BET FN Package Header";
        PackageExistsErr: Label 'Reopen not possible, packages exists.';
    begin
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        if not PackageHeader_LT.IsEmpty() then
            Error(PackageExistsErr);
    end;

    /// <summary>
    /// ReleaseWhsShipmInBatch_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="AskConfirm_P">Boolean.</param>
    procedure ReleaseWhsShipmInBatch_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskConfirm_P: Boolean)
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        WhseShipmentRelease_LC: Codeunit "Whse.-Shipment Release";
        ReleaseWhseShipmentLbl: Label 'Release Whs. Shipment';
        ReleaseWhseShipmentsInBatchQst: Label 'Would you like to release %1 whs. shipments in batch?', Comment = '%1';
    begin
        // WA feigeben (Auswahl)
        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(ReleaseWhseShipmentsInBatchQst, WarehouseShipmentHeader_PT.Count()), false) then
                exit;

        WarehouseShipmentHeader_PT.FindSet(true);
        DialogMgt_LC.OpenDialog(WarehouseShipmentHeader_PT.Count(), ReleaseWhseShipmentLbl);
        repeat
            DialogMgt_LC.UpdateDialog(1);
            Clear(WhseShipmentRelease_LC);
            WhseShipmentRelease_LC.SetSuppressCommit(true);
            WhseShipmentRelease_LC.Release(WarehouseShipmentHeader_PT);
            Commit();
        until WarehouseShipmentHeader_PT.Next() = 0;
        DialogMgt_LC.CloseDialog();
    end;

    /// <summary>
    /// ReopenWhsShipmInBatch_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="AskConfirm_P">Boolean.</param>
    procedure ReopenWhsShipmInBatch_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskConfirm_P: Boolean)
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        WhseShipmentRelease_LC: Codeunit "Whse.-Shipment Release";
        ReopenWhseShipmentLbl: Label 'Reopen Whs. Shipment';
        ReopenWhseShipmentsInBatchQst: Label 'Would you like to reopen %1 whs. shipments in batch?', Comment = '%1';
    begin
        // WA Status zurücksetzen (Auswahl)
        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(ReopenWhseShipmentsInBatchQst, WarehouseShipmentHeader_PT.Count()), false) then
                exit;

        WarehouseShipmentHeader_PT.FindSet(true);
        DialogMgt_LC.OpenDialog(WarehouseShipmentHeader_PT.Count(), ReopenWhseShipmentLbl);
        repeat
            DialogMgt_LC.UpdateDialog(1);
            Clear(WhseShipmentRelease_LC);
            WhseShipmentRelease_LC.SetSuppressCommit(true);
            WhseShipmentRelease_LC.Reopen(WarehouseShipmentHeader_PT);
            Commit();
        until WarehouseShipmentHeader_PT.Next() = 0;
        DialogMgt_LC.CloseDialog();
    end;

    #region [pmde]

    /// <summary>
    /// CheckAndCalculatePickingTypInWhseShipment.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    procedure CheckAndCalculatePickingTypInWhseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        MDEMulitPickWhseMgt_LC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        MDEOneItemPickWhseMgt_LC: Codeunit "BET FN MDE One ItemPickWhseMgt";
    begin
        //ein artikel
        MDEOneItemPickWhseMgt_LC.CheckAndCalculatePickingTypInWhseShipment(WarehouseShipmentHeader_PT);

        //Multi
        MDEMulitPickWhseMgt_LC.CheckAndCalculatePickingTypInWhseShipment(WarehouseShipmentHeader_PT);
    end;

    #endregion [pmde]

    /// <summary>
    /// Checks and deletes existing Whse Pick Rqst.
    /// </summary>
    /// <param name="WhseShipmentHeader"></param>
    internal procedure CheckAndDeleteExistingWhsePickRqst(WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhsePickRequest: Record "Whse. Pick Request";
    begin
        WhsePickRequest.Reset();
        WhsePickRequest.SetCurrentKey("Document No.", "Document Type", Status);
        WhsePickRequest.SetRange("Document Type", WhsePickRequest."Document Type"::Shipment);
        WhsePickRequest.SetRange("Document No.", WarehouseShipmentHeader."No.");
        WhsePickRequest.SetRange(Status, WhsePickRequest.Status::Open);
        if not WhsePickRequest.IsEmpty() then
            WhsePickRequest.DeleteAll(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFillFnFieldsOnReopenBeforeFindWhseShpLn(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillFNFieldsOnRelease(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFillFNFieldsOnReopenBeforeValidateQtyToShip(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;
}


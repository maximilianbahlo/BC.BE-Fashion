codeunit 5138677 "Whse.-Shipment Rele. Functions"
{
    // beterna SKe 11.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckCreditLimit_FN(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    var
        Cust_LT: Record Customer;
        WhseShipmentLine_LT: Record "Warehouse Shipment Line";
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
        UsedCreditLimit_L: Decimal;
    begin
        //beterna SKe 11.07.2019
        // Prüfung Kreditlimit - aus COD7310.

        // BEDAV USC 30.01.2017...
        WhseShptHeader_PT.Blocked := false;
        WhseShptHeader_PT.Modify();
        // ...BEDAV USC 30.01.2017

        SalesReceivablesSetup_LT.Get();
        if SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"No Warning" then
            exit;

        if (WhseShptHeader_PT."Destination Type" = WhseShptHeader_PT."Destination Type"::Customer) and
          Cust_LT.Get(WhseShptHeader_PT."Destination No.")
        then begin
            WhseShptHeader_PT."Credit Limit Exceeding %" := 0;
            WhseShptHeader_PT."Due Balance" := false;
            // WhseShptHeader_PT.Blocked := FALSE;
            UsedCreditLimit_L := 0;

            // Überfälliger Saldo
            Cust_LT.SetFilter("Date Filter", '..%1', WorkDate() - 5);    // 5 Toleranztage
            Cust_LT.CalcFields("Balance Due (LCY)");
            if Cust_LT."Balance Due (LCY)" > 0 then
                WhseShptHeader_PT."Due Balance" := true;

            // Credit Limit
            if Cust_LT."Credit Limit (LCY)" <> 0 then begin  // 0 = unlimited

                Cust_LT.SetRange(Cust_LT."Date Filter");
                Cust_LT.CalcFields("Balance (LCY)", "Shipped Not Invoiced (LCY)");

                // This shipment
                WhseShptHeader_PT.CalcFields("Total Amount (LCY)");

                // All released Shipments
                WhseShipmentLine_LT.Reset();
                WhseShipmentLine_LT.SetCurrentKey("Destination No.", "Destination Type", "Source Type", "Source Subtype", "Header Status");
                WhseShipmentLine_LT.SetRange("Source Type", WhseShptHeader_PT."Source Type");
                WhseShipmentLine_LT.SetRange("Source Subtype", WhseShptHeader_PT."Source Subtype");
                WhseShipmentLine_LT.SetRange("Destination Type", WhseShptHeader_PT."Destination Type");
                WhseShipmentLine_LT.SetRange("Destination No.", WhseShptHeader_PT."Destination No.");
                WhseShipmentLine_LT.SetRange(WhseShipmentLine_LT."Header Status", WhseShipmentLine_LT."Header Status"::Released);
                if WhseShipmentLine_LT.Find('-') then begin
                    WhseShipmentLine_LT.CalcSums("Amount (LCY)");
                    UsedCreditLimit_L := WhseShipmentLine_LT."Amount (LCY)";
                end;

                UsedCreditLimit_L := UsedCreditLimit_L + Cust_LT."Balance Due (LCY)" + Cust_LT."Shipped Not Invoiced (LCY)";

                if WhseShptHeader_PT.Status = WhseShptHeader_PT.Status::Open then  // only if recalc
                    UsedCreditLimit_L := UsedCreditLimit_L + WhseShptHeader_PT."Total Amount (LCY)";

                if Cust_LT."Credit Limit (LCY)" < UsedCreditLimit_L then
                    WhseShptHeader_PT."Credit Limit Exceeding %" := (UsedCreditLimit_L / Cust_LT."Credit Limit (LCY)" * 100) - 100;
            end;

            // BEDAV USC 30.01.2017...
            if (SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"Both Warnings")
                or (SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"Credit Limit") then
                if WhseShptHeader_PT."Credit Limit Exceeding %" > 0 then
                    WhseShptHeader_PT.Blocked := true;

            if (SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"Both Warnings")
                or (SalesReceivablesSetup_LT."Credit Warnings" = SalesReceivablesSetup_LT."Credit Warnings"::"Overdue Balance") then
                if WhseShptHeader_PT."Due Balance" then
                    WhseShptHeader_PT.Blocked := true;
            // statt:
            //  IF WhseShptHeader_PT."Due Balance" OR (WhseShptHeader_PT."Credit Limit Exceeding %" > 0) THEN
            //    WhseShptHeader_PT.Blocked := TRUE
            //  ELSE
            //    WhseShptHeader_PT.Blocked := FALSE;
            // ...BEDAV USC 30.01.2017
            WhseShptHeader_PT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIsBlocked(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    var
        MyNotification_L: Notification;
        WhseShipmentCannotBeReleasedErr: Label 'Warehouse Shipment %1 can not be released.\Credit Limit of Customer %2 will be exceed.', Comment = '%1';
    begin
        // beterna SKe 11.07.2019
        // Prüfen ob durch Kreditlimit gesperrt
        if WhseShptHeader_PT.Blocked then begin
            MyNotification_L.Message := StrSubstNo(WhseShipmentCannotBeReleasedErr, WhseShptHeader_PT."No.", WhseShptHeader_PT."Customer Name");
            MyNotification_L.Scope := NotificationScope::LocalScope;
            MyNotification_L.Send();
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckPrepaymentNecessary(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    var
        MyNotification_L: Notification;
        WhseShipmentCannotBeReleasedErr: Label 'Warehouse Shipment %1 can not be released.\Prepayment was not advanced.', Comment = '%1';
    begin
        // beterna SKe 11.07.2019
        // Prüfung Vorauskasse notwendig
        if WhseShptHeader_PT."Prepayment Necessary" then
            if not WhseShptHeader_PT."Advance Prepayments" then begin
                MyNotification_L.Message := StrSubstNo(WhseShipmentCannotBeReleasedErr, WhseShptHeader_PT."No.");
                MyNotification_L.Scope := NotificationScope::LocalScope;
                MyNotification_L.Send();
            end;
    end;

    [Scope('OnPrem')]
    procedure SendEdiOUTDocuments_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        EDIExportHandler_LT: Record "EDI Export Handler";
        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
    begin
        // beterna SKe 11.07.2019
        // OUT ORDRSP Erstellung
        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Warehouse Shipment Header",
                                                    0,
                                                    WarehouseShipmentHeader_PT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    2);
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsOnRelease(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 11.07.2019
        // FN Felder bei Release füllen
        WarehouseShipmentLine_PT.FindSet(true, false);
        repeat
            FashionSetup_LT.Get();
            if FashionSetup_LT."Init. Whse. Qty. to Ship" then
                WarehouseShipmentLine_PT.Validate("Qty. to Ship", 0);
            WarehouseShipmentLine_PT."Header Status" := WarehouseShipmentHeader_PT.Status;
            WarehouseShipmentLine_PT.Modify();
        until WarehouseShipmentLine_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsOnReopen(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        // beterna SKe 11.07.2019
        // FN Felder bei Reopen füllen
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        WarehouseShipmentLine_LT.SetFilter(Quantity, '<>0');
        WarehouseShipmentLine_LT.FindSet(true, false);
        repeat
            WarehouseShipmentLine_LT.Validate("Qty. to Ship", 0);
            WarehouseShipmentLine_LT."Header Status" := WarehouseShipmentHeader_PT.Status;
            WarehouseShipmentLine_LT.Modify();
        until WarehouseShipmentLine_LT.Next() = 0;

        WarehouseShipmentHeader_PT."Credit Limit Exceeding %" := 0;
        WarehouseShipmentHeader_PT."Due Balance" := false;
        WarehouseShipmentHeader_PT.Blocked := false;
        WarehouseShipmentHeader_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CheckIfPackagesExists_FN(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageHeader_LT: Record "Package Header";
        PackageExistsErr: Label 'Reopen not possible, packages exists.';
    begin
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_PT."No.");
        if not PackageHeader_LT.IsEmpty() then
            Error(PackageExistsErr);
    end;

    [Scope('OnPrem')]
    procedure ReleaseWhsShipmInBatch_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskConfirm_P: Boolean)
    var
        WhseShipmentRelease_LC: Codeunit "Whse.-Shipment Release";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        ReleaseWhseShipmentsInBatchQst: Label 'Would you like to release %1 whs. shipments in batch?', Comment = '%1';
        ReleaseWhseShipmentLbl: Label 'Release Whs. Shipment';
    begin
        // Fashion BEDAV SF 18.02.16
        // WA feigeben (Auswahl)
        if AskConfirm_P then
            if not Confirm(StrSubstNo(ReleaseWhseShipmentsInBatchQst, WarehouseShipmentHeader_PT.Count())) then
                exit;

        WarehouseShipmentHeader_PT.FindSet(true, false);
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

    [Scope('OnPrem')]
    procedure ReopenWhsShipmInBatch_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskConfirm_P: Boolean)
    var
        WhseShipmentRelease_LC: Codeunit "Whse.-Shipment Release";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        ReopenWhseShipmentsInBatchQst: Label 'Would you like to reopen %1 whs. shipments in batch?', Comment = '%1';
        ReopenWhseShipmentLbl: Label 'Reopen Whs. Shipment';
    begin
        // Fashion BEDAV SF 18.02.16
        // WA Status zurücksetzen (Auswahl)
        if AskConfirm_P then
            if not Confirm(StrSubstNo(ReopenWhseShipmentsInBatchQst, WarehouseShipmentHeader_PT.Count())) then
                exit;

        WarehouseShipmentHeader_PT.FindSet(true, false);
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
}


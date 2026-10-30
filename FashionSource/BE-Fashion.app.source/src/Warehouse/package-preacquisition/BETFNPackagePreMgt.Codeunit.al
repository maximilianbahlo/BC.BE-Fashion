codeunit 5581063 "BET FN Package Pre. Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Package Pre. Int. P." = rd,
        tabledata "BET FN Package Pre. Purch. O." = rmid,
        tabledata "BET FN Package Pre. Setup" = r,
        tabledata "BET FN Package Pre. Variant" = rmid,
        tabledata "BET FN Package Preacqu. Header" = rm,
        tabledata "BET FN Package Preacqu. Line" = rd,
        tabledata "BET FN Package Preacqu. Lot" = rmid,
        tabledata "BET FN Package Preacqu. Unit" = rmid,
        tabledata "BET FN Size Runs Total" = r,
        tabledata "BET FN Sizes Assigned" = r,
        tabledata "BET FN Whse. Receipt P. Header" = i,
        tabledata "BET FN Whse. Receipt P. Line" = i,
        tabledata "Purchase Line" = r,
        tabledata "Vendor" = r;

    procedure AssignPurchaseOrders(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.";
        TempBETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O." temporary;
        TempBETFNPackagePrePurchO2: Record "BET FN Package Pre. Purch. O." temporary;
        BETFNPackagePreacquHeader2: Record "BET FN Package Preacqu. Header";
        PurchaseLine: Record "Purchase Line";
        BETFNPackagePrePOTemp: Page "BET FN Package Pre. P. O. Temp";
        StatusErr: Label 'To assign purchase orders the document must be in status %1 or %2.', Comment = '%1 %2';
    begin
        BETFNPackagePreacquHeader.TestField("No.");
        BETFNPackagePreacquHeader.TestField("Item No.");
        if not (BETFNPackagePreacquHeader.Status in [BETFNPackagePreacquHeader.Status::Open, BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned"]) then
            Error(StatusErr, Format(BETFNPackagePreacquHeader.Status::Open), Format(BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned"));

        OnAssignPurchaseOrdersChecks(BETFNPackagePreacquHeader);

        if not TempBETFNPackagePrePurchO.IsTemporary() then
            Error('');
        TempBETFNPackagePrePurchO.Reset();
        TempBETFNPackagePrePurchO.DeleteAll(false);

        if not TempBETFNPackagePrePurchO2.IsTemporary() then
            Error('');
        TempBETFNPackagePrePurchO2.Reset();
        TempBETFNPackagePrePurchO2.DeleteAll(false);

        // Restbestellmengenzeilen finden und gruppiert nach Bestellnr. merken
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey(Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Document Type", "Expected Receipt Date");
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        if BETFNPackagePreacquHeader."Purchase Order No." <> '' then
            PurchaseLine.SetRange("Document No.", BETFNPackagePreacquHeader."Purchase Order No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", BETFNPackagePreacquHeader."Item No.");
        PurchaseLine.SetRange("Buy-from Vendor No.", BETFNPackagePreacquHeader."Vendor No.");
        case BETFNPackagePreacquHeader."Quantity Type" of
            BETFNPackagePreacquHeader."Quantity Type"::"Single Quantity":
                PurchaseLine.SetRange("BET FN Lot Code", '');
            BETFNPackagePreacquHeader."Quantity Type"::Lot:
                PurchaseLine.SetFilter("BET FN Lot Code", '<>%1', '');
        end;
        OnAssignPurchaseOrdersFilterPurchaseLine(PurchaseLine, BETFNPackagePreacquHeader);
        if PurchaseLine.FindSet(false) then
            repeat
                if PurchaseLine."Outstanding Quantity" > 0 then begin
                    if not TempBETFNPackagePrePurchO.Get(BETFNPackagePreacquHeader."No.", PurchaseLine."Document No.") then begin
                        TempBETFNPackagePrePurchO.Init();
                        TempBETFNPackagePrePurchO."Document No." := BETFNPackagePreacquHeader."No.";
                        TempBETFNPackagePrePurchO."Purchase Order No." := PurchaseLine."Document No.";
                        TempBETFNPackagePrePurchO.Insert();
                    end;

                    TempBETFNPackagePrePurchO."Purchase Order Quantity" += PurchaseLine."Outstanding Quantity";
                    OnAssignPurchaseOrdersBeforeModifyTempPurchaseLine(TempBETFNPackagePrePurchO, PurchaseLine, BETFNPackagePreacquHeader);
                    TempBETFNPackagePrePurchO.Modify();
                end;
            until PurchaseLine.Next() = 0;

        // Bereits zugeordnete Bestellungen (auch aus anderen Belegen) zum Artikel merken und später abziehen
        BETFNPackagePreacquHeader2.Reset();
        BETFNPackagePreacquHeader2.SetRange("Vendor No.", BETFNPackagePreacquHeader."Vendor No.");
        BETFNPackagePreacquHeader2.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
        BETFNPackagePreacquHeader2.SetFilter(Status, '<>%1', BETFNPackagePreacquHeader2.Status::Finished);
        OnAssignPurchaseOrdersFilterPackagePreHeader(BETFNPackagePreacquHeader2, BETFNPackagePreacquHeader);
        if BETFNPackagePreacquHeader2.FindSet(false) then
            repeat
                BETFNPackagePrePurchO.Reset();
                BETFNPackagePrePurchO.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                if BETFNPackagePrePurchO.FindSet(false) then
                    repeat
                        if TempBETFNPackagePrePurchO.Get(BETFNPackagePreacquHeader."No.", BETFNPackagePrePurchO."Purchase Order No.") then begin
                            TempBETFNPackagePrePurchO."Purchase Order Quantity" -= BETFNPackagePrePurchO."Purchase Order Quantity";

                            if TempBETFNPackagePrePurchO."Purchase Order Quantity" <= 0 then
                                TempBETFNPackagePrePurchO.Delete(false)
                            else
                                TempBETFNPackagePrePurchO.Modify();
                        end;
                    until BETFNPackagePrePurchO.Next() = 0;
            until BETFNPackagePreacquHeader2.Next() = 0;

        // Auswahlseite öffnen
        TempBETFNPackagePrePurchO.Reset();
        Clear(BETFNPackagePrePOTemp);
        BETFNPackagePrePOTemp.SetPurchaseOrder(TempBETFNPackagePrePurchO);
        BETFNPackagePrePOTemp.RunModal();
        BETFNPackagePrePOTemp.GetSelected(TempBETFNPackagePrePurchO2);

        // Auswahl in Tabellen schreiben
        TempBETFNPackagePrePurchO2.Reset();
        if TempBETFNPackagePrePurchO2.FindSet(false) then begin
            repeat
                Clear(BETFNPackagePrePurchO);
                BETFNPackagePrePurchO.Init();
                BETFNPackagePrePurchO."Document No." := BETFNPackagePreacquHeader."No.";
                BETFNPackagePrePurchO."Purchase Order No." := TempBETFNPackagePrePurchO2."Purchase Order No.";
                BETFNPackagePrePurchO."Purchase Order Quantity" := TempBETFNPackagePrePurchO2."Purchase Order Quantity";
                OnAssignPurchaseOrdersBeforeInsertPackagePreOrder(BETFNPackagePrePurchO, TempBETFNPackagePrePurchO2);
                BETFNPackagePrePurchO.Insert(false);

                PurchaseLine.Reset();
                PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
                PurchaseLine.SetRange("Document No.", TempBETFNPackagePrePurchO2."Purchase Order No.");
                PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
                PurchaseLine.SetRange("No.", BETFNPackagePreacquHeader."Item No.");
                PurchaseLine.SetRange("Buy-from Vendor No.", BETFNPackagePreacquHeader."Vendor No.");
                case BETFNPackagePreacquHeader."Quantity Type" of
                    BETFNPackagePreacquHeader."Quantity Type"::"Single Quantity":
                        PurchaseLine.SetRange("BET FN Lot Code", '');
                    BETFNPackagePreacquHeader."Quantity Type"::Lot:
                        PurchaseLine.SetFilter("BET FN Lot Code", '<>%1', '');
                end;
                OnAssignPurchaseOrdersFilterPackagePurchaseLine(PurchaseLine, TempBETFNPackagePrePurchO2, BETFNPackagePreacquHeader);
                if PurchaseLine.FindSet(false) then
                    repeat
                        if PurchaseLine."Outstanding Quantity" > 0 then
                            CreatePackagePreUnitPerSizeAndLot(BETFNPackagePreacquHeader, PurchaseLine);
                    until PurchaseLine.Next() = 0;

                if (BETFNPackagePreacquHeader."Purchase Order No." = '') and (TempBETFNPackagePrePurchO2.Count() = 1) then
                    BETFNPackagePreacquHeader."Purchase Order No." := BETFNPackagePrePurchO."Purchase Order No.";
            until TempBETFNPackagePrePurchO2.Next() = 0;

            BETFNPackagePreacquHeader.Status := BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned";
            BETFNPackagePreacquHeader.Modify();
        end;
    end;

    procedure ValidatePurchaseOrderNo(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; xBETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.";
        TempBETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line" temporary;
        PurchaseLine: Record "Purchase Line";
        IsHandled: Boolean;
        NoOfItems: Integer;
        NoItemFoundErr: Label 'There is no outstanding quantity in purchase order %1.', Comment = '%1';
        PurchOrderNoErr: Label 'You must remove the old order no. first before you can enter a new one.';
        StatusErr: Label 'To assign purchase orders the document must be in status %1 or %2.', Comment = '%1 %2';
    begin
        if BETFNPackagePreacquHeader."Purchase Order No." = xBETFNPackagePreacquHeader."Purchase Order No." then
            exit;

        BETFNPackagePreacquHeader.TestField("No.");
        if not (BETFNPackagePreacquHeader.Status in [BETFNPackagePreacquHeader.Status::Open, BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned"]) then
            Error(StatusErr, Format(BETFNPackagePreacquHeader.Status::Open), Format(BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned"));

        if (xBETFNPackagePreacquHeader."Purchase Order No." <> '') and (BETFNPackagePreacquHeader."Purchase Order No." <> '') then
            Error(PurchOrderNoErr);

        OnValidatePurchaseOrderNoChecks(BETFNPackagePreacquHeader);

        if BETFNPackagePreacquHeader."Purchase Order No." = '' then
            ReOpen(BETFNPackagePreacquHeader)
        else begin
            // Analysieren, wie viele unterschiedliche Artikel in der Bestellung sind
            if not TempBETFNPackagePreacquLine.IsTemporary() then
                Error('');
            TempBETFNPackagePreacquLine.Reset();
            TempBETFNPackagePreacquLine.DeleteAll(false);

            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
            PurchaseLine.SetRange("Document No.", BETFNPackagePreacquHeader."Purchase Order No.");
            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
            PurchaseLine.SetRange("Buy-from Vendor No.", BETFNPackagePreacquHeader."Vendor No.");
            case BETFNPackagePreacquHeader."Quantity Type" of
                BETFNPackagePreacquHeader."Quantity Type"::"Single Quantity":
                    PurchaseLine.SetRange("BET FN Lot Code", '');
                BETFNPackagePreacquHeader."Quantity Type"::Lot:
                    PurchaseLine.SetFilter("BET FN Lot Code", '<>%1', '');
            end;
            OnValidatePurchaseOrderNoFilterPurchaseLine(PurchaseLine, BETFNPackagePreacquHeader, TempBETFNPackagePreacquLine, IsHandled);
            if not IsHandled then
                if PurchaseLine.FindSet(false) then
                    repeat
                        if PurchaseLine."Outstanding Quantity" > 0 then begin
                            TempBETFNPackagePreacquLine.Reset();
                            TempBETFNPackagePreacquLine.SetRange("Item No.", PurchaseLine."No.");
                            if not TempBETFNPackagePreacquLine.FindFirst() then begin
                                TempBETFNPackagePreacquLine.Init();
                                TempBETFNPackagePreacquLine."Item No." := PurchaseLine."No.";
                                TempBETFNPackagePreacquLine."Item No. 2" := PurchaseLine."BET FN No 2";
                                TempBETFNPackagePreacquLine.Insert();
                            end;

                            TempBETFNPackagePreacquLine.Quantity += PurchaseLine."Outstanding Quantity";
                            TempBETFNPackagePreacquLine.Modify();
                        end;
                    until PurchaseLine.Next() = 0;

            TempBETFNPackagePreacquLine.Reset();
            NoOfItems := TempBETFNPackagePreacquLine.Count();
            case true of
                NoOfItems = 0:
                    Error(NoItemFoundErr, BETFNPackagePreacquHeader."Purchase Order No.");
                NoOfItems > 1:
                    begin
                        TempBETFNPackagePreacquLine.Reset();
                        if not (Page.RunModal(Page::"BET FN Package Pre. Items", TempBETFNPackagePreacquLine) = Action::LookupOK) then
                            Error('');
                    end;
            end;

            BETFNPackagePreacquHeader.Validate("Item No.", TempBETFNPackagePreacquLine."Item No.");
            OnValidatePurchaseOrderNoAfterValidateItemNo(BETFNPackagePreacquHeader, TempBETFNPackagePreacquLine);

            // Restbestellmengenzeilen finden und zuordnen
            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
            PurchaseLine.SetRange("Document No.", BETFNPackagePreacquHeader."Purchase Order No.");
            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
            PurchaseLine.SetRange("No.", BETFNPackagePreacquHeader."Item No.");
            PurchaseLine.SetRange("Buy-from Vendor No.", BETFNPackagePreacquHeader."Vendor No.");
            case BETFNPackagePreacquHeader."Quantity Type" of
                BETFNPackagePreacquHeader."Quantity Type"::"Single Quantity":
                    PurchaseLine.SetRange("BET FN Lot Code", '');
                BETFNPackagePreacquHeader."Quantity Type"::Lot:
                    PurchaseLine.SetFilter("BET FN Lot Code", '<>%1', '');
            end;
            OnValidatePurchaseOrderNoFilterPurchaseLineOutstQty(PurchaseLine, BETFNPackagePreacquHeader);
            if PurchaseLine.FindSet(false) then
                repeat
                    if PurchaseLine."Outstanding Quantity" > 0 then begin
                        Clear(BETFNPackagePrePurchO);
                        if not BETFNPackagePrePurchO.Get(BETFNPackagePreacquHeader."No.", PurchaseLine."Document No.") then begin
                            BETFNPackagePrePurchO.Init();
                            BETFNPackagePrePurchO."Document No." := BETFNPackagePreacquHeader."No.";
                            BETFNPackagePrePurchO."Purchase Order No." := PurchaseLine."Document No.";
                            BETFNPackagePrePurchO."Purchase Order Quantity" := PurchaseLine."Outstanding Quantity";
                            OnValidatePurchaseOrderNoBeforeInsertPackagePreOrder(BETFNPackagePrePurchO, PurchaseLine, BETFNPackagePreacquHeader);
                            BETFNPackagePrePurchO.Insert();
                        end else begin
                            BETFNPackagePrePurchO."Purchase Order Quantity" += PurchaseLine."Outstanding Quantity";
                            BETFNPackagePrePurchO.Modify();
                        end;

                        CreatePackagePreUnitPerSizeAndLot(BETFNPackagePreacquHeader, PurchaseLine);
                    end;
                until PurchaseLine.Next() = 0;

            BETFNPackagePreacquHeader.Status := BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned";
            BETFNPackagePreacquHeader.Modify();
        end;
    end;

    procedure ReOpen(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
        BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.";
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
        BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
        BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot";
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        ConfirmManagement: Codeunit "Confirm Management";
        StatusFinishedErr: Label 'You cannot reset the status because the document has already been completed.';
        StatusProcessPackQst: Label 'Do you really want to reopen the document? The Assignment of internal packages will be deleted.';
        StatusPurchOrdersAssQst: Label 'Do you really want to reopen the document? The Assignments of purchase orders and packaging units will be deleted.';
    begin
        OnBeforeReOpen(BETFNPackagePreacquHeader);

        case BETFNPackagePreacquHeader.Status of
            BETFNPackagePreacquHeader.Status::Open:
                exit;

            BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned":
                begin
                    if not ConfirmManagement.GetResponse(StatusPurchOrdersAssQst, false) then
                        exit;

                    BETFNPackagePrePurchO.Reset();
                    BETFNPackagePrePurchO.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePrePurchO.IsEmpty() then
                        BETFNPackagePrePurchO.DeleteAll(false);

                    BETFNPackagePreacquUnit.Reset();
                    BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePreacquUnit.IsEmpty() then
                        BETFNPackagePreacquUnit.DeleteAll(false);

                    BETFNPackagePreacquLot.Reset();
                    BETFNPackagePreacquLot.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePreacquLot.IsEmpty() then
                        BETFNPackagePreacquLot.DeleteAll(false);

                    BETFNPackagePreVariant.Reset();
                    BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePreVariant.IsEmpty() then
                        BETFNPackagePreVariant.DeleteAll(false);

                    BETFNPackagePreacquHeader.Status := BETFNPackagePreacquHeader.Status::Open;
                    BETFNPackagePreacquHeader."Purchase Order No." := '';
                    BETFNPackagePreacquHeader.Modify();
                end;

            BETFNPackagePreacquHeader.Status::"Processing Packages":
                begin
                    if not ConfirmManagement.GetResponse(StatusProcessPackQst, false) then
                        exit;

                    BETFNPackagePreacquHeader.TestField("Input by Scanning", false);

                    BETFNPackagePreacquLine.Reset();
                    BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePreacquLine.IsEmpty() then
                        BETFNPackagePreacquLine.DeleteAll(false);

                    BETFNPackagePreIntP.Reset();
                    BETFNPackagePreIntP.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePreIntP.IsEmpty() then
                        BETFNPackagePreIntP.DeleteAll(false);

                    BETFNPackagePreacquUnit.Reset();
                    BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePreacquUnit.IsEmpty() then
                        BETFNPackagePreacquUnit.ModifyAll("Quantity Packed", 0);

                    BETFNPackagePreacquLot.Reset();
                    BETFNPackagePreacquLot.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePreacquLot.IsEmpty() then
                        BETFNPackagePreacquLot.ModifyAll("Quantity Packed", 0);

                    BETFNPackagePreVariant.Reset();
                    BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    if not BETFNPackagePreVariant.IsEmpty() then
                        BETFNPackagePreVariant.ModifyAll("Quantity Packed", 0);

                    BETFNPackagePreacquHeader.Status := BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned";
                    BETFNPackagePreacquHeader.Modify();
                end;

            BETFNPackagePreacquHeader.Status::Finished:
                Error(StatusFinishedErr);
        end;

        OnAfterReOpen(BETFNPackagePreacquHeader);
    end;

    procedure FinishDocument(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
        BETFNPackagePreacquHeader.TestField(Status, BETFNPackagePreacquHeader.Status::"Processing Packages");
        BETFNPackagePreacquHeader.TestField("Input by Scanning", true);

        BETFNPackagePreacquHeader.Status := BETFNPackagePreacquHeader.Status::Finished;
        BETFNPackagePreacquHeader."Finished From" := CopyStr(UserId(), 1, 50);
        BETFNPackagePreacquHeader."Finished Date" := WorkDate();
        BETFNPackagePreacquHeader."Finished Time" := Time();
        BETFNPackagePreacquHeader.Modify();

        OnAfterFinishDocument(BETFNPackagePreacquHeader);
    end;

    procedure CheckDisableAllowOvership(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; xBETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        IsHandled: Boolean;
        AlreadyOvershipErr: Label 'You cannot reset the overship because size run %1 in size %2 is already overshipped.', Comment = '%1 %2';
        StatusErr: Label 'You can no longer reset the overship because the document has already been completed.';
    begin
        OnBeforeCheckDisableAllowOvership(BETFNPackagePreacquHeader, xBETFNPackagePreacquHeader, IsHandled);
        if IsHandled then
            exit;

        if BETFNPackagePreacquHeader.Status = BETFNPackagePreacquHeader.Status::Finished then
            Error(StatusErr);

        if (BETFNPackagePreacquHeader."Allow Overship" <> xBETFNPackagePreacquHeader."Allow Overship") and (not BETFNPackagePreacquHeader."Allow Overship") then begin
            BETFNPackagePreacquUnit.Reset();
            BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
            if BETFNPackagePreacquUnit.FindSet(false) then
                repeat
                    if BETFNPackagePreacquUnit."Quantity to Pack" > BETFNPackagePreacquUnit."Purchase Order Quantity" then
                        Error(AlreadyOvershipErr, BETFNPackagePreacquUnit."Size Run", BETFNPackagePreacquUnit.Size);
                until BETFNPackagePreacquUnit.Next() = 0;
        end;
    end;

    local procedure CreatePackagePreUnitPerSizeAndLot(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
        BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot";
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
    begin
        if not BETFNPackagePreVariant.Get(BETFNPackagePreacquHeader."No.", PurchaseLine."No.", PurchaseLine."Variant Code") then begin
            BETFNPackagePreVariant.Init();
            BETFNPackagePreVariant."Document No." := BETFNPackagePreacquHeader."No.";
            BETFNPackagePreVariant."Item No." := PurchaseLine."No.";
            BETFNPackagePreVariant."Variant Code" := PurchaseLine."Variant Code";
            BETFNPackagePreVariant.Colour := PurchaseLine."BET FN Colour";
            BETFNPackagePreVariant."Size Run" := PurchaseLine."BET FN Size Run";
            BETFNPackagePreVariant.Size := PurchaseLine."BET FN Size";
            BETFNPackagePreVariant."Purchase Order Quantity" := PurchaseLine."Outstanding Quantity";

            if BETFNSizeRunsTotal.Get(PurchaseLine."BET FN Size Run") then begin
                BETFNPackagePreVariant."Size Run Group" := BETFNSizeRunsTotal."Size Run Group";
                BETFNPackagePreVariant."Size Run Sequence" := BETFNSizeRunsTotal."Size Run Group Sequence";
            end;

            if BETFNSizesAssigned.Get(PurchaseLine."BET FN Size Run", PurchaseLine."BET FN Size") then
                BETFNPackagePreVariant."Size Sequence" := BETFNSizesAssigned.Sequence;
            BETFNPackagePreVariant.Insert();
        end else begin
            BETFNPackagePreVariant."Purchase Order Quantity" += PurchaseLine."Outstanding Quantity";
            BETFNPackagePreVariant.Modify();
        end;

        if PurchaseLine."BET FN Lot Code" = '' then begin
            BETFNPackagePreacquUnit.Reset();
            BETFNPackagePreacquUnit.ReadIsolation(BETFNPackagePreacquUnit.ReadIsolation::UpdLock);

            if not BETFNPackagePreacquUnit.Get(BETFNPackagePreacquHeader."No.", BETFNPackagePreacquHeader."Item No.", PurchaseLine."BET FN Size Run", PurchaseLine."BET FN Size") then begin
                BETFNPackagePreacquUnit.Init();
                BETFNPackagePreacquUnit."Document No." := BETFNPackagePreacquHeader."No.";
                BETFNPackagePreacquUnit."Item No." := BETFNPackagePreacquHeader."Item No.";
                BETFNPackagePreacquUnit."Size Run" := PurchaseLine."BET FN Size Run";
                BETFNPackagePreacquUnit.Size := PurchaseLine."BET FN Size";
                BETFNSizesAssigned.Get(BETFNPackagePreacquUnit."Size Run", BETFNPackagePreacquUnit.Size);
                BETFNPackagePreacquUnit."Size Sequence" := BETFNSizesAssigned.Sequence;
                BETFNPackagePreacquUnit."Purchase Order Quantity" := PurchaseLine."Outstanding Quantity";
                BETFNPackagePreacquUnit.Insert();
            end else begin
                BETFNPackagePreacquUnit."Purchase Order Quantity" += PurchaseLine."Outstanding Quantity";
                BETFNPackagePreacquUnit.Modify();
            end;
        end else begin
            BETFNPackagePreacquLot.Reset();
            BETFNPackagePreacquLot.ReadIsolation(BETFNPackagePreacquLot.ReadIsolation::UpdLock);

            if not BETFNPackagePreacquLot.Get(BETFNPackagePreacquHeader."No.", BETFNPackagePreacquHeader."Item No.", PurchaseLine."BET FN Lot Code") then begin
                BETFNPackagePreacquLot.Init();
                BETFNPackagePreacquLot."Document No." := BETFNPackagePreacquHeader."No.";
                BETFNPackagePreacquLot."Item No." := BETFNPackagePreacquHeader."Item No.";
                BETFNPackagePreacquLot."Lot Code" := PurchaseLine."BET FN Lot Code";
                BETFNPackagePreacquLot."Purchase Order Quantity" := PurchaseLine."Outstanding Quantity";
                BETFNPackagePreacquLot.Insert();
            end else begin
                BETFNPackagePreacquLot."Purchase Order Quantity" += PurchaseLine."Outstanding Quantity";
                BETFNPackagePreacquLot.Modify();
            end;
        end;

        OnAfterCreatePackagePreUnitPerSizeAndLot(BETFNPackagePreacquHeader, PurchaseLine);
    end;

    procedure CreateWhseReceiptPackages(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
        BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.";
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
        BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
        PurchaseLine: Record "Purchase Line";
        TempPurchaseLine: Record "Purchase Line" temporary;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        HideDialog: Boolean;
        IsHandled: Boolean;
        OutstQty: Decimal;
        Quantity: Decimal;
        NextLineNo: Integer;
        PackageCount: Integer;
        CreateUpdateLbl: Label 'Create Receipt Packages:';
        CreateWhseRcptPackagesQst: Label 'Do you really want to create the receipt packages for package preacquisition %1?', Comment = '%1';
        PurchLineNotExistErr: Label 'The outstanding purchase order quantity for item %1, colour %2, size run %3 and size %4 is no longer sufficient.', Comment = '%1 %2 %3 %4';
        QuantityPackedQst: Label 'Not the entire quantity to pack has been allocated to the packages. Do you still want to continue?';
        PurchaseOrderFilter: Text;
    begin
        OnBeforeCreateWhseReceiptPackages(BETFNPackagePreacquHeader, IsHandled, HideDialog);
        if IsHandled then
            exit;

        if not HideDialog then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateWhseRcptPackagesQst, BETFNPackagePreacquHeader."No."), false) then
                exit;

        BETFNPackagePreSetup.Get();
        BETFNPackagePreSetup.TestField("Whse. Receipt Package Nos.");
        BETFNPackagePreacquHeader.TestField(Status, BETFNPackagePreacquHeader.Status::"Processing Packages");

        BETFNPackagePreacquUnit.Reset();
        BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        BETFNPackagePreacquUnit.CalcSums("Quantity to Pack", "Quantity Packed");
        if BETFNPackagePreacquUnit."Quantity Packed" < BETFNPackagePreacquUnit."Quantity to Pack" then
            if not HideDialog then
                if not ConfirmManagement.GetResponse(QuantityPackedQst, false) then
                    exit;

        if not TempPurchaseLine.IsTemporary() then
            Error('');
        TempPurchaseLine.Reset();
        TempPurchaseLine.DeleteAll(false);

        Clear(PurchaseOrderFilter);
        BETFNPackagePrePurchO.Reset();
        BETFNPackagePrePurchO.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePrePurchO.FindSet(false) then
            repeat
                if PurchaseOrderFilter = '' then
                    PurchaseOrderFilter := BETFNPackagePrePurchO."Purchase Order No."
                else
                    PurchaseOrderFilter += '|' + BETFNPackagePrePurchO."Purchase Order No.";
            until BETFNPackagePrePurchO.Next() = 0;

        // Bestellzugehörigkeit temp. merken und später abtragen, um bestellgenaue (nicht zeilengenaue) Paketzeilen zu erhalten
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetFilter("Document No.", PurchaseOrderFilter);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", BETFNPackagePreacquHeader."Item No.");
        PurchaseLine.SetRange("Buy-from Vendor No.", BETFNPackagePreacquHeader."Vendor No.");
        OnCreateWhseReceiptPackagesFilterPurchaseLine(PurchaseLine, BETFNPackagePreacquHeader);
        if PurchaseLine.FindSet(false) then
            repeat
                if PurchaseLine."Outstanding Quantity" > 0 then begin
                    TempPurchaseLine.Init();
                    TempPurchaseLine := PurchaseLine;
                    TempPurchaseLine.Insert(false);
                end;
            until PurchaseLine.Next() = 0;

        BETFNPackagePreIntP.Reset();
        BETFNPackagePreIntP.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreIntP.FindSet(false) then begin
            if not HideDialog then begin
                Clear(BETFNDialogMgt);
                BETFNDialogMgt.OpenDialog(BETFNPackagePreIntP.Count(), CreateUpdateLbl);
            end;
            repeat
                if BETFNPackagePreIntP."No. of Packages" > 0 then
                    for PackageCount := 1 to BETFNPackagePreIntP."No. of Packages" do begin
                        CreateWhseReceiptPackageHeader(BETFNWhseReceiptPHeader, BETFNPackagePreacquHeader."Vendor No.", BETFNPackagePreacquHeader."No.", BETFNPackagePreacquHeader."Allow Overship",
                                                       BETFNPackagePreIntP.Lenght, BETFNPackagePreIntP.Width, BETFNPackagePreIntP.Height, BETFNPackagePreIntP."Net Weight",
                                                       BETFNPackagePreIntP."Gross Weight", BETFNPackagePreSetup);
                        OnCreateWhseReceiptPackagesAfterCreatePackageHeader(BETFNWhseReceiptPHeader, BETFNPackagePreacquHeader, BETFNPackagePreIntP);

                        Clear(NextLineNo);
                        BETFNPackagePreacquLine.Reset();
                        BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                        BETFNPackagePreacquLine.SetRange("Internal Package No.", BETFNPackagePreIntP."Internal Package No.");
                        if BETFNPackagePreacquLine.FindSet(false) then
                            repeat
                                OutstQty := BETFNPackagePreacquLine.Quantity;
                                while OutstQty > 0 do begin
                                    TempPurchaseLine.Reset();
                                    TempPurchaseLine.SetRange("No.", BETFNPackagePreacquLine."Item No.");
                                    TempPurchaseLine.SetRange("Variant Code", BETFNPackagePreacquLine."Variant Code");
                                    TempPurchaseLine.SetFilter("Outstanding Quantity", '<>%1', 0);
                                    if TempPurchaseLine.FindFirst() then begin
                                        if OutstQty > TempPurchaseLine."Outstanding Quantity" then
                                            Quantity := TempPurchaseLine."Outstanding Quantity"
                                        else
                                            Quantity := OutstQty;

                                        TempPurchaseLine.SetRange("Outstanding Quantity");
                                        TempPurchaseLine."Outstanding Quantity" -= Quantity;
                                        TempPurchaseLine.Modify();
                                        OutstQty -= Quantity;
                                    end else
                                        if BETFNPackagePreacquHeader."Allow Overship" then begin
                                            TempPurchaseLine.SetRange("Outstanding Quantity");
                                            TempPurchaseLine.FindLast();  // Es wir immer die letzte Bestellposition überliefert
                                            Quantity := OutstQty;
                                            OutstQty -= Quantity;
                                        end else
                                            Error(PurchLineNotExistErr, BETFNPackagePreacquLine."Item No.", BETFNPackagePreacquLine.Colour, BETFNPackagePreacquLine."Size Run",
                                                                        BETFNPackagePreacquLine.Size);

                                    CreateWhseReceiptPackageLine(BETFNWhseReceiptPLine, NextLineNo, BETFNWhseReceiptPHeader, TempPurchaseLine."Document No.", Quantity,
                                                                 BETFNPackagePreacquLine."Item No.", BETFNPackagePreacquLine."Item No. 2", BETFNPackagePreacquLine."Variant Code",
                                                                 BETFNPackagePreacquLine.Colour, BETFNPackagePreacquLine."Size Run", BETFNPackagePreacquLine.Size,
                                                                 BETFNPackagePreacquHeader."Unit of Measure Code");
                                    OnCreateWhseReceiptPackagesAfterCreatePackageLine(BETFNWhseReceiptPLine, BETFNWhseReceiptPHeader, BETFNPackagePreacquHeader, BETFNPackagePreIntP,
                                                                                      BETFNPackagePreacquLine);
                                end;
                            until BETFNPackagePreacquLine.Next() = 0;
                    end;

                if not HideDialog then
                    BETFNDialogMgt.UpdateDialog(0);
            until BETFNPackagePreIntP.Next() = 0;
            if not HideDialog then
                BETFNDialogMgt.CloseDialog();
        end;

        BETFNPackagePreacquHeader.Status := BETFNPackagePreacquHeader.Status::Finished;
        BETFNPackagePreacquHeader."Finished From" := CopyStr(UserId(), 1, 50);
        BETFNPackagePreacquHeader."Finished Date" := WorkDate();
        BETFNPackagePreacquHeader."Finished Time" := Time();
        BETFNPackagePreacquHeader.Modify();

        OnAfterCreateWhseReceiptPackages(BETFNPackagePreacquHeader);
    end;

    procedure CreateWhseReceiptPackageHeader(var BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; VendorNo: Code[20]; PackagePreNo: Code[20];
                                             AllowOvership: Boolean; Length: Decimal; Width: Decimal; Height: Decimal; NetWeight: Decimal; GrossWeight: Decimal;
                                             BETFNPackagePreSetup: Record "BET FN Package Pre. Setup")
    var
        Vendor: Record Vendor;
        NoSeries: Codeunit "No. Series";
        IsHandled: Boolean;
    begin
        Clear(BETFNWhseReceiptPHeader);
        BETFNWhseReceiptPHeader.Init();
        OnCreateWhseReceiptPackageHeaderBeforeNoSeries(BETFNWhseReceiptPHeader, VendorNo, PackagePreNo, BETFNPackagePreSetup, IsHandled);
        if not IsHandled then
            if NoSeries.AreRelated(BETFNPackagePreSetup."Whse. Receipt Package Nos.", '') then
                BETFNWhseReceiptPHeader."No. Series" := ''
            else
                BETFNWhseReceiptPHeader."No. Series" := BETFNPackagePreSetup."Whse. Receipt Package Nos.";
        BETFNWhseReceiptPHeader."No." := NoSeries.GetNextNo(BETFNWhseReceiptPHeader."No. Series", WorkDate());
        BETFNWhseReceiptPHeader."Vendor No." := VendorNo;
        Vendor.Get(VendorNo);
        BETFNWhseReceiptPHeader."Vendor Name" := Vendor.Name;
        BETFNWhseReceiptPHeader."Package Preacquisition No." := PackagePreNo;
        BETFNWhseReceiptPHeader."Allow Overship" := AllowOvership;

        BETFNWhseReceiptPHeader.Lenght := Length;
        BETFNWhseReceiptPHeader.Width := Width;
        BETFNWhseReceiptPHeader.Height := Height;
        BETFNWhseReceiptPHeader."Net Weight" := NetWeight;
        BETFNWhseReceiptPHeader."Gross Weight" := GrossWeight;

        BETFNWhseReceiptPHeader."Created From" := CopyStr(UserId(), 1, 50);
        BETFNWhseReceiptPHeader."Created Date" := WorkDate();
        BETFNWhseReceiptPHeader."Created Time" := Time();
        BETFNWhseReceiptPHeader.Insert();
    end;

    procedure CreateWhseReceiptPackageLine(var BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line"; var NextLineNo: Integer; BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
                                           PurchaseOrderNo: Code[20]; Quantity: Decimal; ItemNo: Code[20]; ItemNo2: Code[20]; VariantCode: Code[10]; Colour: Code[35];
                                           SizeRun: Code[10]; Size: Code[10]; UOMCode: Code[10])
    begin
        Clear(BETFNWhseReceiptPLine);
        BETFNWhseReceiptPLine.Init();
        BETFNWhseReceiptPLine."Document No." := BETFNWhseReceiptPHeader."No.";
        NextLineNo += 10000;
        BETFNWhseReceiptPLine."Line No." := NextLineNo;

        BETFNWhseReceiptPLine."Item No." := ItemNo;
        BETFNWhseReceiptPLine."Item No. 2" := ItemNo2;
        BETFNWhseReceiptPLine."Variant Code" := VariantCode;
        BETFNWhseReceiptPLine.Colour := Colour;
        BETFNWhseReceiptPLine."Size Run" := SizeRun;
        BETFNWhseReceiptPLine.Size := Size;

        BETFNWhseReceiptPLine.Quantity := Quantity;
        BETFNWhseReceiptPLine."Unit of Measure Code" := UOMCode;
        BETFNWhseReceiptPLine."Purchase Order No." := PurchaseOrderNo;
        BETFNWhseReceiptPLine.Insert();
    end;

    procedure PrintWhseRcptPackageLabels(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
    begin
        BETFNWhseReceiptPHeader.Reset();
        BETFNWhseReceiptPHeader.SetRange("Package Preacquisition No.", BETFNPackagePreacquHeader."No.");
        PrintWhseRcptPackageLabel(BETFNWhseReceiptPHeader, true);
    end;

    procedure PrintWhseRcptPackageLabel(var BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; UseRequestPage: Boolean)
    var
        BETFNWhseRcptPLabel: Report "BET FN Whse. Rcpt. P. Label";
        IsHandled: Boolean;
    begin
        OnBeforePrintWhseRcptPackageLabel(BETFNWhseReceiptPHeader, IsHandled);
        if IsHandled then
            exit;

        Clear(BETFNWhseRcptPLabel);
        BETFNWhseRcptPLabel.SetTableView(BETFNWhseReceiptPHeader);
        BETFNWhseRcptPLabel.UseRequestPage(UseRequestPage);
        BETFNWhseRcptPLabel.Run();
    end;

    #region Table Helper

    procedure HandleLookupPurchaseOrderNo(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        PurchaseHeader: Record "Purchase Header";
        IsHandled: Boolean;
    begin
        OnBeforeHandleLookupPurchaseOrderNo(BETFNPackagePreacquHeader, IsHandled);
        if IsHandled then
            exit;

        PurchaseHeader.Reset();
        PurchaseHeader.FilterGroup(2);
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        if BETFNPackagePreacquHeader."Vendor No." <> '' then
            PurchaseHeader.SetRange("Buy-from Vendor No.", BETFNPackagePreacquHeader."Vendor No.");

        PurchaseHeader.FilterGroup(0);

        if Page.RunModal(Page::"Purchase Order List", PurchaseHeader) = Action::LookupOK then
            BETFNPackagePreacquHeader.Validate("Purchase Order No.", PurchaseHeader."No.");


    end;

    #endregion Table Helper

    [IntegrationEvent(false, false)]
    local procedure OnAssignPurchaseOrdersChecks(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAssignPurchaseOrdersFilterPurchaseLine(var PurchaseLine: Record "Purchase Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAssignPurchaseOrdersBeforeModifyTempPurchaseLine(var BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O."; PurchaseLine2: Record "Purchase Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAssignPurchaseOrdersFilterPackagePreHeader(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; BETFNPackagePreacquHeader2: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAssignPurchaseOrdersBeforeInsertPackagePreOrder(var BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O."; BETFNPackagePrePurchO2: Record "BET FN Package Pre. Purch. O.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAssignPurchaseOrdersFilterPackagePurchaseLine(var PurchaseLine: Record "Purchase Line"; BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O."; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidatePurchaseOrderNoChecks(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidatePurchaseOrderNoFilterPurchaseLine(var PurchaseLine: Record "Purchase Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidatePurchaseOrderNoAfterValidateItemNo(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidatePurchaseOrderNoFilterPurchaseLineOutstQty(var PurchaseLine: Record "Purchase Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidatePurchaseOrderNoBeforeInsertPackagePreOrder(var BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O."; PurchaseLine: Record "Purchase Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReOpen(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReOpen(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFinishDocument(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckDisableAllowOvership(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; xBETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePackagePreUnitPerSizeAndLot(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateWhseReceiptPackages(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var IsHandled: Boolean; var HideDialog: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptPackagesFilterPurchaseLine(var PurchaseLine: Record "Purchase Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptPackagesAfterCreatePackageHeader(var BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptPackagesAfterCreatePackageLine(var BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line"; BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P."; BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateWhseReceiptPackages(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptPackageHeaderBeforeNoSeries(var BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; VendorNo: Code[20]; PackagePreNo: Code[20]; BETFNPackagePreSetup: Record "BET FN Package Pre. Setup"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintWhseRcptPackageLabel(var BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleLookupPurchaseOrderNo(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var IsHandled: Boolean)
    begin
    end;
}
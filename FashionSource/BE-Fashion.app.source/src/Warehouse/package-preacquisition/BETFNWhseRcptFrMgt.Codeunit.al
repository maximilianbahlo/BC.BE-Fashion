codeunit 5581065 "BET FN Whse. Rcpt. Fr. Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Package Pre. Variant" = rd,
        tabledata "BET FN Scan Check Line" = rm,
        tabledata "BET FN Whse. Rcpt. Freight H." = rm,
        tabledata "BET FN Whse. Rcpt. Freight L." = rmi,
        tabledata "BET FN Whse. Receipt P. Header" = rm,
        tabledata "BET FN Whse. Receipt P. Line" = rm,
        tabledata "Posted Whse. Receipt Header" = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = r,
        tabledata "Warehouse Receipt Header" = rmi,
        tabledata "Warehouse Receipt Line" = rm,
        tabledata "Warehouse Request" = r;

    procedure SelectWhseRcptPackages(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    var
        BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPHeader2: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPackages: Page "BET FN Whse. Receipt Packages";
        Selected: Boolean;
        NextLineNo: Integer;
    begin
        BETFNWhseRcptFreightH.TestField(Status, BETFNWhseRcptFreightH.Status::Open);

        BETFNWhseReceiptPHeader.Reset();
        BETFNWhseReceiptPHeader.FilterGroup(2);
        BETFNWhseReceiptPHeader.SetRange("Vendor No.", BETFNWhseRcptFreightH."Vendor No.");
        BETFNWhseReceiptPHeader.SetRange(Status, BETFNWhseReceiptPHeader.Status::Open);
        BETFNWhseReceiptPHeader.SetRange("Whse. Receipt Freight No.", '');
        OnSelectWhseRcptPackagesFilter(BETFNWhseReceiptPHeader, BETFNWhseRcptFreightH);
        BETFNWhseReceiptPHeader.FilterGroup(0);

        Clear(BETFNWhseReceiptPackages);
        BETFNWhseReceiptPackages.SetSelectionMode(true);
        BETFNWhseReceiptPackages.SetTableView(BETFNWhseReceiptPHeader);
        BETFNWhseReceiptPackages.RunModal();
        BETFNWhseReceiptPackages.GetSelected(BETFNWhseReceiptPHeader2, Selected);

        Clear(NextLineNo);
        if Selected then begin
            NextLineNo := GetLastLineNo(BETFNWhseRcptFreightH);
            BETFNWhseReceiptPHeader2.SetAutoCalcFields("Total Quantity");
            BETFNWhseReceiptPHeader2.FindSet(false);
            repeat
                CreateWhseRcptFreightLine(BETFNWhseRcptFreightH, BETFNWhseReceiptPHeader2, BETFNWhseRcptFreightL, NextLineNo);
                OnSelectWhseRcptPackagesAfterCreateFreightLine(BETFNWhseRcptFreightL, BETFNWhseReceiptPHeader, BETFNWhseRcptFreightH);
            until BETFNWhseReceiptPHeader2.Next() = 0;
        end;
    end;

    local procedure GetLastLineNo(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."): Integer
    var
        BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.";
    begin
        BETFNWhseRcptFreightL.Reset();
        BETFNWhseRcptFreightL.SetRange("Document No.", BETFNWhseRcptFreightH."No.");
        if BETFNWhseRcptFreightL.FindLast() then
            exit(BETFNWhseRcptFreightL."Line No.")
        else
            exit(0);
    end;

    local procedure CreateWhseRcptFreightLine(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
                                              var BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L."; var NextLineNo: Integer)
    var
        BETFNWhseReceiptPHeader2: Record "BET FN Whse. Receipt P. Header";
    begin
        BETFNWhseRcptFreightL.Init();
        BETFNWhseRcptFreightL."Document No." := BETFNWhseRcptFreightH."No.";
        NextLineNo += 10000;
        BETFNWhseRcptFreightL."Line No." := NextLineNo;
        BETFNWhseRcptFreightL."Whse. Rcpt. Package No." := BETFNWhseReceiptPHeader."No.";
        BETFNWhseRcptFreightL."Package Preacquisition No." := BETFNWhseReceiptPHeader."Package Preacquisition No.";
        BETFNWhseRcptFreightL.Quantity := BETFNWhseReceiptPHeader."Total Quantity";
        BETFNWhseRcptFreightL.Insert();

        BETFNWhseReceiptPHeader2.Get(BETFNWhseReceiptPHeader."No.");
        BETFNWhseReceiptPHeader2."Whse. Receipt Freight No." := BETFNWhseRcptFreightH."No.";
        BETFNWhseReceiptPHeader2.Modify();
    end;

    procedure DeleteWhseRcptFreightLine(BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.")
    var
        BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
    begin
        BETFNWhseRcptFreightH.Get(BETFNWhseRcptFreightL."Document No.");
        BETFNWhseRcptFreightH.TestField(Status, BETFNWhseRcptFreightH.Status::Open);
        BETFNWhseReceiptPHeader.Get(BETFNWhseRcptFreightL."Whse. Rcpt. Package No.");
        BETFNWhseReceiptPHeader."Whse. Receipt Freight No." := '';
        BETFNWhseReceiptPHeader.Modify();
    end;

    procedure ScanPackageNo(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; var ScanField: Code[20])
    var
        BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        IsHandled: Boolean;
        NextLineNo: Integer;
        WhseRcptPackageExistMsg: Label 'The Warehouse Receipt Package %1 does not exist.', Comment = '%1 No. of the whse. receipt package';
    begin
        OnBeforeScanPackageNo(BETFNWhseRcptFreightH, ScanField, IsHandled);
        if IsHandled then
            exit;

        if ScanField = '' then
            exit;

        BETFNWhseRcptFreightH.TestField(Status, BETFNWhseRcptFreightH.Status::Open);
        if not BETFNWhseReceiptPHeader.Get(ScanField) then begin
            Message(WhseRcptPackageExistMsg);
            ScanField := '';
            exit;
        end;

        BETFNWhseReceiptPHeader.TestField("Vendor No.", BETFNWhseRcptFreightH."Vendor No.");
        BETFNWhseReceiptPHeader.TestField(Status, BETFNWhseReceiptPHeader.Status::Open);
        BETFNWhseReceiptPHeader.TestField("Whse. Receipt Freight No.", '');
        BETFNWhseReceiptPHeader.CalcFields("Total Quantity");

        Clear(NextLineNo);
        NextLineNo := GetLastLineNo(BETFNWhseRcptFreightH);
        CreateWhseRcptFreightLine(BETFNWhseRcptFreightH, BETFNWhseReceiptPHeader, BETFNWhseRcptFreightL, NextLineNo);
        ScanField := '';
    end;

    procedure Release(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    var
        BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.";
        BETFNWhseReceiptPStatus: Enum "BET FN Whse. Receipt P. Status";
        NothingToReleaseErr: Label 'There is nothing to release.';
    begin
        OnBeforeRelease(BETFNWhseRcptFreightH);

        BETFNWhseRcptFreightH.TestField(Status, BETFNWhseRcptFreightH.Status::Open);
        BETFNWhseReceiptPStatus := BETFNWhseReceiptPStatus::Released;

        BETFNWhseRcptFreightL.Reset();
        BETFNWhseRcptFreightL.SetRange("Document No.", BETFNWhseRcptFreightH."No.");
        if BETFNWhseRcptFreightL.IsEmpty() then begin
            Message(NothingToReleaseErr);
            exit;
        end;

        SetStatus(BETFNWhseRcptFreightH, BETFNWhseReceiptPStatus);

        BETFNWhseRcptFreightH.Status := BETFNWhseRcptFreightH.Status::Released;
        BETFNWhseRcptFreightH.Modify();

        OnAfterRelease(BETFNWhseRcptFreightH);
    end;

    procedure ReOpen(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    var
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNWhseReceiptPStatus: Enum "BET FN Whse. Receipt P. Status";
        PostedWhseRcptsExistsErr: Label 'The status cannot be reset because there are already posted warehouse receipts for the document.';
        ReOpenQst: Label 'Do you really want to reopen the document %1?', Comment = '%1 Freight Doc. No.';
        WhseRcptsExistsErr: Label 'The status cannot be reset because there are still unposted warehouse receipts for the document.';
    begin
        OnBeforeReOpen(BETFNWhseRcptFreightH);

        if BETFNWhseRcptFreightH.Status = BETFNWhseRcptFreightH.Status::Open then
            exit;

        if not ConfirmManagement.GetResponse(StrSubstNo(ReOpenQst, BETFNWhseRcptFreightH."No."), false) then
            exit;

        case BETFNWhseRcptFreightH.Status of
            BETFNWhseRcptFreightH.Status::Released:
                BETFNWhseReceiptPStatus := BETFNWhseReceiptPStatus::Open;
            BETFNWhseRcptFreightH.Status::Finished:
                begin
                    WarehouseReceiptHeader.Reset();
                    WarehouseReceiptHeader.SetRange("BET FN Whse. Rcpt. Freight No.", BETFNWhseRcptFreightH."No.");
                    if not WarehouseReceiptHeader.IsEmpty() then
                        Error(WhseRcptsExistsErr);

                    PostedWhseReceiptHeader.Reset();
                    PostedWhseReceiptHeader.SetCurrentKey("BET FN Whse. Rcpt. Freight No.");
                    PostedWhseReceiptHeader.SetRange("BET FN Whse. Rcpt. Freight No.", BETFNWhseRcptFreightH."No.");
                    if not PostedWhseReceiptHeader.IsEmpty() then
                        Error(PostedWhseRcptsExistsErr);

                    BETFNWhseReceiptPStatus := BETFNWhseReceiptPStatus::Released;
                end;
        end;

        SetStatus(BETFNWhseRcptFreightH, BETFNWhseReceiptPStatus);

        BETFNWhseRcptFreightH.Status := BETFNWhseReceiptPStatus;
        BETFNWhseRcptFreightH.Modify();

        OnAfterReOpen(BETFNWhseRcptFreightH);
    end;

    local procedure SetStatus(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; BETFNWhseReceiptPStatus: Enum "BET FN Whse. Receipt P. Status")
    var
        BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
    begin
        BETFNWhseRcptFreightL.Reset();
        BETFNWhseRcptFreightL.SetRange("Document No.", BETFNWhseRcptFreightH."No.");
        if BETFNWhseRcptFreightL.FindSet(true) then
            repeat
                BETFNWhseRcptFreightL.Status := BETFNWhseReceiptPStatus;
                BETFNWhseRcptFreightL.Modify();

                BETFNWhseReceiptPHeader.Get(BETFNWhseRcptFreightL."Whse. Rcpt. Package No.");
                BETFNWhseReceiptPHeader.Status := BETFNWhseReceiptPStatus;
                BETFNWhseReceiptPHeader.Modify();

                BETFNWhseReceiptPLine.Reset();
                BETFNWhseReceiptPLine.SetRange("Document No.", BETFNWhseReceiptPHeader."No.");
                BETFNWhseReceiptPLine.ModifyAll("Whse. Receipt Freight No.", '');
                BETFNWhseReceiptPLine.ModifyAll(Status, BETFNWhseReceiptPStatus);

                OnSetStatusFreightLine(BETFNWhseRcptFreightL, BETFNWhseRcptFreightH, BETFNWhseReceiptPStatus);
            until BETFNWhseRcptFreightL.Next() = 0;
    end;

    procedure CreateWhseReceipt(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    var
        TempBETFNPackagePreVariant: Record "BET FN Package Pre. Variant" temporary;
        BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
        PurchaseHeader: Record "Purchase Header";
        TempPurchaseHeader: Record "Purchase Header" temporary;
        PurchaseLine: Record "Purchase Line";
        TempPurchaseLine: Record "Purchase Line" temporary;
        TempPurchaseLine2: Record "Purchase Line" temporary;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseRequest: Record "Warehouse Request";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        PurchasesWarehouseMgt: Codeunit "Purchases Warehouse Mgt.";
        WhsePurchRelease: Codeunit "Whse.-Purch. Release";
        HideDialog: Boolean;
        IsHandled: Boolean;
        ShowWhseReceipt: Boolean;
        SkipQtyCheck: Boolean;
        Quantity: Decimal;
        WhseRcptPackageQty: Decimal;
        CreateWhseRcptQst: Label 'Do you really want to create the warehouse receipts for warehouse receipt freight list %1?', Comment = '%1 Whse. Receipt Freight List No.';
        CreateWhseReceiptsMsg: Label 'Create Warehouse Receipts';
        NoOvershipErr: Label 'Item %1 cannot be overshipped for order %2 because the receipt packages do not allow overship.', Comment = '%1 Item No., %2 Purchase Order';
        OvershipErr: Label 'For item %1, color %2, size %3 and size %4 there is not enough remaining quantity in purchase order %5.', Comment = '%1 Item No., %2 Colour Code, %3 Size Run Code, %4 Size Code, %5 Purchase Order No.';
        WhseRcptQtyErr: Label 'The total quantity of the warehouse receipt freight list (%1) must match the total quantity of warehouse receipts (%2).', Comment = '%1 Total Qty. Freight List, %2 Total Qty. in Whse. Receipt';
    begin
        OnBeforeCreateWhseReceipt(BETFNWhseRcptFreightH, IsHandled, HideDialog);
        if IsHandled then
            exit;

        BETFNWhseRcptFreightH.TestField(Status, BETFNWhseRcptFreightH.Status::Released);

        if not HideDialog then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateWhseRcptQst, BETFNWhseRcptFreightH."No."), false) then
                exit;

        if not TempPurchaseHeader.IsTemporary() then
            Error('');
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.DeleteAll();

        if not TempPurchaseLine.IsTemporary() then
            Error('');
        TempPurchaseLine.Reset();
        TempPurchaseLine.DeleteAll();

        if not TempPurchaseLine2.IsTemporary() then
            Error('');
        TempPurchaseLine2.Reset();
        TempPurchaseLine2.DeleteAll();

        if not TempBETFNPackagePreVariant.IsTemporary() then
            Error('');
        TempBETFNPackagePreVariant.Reset();
        TempBETFNPackagePreVariant.DeleteAll();

        // Group Purchase Lines with needed quantity
        BETFNWhseRcptFreightL.Reset();
        BETFNWhseRcptFreightL.SetRange("Document No.", BETFNWhseRcptFreightH."No.");
        if BETFNWhseRcptFreightL.FindSet(true) then
            repeat
                BETFNWhseReceiptPHeader.Get(BETFNWhseRcptFreightL."Whse. Rcpt. Package No.");
                BETFNWhseReceiptPLine.Reset();
                BETFNWhseReceiptPLine.SetRange("Document No.", BETFNWhseReceiptPHeader."No.");
                if BETFNWhseReceiptPLine.FindSet(true) then
                    repeat
                        WhseRcptPackageQty := BETFNWhseReceiptPLine.Quantity;

                        PurchaseLine.Reset();
                        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
                        PurchaseLine.SetRange("Document No.", BETFNWhseReceiptPLine."Purchase Order No.");
                        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
                        PurchaseLine.SetRange("No.", BETFNWhseReceiptPLine."Item No.");
                        PurchaseLine.SetRange("Variant Code", BETFNWhseReceiptPLine."Variant Code");
                        OnCreateWhseReceiptFilterPurchaseLine(PurchaseLine, BETFNWhseRcptFreightL, BETFNWhseReceiptPLine);
                        if PurchaseLine.FindSet(false) then
                            repeat
                                if PurchaseLine."Outstanding Quantity" <> 0 then begin
                                    if not TempPurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No.") then begin
                                        TempPurchaseLine.Init();
                                        TempPurchaseLine := PurchaseLine;
                                        TempPurchaseLine.Insert();
                                    end;

                                    if WhseRcptPackageQty > TempPurchaseLine."Outstanding Quantity" then
                                        Quantity := TempPurchaseLine."Outstanding Quantity"
                                    else
                                        Quantity := WhseRcptPackageQty;

                                    WhseRcptPackageQty -= Quantity;
                                    TempPurchaseLine."Outstanding Quantity" -= Quantity;
                                    TempPurchaseLine.Modify();

                                    if not TempPurchaseLine2.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No.") then begin
                                        TempPurchaseLine2.Init();
                                        TempPurchaseLine2 := PurchaseLine;
                                        TempPurchaseLine2.Quantity := 0;
                                        TempPurchaseLine2."BET FN Canceled" := BETFNWhseReceiptPHeader."Allow Overship";  // Boolean-Field with a temp. different purpose
                                        TempPurchaseLine2.Insert();
                                    end;

                                    TempPurchaseLine2.Quantity += Quantity;
                                    TempPurchaseLine2.Modify();

                                    if not TempPurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.") then begin
                                        TempPurchaseHeader.Init();
                                        TempPurchaseHeader."Document Type" := PurchaseLine."Document Type";
                                        TempPurchaseHeader."No." := PurchaseLine."Document No.";
                                        TempPurchaseHeader.Insert();
                                    end;
                                end;
                            until (PurchaseLine.Next() = 0) or (WhseRcptPackageQty = 0);

                        if WhseRcptPackageQty > 0 then
                            if BETFNWhseReceiptPHeader."Allow Overship" then begin
                                Quantity := WhseRcptPackageQty;
                                WhseRcptPackageQty -= Quantity;
                                TempPurchaseLine."Outstanding Quantity" -= Quantity;  // Overshipping is always on the last position -> negative temp. Outst. Qty.
                                TempPurchaseLine.Modify();
                                TempPurchaseLine2.Quantity += Quantity;
                                TempPurchaseLine2.Modify();
                            end else
                                Error(OvershipErr, BETFNWhseReceiptPLine."Item No.", BETFNWhseReceiptPLine.Colour, BETFNWhseReceiptPLine."Size Run", BETFNWhseReceiptPLine.Size,
                                      BETFNWhseReceiptPLine."Purchase Order No.");

                        BETFNWhseReceiptPLine.Status := BETFNWhseReceiptPLine.Status::Finished;
                        BETFNWhseReceiptPLine."Whse. Receipt Freight No." := BETFNWhseRcptFreightH."No.";
                        OnCreateWhseReceiptBeforeModifyPackageLine(BETFNWhseReceiptPLine, BETFNWhseRcptFreightH, BETFNWhseRcptFreightL);
                        BETFNWhseReceiptPLine.Modify();
                    until BETFNWhseReceiptPLine.Next() = 0;

                BETFNWhseReceiptPHeader.Status := BETFNWhseReceiptPHeader.Status::Finished;
                BETFNWhseReceiptPHeader.Modify();

                BETFNWhseRcptFreightL.Status := BETFNWhseRcptFreightL.Status::Finished;
                OnCreateWhseReceiptBeforeModifyFreightLine(BETFNWhseRcptFreightH, BETFNWhseRcptFreightL);
                BETFNWhseRcptFreightL.Modify();

                // Count packages for Whse. Rcpt. Doc.
                if not TempBETFNPackagePreVariant.Get(BETFNWhseRcptFreightL."Document No.", BETFNWhseRcptFreightH."Vendor No.", TempPurchaseLine2."Location Code") then begin
                    TempBETFNPackagePreVariant.Init();
                    TempBETFNPackagePreVariant."Document No." := BETFNWhseRcptFreightL."Document No.";
                    TempBETFNPackagePreVariant."Item No." := BETFNWhseRcptFreightH."Vendor No.";
                    TempBETFNPackagePreVariant."Variant Code" := TempPurchaseLine2."Location Code";
                    TempBETFNPackagePreVariant.Insert();
                end;
                TempBETFNPackagePreVariant."Quantity to Pack" += 1;  // No. of Packages
                TempBETFNPackagePreVariant."Quantity Packed" += BETFNWhseReceiptPHeader."Gross Weight";  // Total Weight
                TempBETFNPackagePreVariant."Purchase Order Quantity" += (BETFNWhseReceiptPHeader.Lenght / 100 * BETFNWhseReceiptPHeader.Width / 100 * BETFNWhseReceiptPHeader.Height / 100);  // Total Cubage
                TempBETFNPackagePreVariant.Modify();
            until BETFNWhseRcptFreightL.Next() = 0;

        // Create Whse. Request if the purchase order is completely shipped (in case of overshipping)
        TempPurchaseHeader.Reset();
        if TempPurchaseHeader.FindSet(false) then
            repeat
                PurchaseHeader.Get(TempPurchaseHeader."Document Type", TempPurchaseHeader."No.");
                Clear(WhsePurchRelease);
                WhsePurchRelease.Release(PurchaseHeader);
            until TempPurchaseHeader.Next() = 0;

        // Create Whse. Receipts
        TempPurchaseLine2.Reset();
        if TempPurchaseLine2.FindSet(false) then begin
            if not HideDialog then begin
                Clear(BETFNDialogMgt);
                BETFNDialogMgt.OpenDialog(TempPurchaseLine2.Count(), CreateWhseReceiptsMsg);
            end;
            repeat
                Clear(PurchaseLine);
                PurchaseLine.Get(TempPurchaseLine2."Document Type", TempPurchaseLine2."Document No.", TempPurchaseLine2."Line No.");
                PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");

                OnCreateWhseReceiptBeforeFindWhseReceipt(WarehouseReceiptHeader, BETFNWhseRcptFreightH, PurchaseHeader, TempPurchaseLine2, IsHandled);
                if not IsHandled then
                    FindOrCreateWhseReceiptHeader(WarehouseReceiptHeader, TempPurchaseLine2."Location Code", WorkDate(), BETFNWhseRcptFreightH."No.",
                                                  PurchaseLine."Buy-from Vendor No.", PurchaseHeader);
                SetPackageInfoOnWhseRcptHeader(WarehouseReceiptHeader, TempBETFNPackagePreVariant);

                if TempPurchaseLine2."BET FN Canceled" and not WarehouseReceiptHeader."BET FN Allowance Overship" then begin  // Boolean-Field with a temp. different purpose
                    WarehouseReceiptHeader."BET FN Allowance Overship" := true;
                    WarehouseReceiptHeader.Modify();
                end;

                WarehouseRequest.Get(WarehouseRequest.Type::Inbound, PurchaseLine."Location Code", Database::"Purchase Line", PurchaseLine."Document Type".AsInteger(), PurchaseLine."Document No.");
                WarehouseRequest.TestField("Document Status", WarehouseRequest."Document Status"::Released);
                if WarehouseRequest."Completely Handled" then
                    if not TempPurchaseLine2."BET FN Canceled" then  // Boolean-Field with a temp. different purpose
                        Error(NoOvershipErr, TempPurchaseLine2."No.", TempPurchaseLine2."Document No.");

                if PurchasesWarehouseMgt.CheckIfPurchLine2ReceiptLine(PurchaseLine) or TempPurchaseLine2."BET FN Canceled" then
                    PurchasesWarehouseMgt.PurchLine2ReceiptLine(WarehouseReceiptHeader, PurchaseLine)
                else
                    Error(NoOvershipErr, TempPurchaseLine2."No.", TempPurchaseLine2."Document No.");

                WarehouseReceiptLine.Reset();
                WarehouseReceiptLine.SetCurrentKey("No.", "Item No.", "Source No.", "Location Code", "Variant Code", "Source Type", "Source Subtype", "Due Date");
                WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
                WarehouseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
                WarehouseReceiptLine.SetRange("Source Subtype", TempPurchaseLine2."Document Type");
                WarehouseReceiptLine.SetRange("Source No.", TempPurchaseLine2."Document No.");
                WarehouseReceiptLine.SetRange("Source Line No.", TempPurchaseLine2."Line No.");
                WarehouseReceiptLine.FindFirst();

                WarehouseReceiptLine.Validate("Qty. to Receive", TempPurchaseLine2.Quantity);
                WarehouseReceiptLine."BET FN Whse. Rcpt. Freight No." := BETFNWhseRcptFreightH."No.";
                WarehouseReceiptLine.Modify();

                BETFNWhseReceiptPLine.Reset();
                BETFNWhseReceiptPLine.SetRange("Whse. Receipt Freight No.", BETFNWhseRcptFreightH."No.");
                BETFNWhseReceiptPLine.SetRange("Purchase Order No.", TempPurchaseLine2."Document No.");
                BETFNWhseReceiptPLine.SetRange(Status, BETFNWhseReceiptPLine.Status::Finished);
                BETFNWhseReceiptPLine.SetRange("Item No.", TempPurchaseLine2."No.");
                BETFNWhseReceiptPLine.SetRange("Variant Code", TempPurchaseLine2."Variant Code");
                BETFNWhseReceiptPLine.ModifyAll("Whse. Receipt No.", WarehouseReceiptLine."No.");
                BETFNWhseReceiptPLine.ModifyAll("Whse. Receipt Line No.", WarehouseReceiptLine."Line No.");

                if not HideDialog then
                    BETFNDialogMgt.UpdateDialog(0);
            until TempPurchaseLine2.Next() = 0;
            if not HideDialog then
                BETFNDialogMgt.CloseDialog();
        end;

        // Check that total quantity from Freight List and Packages completely reached the warehouse receipt
        OnCreateWhseReceiptBeforeQtyCheck(BETFNWhseRcptFreightH, TempPurchaseLine2, SkipQtyCheck, ShowWhseReceipt);
        if not SkipQtyCheck then begin
            TempPurchaseLine2.Reset();
            TempPurchaseLine2.CalcSums(Quantity);
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("BET FN Whse. Rcpt. Freight No.", BETFNWhseRcptFreightH."No.");
            WarehouseReceiptLine.CalcSums("Qty. to Receive");
            if TempPurchaseLine2.Quantity <> WarehouseReceiptLine."Qty. to Receive" then
                Error(WhseRcptQtyErr, TempPurchaseLine2.Quantity, WarehouseReceiptLine."Qty. to Receive");
        end;

        BETFNWhseRcptFreightH.Status := BETFNWhseRcptFreightH.Status::Finished;
        BETFNWhseRcptFreightH."Finished From" := CopyStr(UserId(), 1, 50);
        BETFNWhseRcptFreightH."Finished Date" := WorkDate();
        BETFNWhseRcptFreightH."Finished Time" := Time();
        BETFNWhseRcptFreightH.Modify();

        if ShowWhseReceipt then begin
            WarehouseReceiptHeader.Reset();
            WarehouseReceiptHeader.SetRange("BET FN Whse. Rcpt. Freight No.", BETFNWhseRcptFreightH."No.");
            Page.Run(Page::"Warehouse Receipt", WarehouseReceiptHeader);
        end;

        OnAfterCreateWhseReceipt(BETFNWhseRcptFreightH);
    end;

    local procedure FindOrCreateWhseReceiptHeader(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; LocationCode: Code[10]; PostingDate: Date; WhseRcptFreightNo: Code[20];
                                                  VendorNo: Code[20]; PurchaseHeader: Record "Purchase Header")
    begin
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetRange("Location Code", LocationCode);
        WarehouseReceiptHeader.SetRange("BET FN Vendor No", VendorNo);
        WarehouseReceiptHeader.SetRange("BET FN Whse. Rcpt. Freight No.", WhseRcptFreightNo);
        OnFindOrCreateWhseReceiptHeaderFilter(WarehouseReceiptHeader, LocationCode, PostingDate, WhseRcptFreightNo, VendorNo, PurchaseHeader);
        if not WarehouseReceiptHeader.FindFirst() then begin
            WarehouseReceiptHeader.Reset();
            WarehouseReceiptHeader.Init();
            WarehouseReceiptHeader."No." := '';
            WarehouseReceiptHeader.Insert(true);

            WarehouseReceiptHeader.Validate("Location Code", LocationCode);
            WarehouseReceiptHeader.Validate("BET FN Destination Type", WarehouseReceiptHeader."BET FN Destination Type"::Vendor);
            WarehouseReceiptHeader.Validate("BET FN Destination No", VendorNo);
            WarehouseReceiptHeader."Posting Date" := PostingDate;
            WarehouseReceiptHeader."BET FN Whse. Rcpt. Freight No." := WhseRcptFreightNo;
            WarehouseReceiptHeader."BET FN Source Type" := Database::"Purchase Line";
            WarehouseReceiptHeader."BET FN Expected Receipt Date" := PurchaseHeader."Expected Receipt Date";
            OnFindOrCreateWhseReceiptHeaderBeforeModify(WarehouseReceiptHeader, PurchaseHeader);
            WarehouseReceiptHeader.Modify();
        end;
    end;

    local procedure SetPackageInfoOnWhseRcptHeader(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant")
    begin
        if BETFNPackagePreVariant.Get(WarehouseReceiptHeader."BET FN Whse. Rcpt. Freight No.", WarehouseReceiptHeader."BET FN Destination No", WarehouseReceiptHeader."Location Code") then begin
            if WarehouseReceiptHeader."BET FN Type Of Shipment" in [WarehouseReceiptHeader."BET FN Type Of Shipment"::" ", WarehouseReceiptHeader."BET FN Type Of Shipment"::Package] then begin
                if WarehouseReceiptHeader."BET FN Type Of Shipment" = WarehouseReceiptHeader."BET FN Type Of Shipment"::" " then
                    WarehouseReceiptHeader."BET FN Type Of Shipment" := WarehouseReceiptHeader."BET FN Type Of Shipment"::Package;
                WarehouseReceiptHeader."BET FN No Of Boxes" := BETFNPackagePreVariant."Quantity to Pack";
                WarehouseReceiptHeader."BET FN Weight" := BETFNPackagePreVariant."Quantity Packed";
                WarehouseReceiptHeader."BET FN Unit Volume" := BETFNPackagePreVariant."Purchase Order Quantity";
                WarehouseReceiptHeader.Modify();
            end;
            BETFNPackagePreVariant.Delete();
        end;
    end;

    procedure UpdateScanLinesFromWhseRcptPackage(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; var BETFNScanCheckLine2: Record "BET FN Scan Check Line")
    begin
        BETFNScanCheckLine2.Reset();
        if BETFNScanCheckLine2.FindSet(false) then
            repeat
                if BETFNScanCheckLine.Get(BETFNScanCheckLine2."Document No.", BETFNScanCheckLine2."Line No.") then begin
                    BETFNScanCheckLine := BETFNScanCheckLine2;
                    BETFNScanCheckLine.Modify();
                end;
            until BETFNScanCheckLine2.Next() = 0;
    end;

    procedure PrintWhseRcptFreightList(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    var
        BETFNWhseRcptFreightH2: Record "BET FN Whse. Rcpt. Freight H.";
    begin
        BETFNWhseRcptFreightH2.Reset();
        BETFNWhseRcptFreightH2.Get(BETFNWhseRcptFreightH."No.");
        BETFNWhseRcptFreightH2.SetRecFilter();
        Report.Run(Report::"BET FN Whse Rcpt Freight List", true, true, BETFNWhseRcptFreightH2);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSelectWhseRcptPackagesFilter(var BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSelectWhseRcptPackagesAfterCreateFreightLine(var BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L."; BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanPackageNo(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; var ScanField: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRelease(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterRelease(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReOpen(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReOpen(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetStatusFreightLine(var BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L."; BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; BETFNWhseReceiptPStatus: Enum "BET FN Whse. Receipt P. Status")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateWhseReceipt(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; var IsHandled: Boolean; var HideDialog: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptFilterPurchaseLine(var PurchaseLine: Record "Purchase Line"; BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L."; BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptBeforeModifyPackageLine(var BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line"; BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; var BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptBeforeModifyFreightLine(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; var BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptBeforeQtyCheck(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; var PurchaseLine: Record "Purchase Line"; var SkipQtyCheck: Boolean; var ShowWhseReceipt: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseReceiptBeforeFindWhseReceipt(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateWhseReceipt(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFindOrCreateWhseReceiptHeaderFilter(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; LocationCode: Code[10]; PostingDate: Date; WhseRcptFreightNo: Code[20]; VendorNo: Code[20]; PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFindOrCreateWhseReceiptHeaderBeforeModify(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; PurchaseHeader: Record "Purchase Header")
    begin
    end;
}
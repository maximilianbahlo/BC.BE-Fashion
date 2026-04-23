codeunit 5581064 "BET FN Package Pre. Scan Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Package Pre. Int. P." = r,
                      tabledata "BET FN Package Pre. Setup" = r,
                      tabledata "BET FN Package Pre. Variant" = rm,
                      tabledata "BET FN Package Preacqu. Header" = rm,
                      tabledata "BET FN Package Preacqu. Line" = r,
                      tabledata "BET FN Package Preacqu. Unit" = rm,
                      tabledata "BET FN Package Pre. Scan Buf." = ri,
                      tabledata "BET FN Package Pre. S. B. Line" = rimd,
                      tabledata "BET FN Shipping Unit" = r,
                      tabledata "BET FN Whse. Receipt P. Header" = r,
                      tabledata "BET FN Whse. Receipt P. Line" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "User Setup" = r,
                      tabledata "Warehouse Receipt Line" = r;

    procedure GetShippingUnit(var BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf.")
    var
        BETFNShippingUnit: Record "BET FN Shipping Unit";
    begin
        if BETFNShippingUnit.Get(BETFNPackagePreScanBuf."Shipping Unit") then begin
            BETFNPackagePreScanBuf.Lenght := BETFNShippingUnit."Length (inside) cm";
            BETFNPackagePreScanBuf.Width := BETFNShippingUnit."Width (inside) cm";
            BETFNPackagePreScanBuf.Height := BETFNShippingUnit."Height (inside) cm";
        end;
    end;

    procedure OpenScanPageFromPackageAcquisition(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
        UserSetup: Record "User Setup";
        BETFNPackagePreScanpage: Page "BET FN Package Pre. Scanpage";
        DocumentFinishedErr: Label 'You cannot use the scan page because the document is already finished.';
        PackageExistErr: Label 'You can not use the Scanpage because there are already packages created by the matrix.';
    begin
        BETFNPackagePreacquHeader.TestField("No.");
        BETFNPackagePreacquHeader.TestField("Purchase Order No.");

        UserSetup.Get(UserId());
        if UserSetup."BET FN Vendor No." <> '' then
            BETFNPackagePreacquHeader.TestField("Vendor No.");

        if BETFNPackagePreacquHeader.Status = BETFNPackagePreacquHeader.Status::Finished then
            Error(DocumentFinishedErr);

        if not BETFNPackagePreacquHeader."Input by Scanning" then begin
            BETFNPackagePreIntP.Reset();
            BETFNPackagePreIntP.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
            if not BETFNPackagePreIntP.IsEmpty() then
                Error(PackageExistErr);
        end;

        OnOpenScanPageFromPackageAcquisitionChecks(BETFNPackagePreacquHeader);

        Clear(BETFNPackagePreScanpage);
        BETFNPackagePreScanpage.SetGlobals(BETFNPackagePreacquHeader);
        BETFNPackagePreScanpage.RunModal();
    end;

    procedure OpenScanPage(var BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
        BETFNPackagePreScanBuf.Init();
        BETFNPackagePreScanBuf."Line No." := 0;
        BETFNPackagePreScanBuf."Vendor No." := BETFNPackagePreacquHeader."Vendor No.";
        BETFNPackagePreScanBuf."Vendor Name" := BETFNPackagePreacquHeader."Vendor Name";
        BETFNPackagePreScanBuf."Purchase Order No." := BETFNPackagePreacquHeader."Purchase Order No.";
        BETFNPackagePreScanBuf."Shipping Unit" := BETFNPackagePreacquHeader."Shipping Unit";

        BETFNPackagePreScanBuf.Lenght := BETFNPackagePreacquHeader.Lenght;
        BETFNPackagePreScanBuf.Width := BETFNPackagePreacquHeader.Width;
        BETFNPackagePreScanBuf.Height := BETFNPackagePreacquHeader.Height;
        BETFNPackagePreScanBuf."Allow Overship" := BETFNPackagePreacquHeader."Allow Overship";
        OnOpenScanPageBeforeInsert(BETFNPackagePreScanBuf, BETFNPackagePreacquHeader);
        BETFNPackagePreScanBuf.Insert();
    end;

    procedure ScanEAN(BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; var BETFNPackagePreSBLine2: Record "BET FN Package Pre. S. B. Line"; var ScanField: Code[20])
    var
        ItemReference: Record "Item Reference";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        UserSetup: Record "User Setup";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        IsHandled: Boolean;
        SkipCheck: Boolean;
        OutstQty: Decimal;
        Quantity: Decimal;
        NextLineNo: Integer;
        OutstQtyErr: Label 'There is not enough outstanding quanity for item %1, colour %2, size run %3 and size %4.', Comment = '%1 Item No., %2 Colour Code, %3 Size Run Code, %4 Size Code';
        ScannedValueErr: Label 'The scanned value does not correspond to any known EAN.';
    begin
        OnBeforeScanEAN(BETFNPackagePreScanBuf, BETFNPackagePreSBLine, BETFNPackagePreSBLine2, ScanField, IsHandled);
        if IsHandled then
            exit;

        if ScanField = '' then
            exit;

        UserSetup.Get(UserId());
        if UserSetup."BET FN Vendor No." <> '' then
            BETFNPackagePreScanBuf.TestField("Vendor No.");
        BETFNPackagePreScanBuf.TestField("Purchase Order No.");
        if BETFNPackagePreScanBuf.Cancel then
            Quantity := -BETFNPackagePreScanBuf."Quantity Factor"
        else
            Quantity := BETFNPackagePreScanBuf."Quantity Factor";

        OnScanEANBeforeGetGTIN(ItemReference, ScanField, IsHandled, SkipCheck);
        if not IsHandled then begin
            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", ScanField);

            if not ItemReference.FindFirst() then
                Error(ScannedValueErr);
        end;

        ScanField := '';
        ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code");

        if (not BETFNPackagePreScanBuf."Allow Overship") and (not BETFNPackagePreScanBuf.Cancel) and (not SkipCheck) then begin
            // Restmenge der Artikelvariante in Bestellung ermitteln
            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
            PurchaseLine.SetRange("Document No.", BETFNPackagePreScanBuf."Purchase Order No.");
            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
            PurchaseLine.SetRange("No.", ItemVariant."Item No.");
            PurchaseLine.SetRange("Variant Code", ItemVariant.Code);
            PurchaseLine.CalcSums("Outstanding Quantity");
            OutstQty := PurchaseLine."Outstanding Quantity";

            // Was wurde bereits gescannt
            BETFNPackagePreSBLine2.Reset();
            BETFNPackagePreSBLine2.SetRange("Item No.", ItemVariant."Item No.");
            BETFNPackagePreSBLine2.SetRange("Variant Code", ItemVariant.Code);
            BETFNPackagePreSBLine2.CalcSums(Quantity);
            OutstQty -= BETFNPackagePreSBLine2.Quantity;

            // Was davon ist bereits gepackt, aber noch nicht im WE
            BETFNWhseReceiptPLine.Reset();
            BETFNWhseReceiptPLine.SetCurrentKey("Purchase Order No.", "Item No.", "Variant Code", Status);
            BETFNWhseReceiptPLine.SetRange("Purchase Order No.", BETFNPackagePreScanBuf."Purchase Order No.");
            BETFNWhseReceiptPLine.SetRange("Item No.", ItemVariant."Item No.");
            BETFNWhseReceiptPLine.SetRange("Variant Code", ItemVariant.Code);
            BETFNWhseReceiptPLine.SetRange(Status, BETFNWhseReceiptPLine.Status::Open);
            BETFNWhseReceiptPLine.CalcSums(Quantity);
            OutstQty -= BETFNWhseReceiptPLine.Quantity;

            // Was ist bereits im WE, aber noch nicht gebucht
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            WarehouseReceiptLine.SetRange("Source Subtype", PurchaseLine."Document Type"::Order);
            WarehouseReceiptLine.SetRange("Source No.", BETFNPackagePreScanBuf."Purchase Order No.");
            WarehouseReceiptLine.SetRange("Item No.", ItemVariant."Item No.");
            WarehouseReceiptLine.SetRange("Variant Code", ItemVariant.Code);
            WarehouseReceiptLine.CalcSums("Qty. Outstanding");
            OutstQty -= WarehouseReceiptLine."Qty. Outstanding";

            OnScanEANBeforeQtyCheck(BETFNPackagePreScanBuf, ItemVariant, OutstQty);

            if OutstQty <= 0 then
                Error(OutstQtyErr, ItemVariant."Item No.", ItemVariant."BET FN Colour", ItemVariant."BET FN Size Run", ItemVariant."BET FN Size");
        end;

        Clear(NextLineNo);
        BETFNPackagePreSBLine2.Reset();
        if BETFNPackagePreSBLine2.FindLast() then
            NextLineNo := BETFNPackagePreSBLine2."Line No.";

        // Neue temp. Zeile schreiben oder Menge erhöhen
        BETFNPackagePreSBLine2.Reset();
        BETFNPackagePreSBLine2.SetRange("Item No.", ItemVariant."Item No.");
        BETFNPackagePreSBLine2.SetRange("Variant Code", ItemVariant.Code);
        if not BETFNPackagePreSBLine2.FindFirst() then
            if not BETFNPackagePreScanBuf.Cancel then begin
                CreateScanLine(BETFNPackagePreSBLine2, NextLineNo, ItemVariant."Item No.", ItemVariant.Code, CopyStr(ItemReference."Reference No.", 1, 20));
                Clear(BETFNPackagePreSBLine);
                BETFNPackagePreSBLine.Init();
                BETFNPackagePreSBLine := BETFNPackagePreSBLine2;
                BETFNPackagePreSBLine.Insert();
            end else
                exit;

        BETFNPackagePreSBLine2.Quantity += Quantity;
        BETFNPackagePreSBLine2.Modify();
        BETFNPackagePreSBLine.Get(BETFNPackagePreSBLine2."Line No.");
        BETFNPackagePreSBLine.Quantity += Quantity;
        BETFNPackagePreSBLine.Modify();

        OnScanEANAfterCreateScanLineGTIN(BETFNPackagePreSBLine, BETFNPackagePreSBLine2, ItemVariant, ItemReference, BETFNPackagePreScanBuf);

        if BETFNPackagePreScanBuf.Cancel then
            if BETFNPackagePreSBLine2.Quantity < 0 then begin
                BETFNPackagePreSBLine2.Delete();
                BETFNPackagePreSBLine.Delete();
            end;
    end;

    local procedure CreateScanLine(var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; var NextLineNo: Integer; ItemNo: Code[20]; VariantCode: Code[10]; EANCode: Code[20])
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        Item.Get(ItemNo);
        ItemVariant.Get(ItemNo, VariantCode);

        Clear(BETFNPackagePreSBLine);
        BETFNPackagePreSBLine.Init();
        NextLineNo += 10000;
        BETFNPackagePreSBLine."Line No." := NextLineNo;
        BETFNPackagePreSBLine."Item No." := ItemVariant."Item No.";
        BETFNPackagePreSBLine."Item No. 2" := Item."No. 2";
        BETFNPackagePreSBLine."Variant Code" := ItemVariant.Code;

        BETFNPackagePreSBLine.Colour := ItemVariant."BET FN Colour";
        BETFNPackagePreSBLine."Size Run" := ItemVariant."BET FN Size Run";
        BETFNPackagePreSBLine.Size := ItemVariant."BET FN Size";
        BETFNPackagePreSBLine."GTIN Code" := EANCode;
        BETFNPackagePreSBLine.Insert();
    end;

    procedure CreateReceiptPackageFromScanPage(BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; var BETFNPackagePreSBLine2: Record "BET FN Package Pre. S. B. Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
        BETFNPackagePreacquHeader2: Record "BET FN Package Preacqu. Header";
        BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
        BETFNPackagePreMatrixMgt: Codeunit "BET FN Package Pre. Matrix Mgt";
        BETFNPackagePreMgt: Codeunit "BET FN Package Pre. Mgt.";
        IsHandled: Boolean;
        NextIntPackageNo: Integer;
        NextLineNo: Integer;
        NoCreateErr: Label 'There is nothing to create.';
    begin
        OnBeforeCreateReceiptPackageFromScanPage(BETFNPackagePreScanBuf, BETFNPackagePreSBLine, BETFNPackagePreSBLine2, BETFNPackagePreacquHeader, IsHandled);
        if IsHandled then
            exit;

        BETFNPackagePreSetup.Get();
        BETFNPackagePreSetup.TestField("Whse. Receipt Package Nos.");
        Clear(NextLineNo);
        BETFNPackagePreSBLine.Reset();
        if BETFNPackagePreSBLine.FindSet(false) then begin
            BETFNPackagePreMgt.CreateWhseReceiptPackageHeader(BETFNWhseReceiptPHeader, BETFNPackagePreScanBuf."Vendor No.", BETFNPackagePreacquHeader."No.", BETFNPackagePreScanBuf."Allow Overship",
                                                              BETFNPackagePreScanBuf.Lenght, BETFNPackagePreScanBuf.Width, BETFNPackagePreScanBuf.Height, BETFNPackagePreScanBuf."Net Weight",
                                                              BETFNPackagePreScanBuf."Gross Weight", BETFNPackagePreSetup);
            OnCreateReceiptPackageFromScanPageAfterCreatePackageHeader(BETFNWhseReceiptPHeader, BETFNPackagePreScanBuf, BETFNPackagePreSBLine, BETFNPackagePreacquHeader);

            BETFNPackagePreSBLine2.Reset();
            BETFNPackagePreSBLine2.CalcSums(Quantity);

            Clear(NextIntPackageNo);
            BETFNPackagePreIntP.Reset();
            BETFNPackagePreIntP.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
            if BETFNPackagePreIntP.FindLast() then
                NextIntPackageNo := BETFNPackagePreIntP."Internal Package No.";
            NextIntPackageNo += 1;

            BETFNPackagePreMatrixMgt.CreateInteralPackage(BETFNPackagePreIntP, BETFNPackagePreacquHeader."No.", NextIntPackageNo, BETFNPackagePreScanBuf.Lenght, BETFNPackagePreScanBuf.Width,
                                                          BETFNPackagePreScanBuf.Height, BETFNPackagePreScanBuf."Net Weight", BETFNPackagePreScanBuf."Gross Weight", BETFNPackagePreSBLine2.Quantity,
                                                          1, BETFNPackagePreSBLine2.Quantity);

            repeat
                BETFNPackagePreMgt.CreateWhseReceiptPackageLine(BETFNWhseReceiptPLine, NextLineNo, BETFNWhseReceiptPHeader, BETFNPackagePreScanBuf."Purchase Order No.",
                                                                BETFNPackagePreSBLine.Quantity, BETFNPackagePreSBLine."Item No.", BETFNPackagePreSBLine."Item No. 2",
                                                                BETFNPackagePreSBLine."Variant Code", BETFNPackagePreSBLine.Colour, BETFNPackagePreSBLine."Size Run",
                                                                BETFNPackagePreSBLine.Size, BETFNPackagePreacquHeader."Unit of Measure Code");
                OnCreateReceiptPackageFromScanPageAfterCreatePackageLine(BETFNWhseReceiptPLine, BETFNWhseReceiptPHeader, BETFNPackagePreScanBuf, BETFNPackagePreSBLine, BETFNPackagePreacquHeader);

                BETFNPackagePreacquUnit.Get(BETFNPackagePreacquHeader."No.", BETFNPackagePreSBLine."Item No.", BETFNPackagePreSBLine."Size Run", BETFNPackagePreSBLine.Size);
                BETFNPackagePreacquUnit."Quantity Packed" += BETFNPackagePreSBLine.Quantity;
                BETFNPackagePreacquUnit.Modify();

                BETFNPackagePreVariant.Get(BETFNPackagePreacquHeader."No.", BETFNPackagePreSBLine."Item No.", BETFNPackagePreSBLine."Variant Code");
                BETFNPackagePreVariant."Quantity Packed" += BETFNPackagePreSBLine.Quantity;
                BETFNPackagePreVariant.Modify();

                Clear(BETFNPackagePreacquLine);
                BETFNPackagePreMatrixMgt.CreatePackagePreLine(BETFNPackagePreacquLine, BETFNPackagePreacquHeader."No.", NextIntPackageNo, BETFNPackagePreSBLine."Item No.",
                                                              BETFNPackagePreSBLine."Item No. 2", BETFNPackagePreSBLine."Variant Code", BETFNPackagePreSBLine.Colour,
                                                              BETFNPackagePreVariant."Size Run Group", BETFNPackagePreSBLine."Size Run", BETFNPackagePreSBLine.Size,
                                                              BETFNPackagePreSBLine.Quantity);
            until BETFNPackagePreSBLine.Next() = 0;
        end else
            Error(NoCreateErr);

        BETFNPackagePreSBLine.Reset();
        BETFNPackagePreSBLine.DeleteAll();

        BETFNPackagePreSBLine2.Reset();
        BETFNPackagePreSBLine2.DeleteAll();

        BETFNPackagePreacquHeader2.Get(BETFNPackagePreacquHeader."No.");
        BETFNPackagePreacquHeader2."Input by Scanning" := true;
        BETFNPackagePreacquHeader2.Status := BETFNPackagePreacquHeader2.Status::"Processing Packages";
        BETFNPackagePreacquHeader2.Modify();

        if BETFNPackagePreSetup."Print Package Label" then begin
            BETFNWhseReceiptPHeader.Get(BETFNWhseReceiptPHeader."No.");
            BETFNWhseReceiptPHeader.SetRecFilter();
            BETFNPackagePreMgt.PrintWhseRcptPackageLabel(BETFNWhseReceiptPHeader, false);
        end;

        OnAfterCreateReceiptPackageFromScanPage(BETFNPackagePreScanBuf, BETFNPackagePreacquHeader2);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnOpenScanPageFromPackageAcquisitionChecks(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnOpenScanPageBeforeInsert(var BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScanEAN(BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; var BETFNPackagePreSBLine2: Record "BET FN Package Pre. S. B. Line"; var ScanField: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('38558: replaced by OnScanEANBeforeGetGTIN, switch to the new event immediately.', '26.3')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnScanEANBeforeGetEAN(var BETFNEAN: Record "BET FN EAN"; var ScanField: Code[20]; var IsHandled: Boolean; var SkipCheck: Boolean)
#pragma warning restore AL0432
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnScanEANBeforeGetGTIN(var ItemReference: Record "Item Reference"; var ScanField: Code[20]; var IsHandled: Boolean; var SkipCheck: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnScanEANBeforeQtyCheck(BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; ItemVariant: Record "Item Variant"; var OutstQty: Decimal)
    begin
    end;

    [Obsolete('38558: replaced by OnScanEANAfterCreateScanLineGTIN, switch to the new event immediately.', '26.3')]
    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnScanEANAfterCreateScanLine(var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; var BETFNPackagePreSBLine2: Record "BET FN Package Pre. S. B. Line"; ItemVariant: Record "Item Variant"; BETFNEAN: Record "BET FN EAN"; BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf.")
#pragma warning restore AL0432
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnScanEANAfterCreateScanLineGTIN(var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; var BETFNPackagePreSBLine2: Record "BET FN Package Pre. S. B. Line"; ItemVariant: Record "Item Variant"; ItemReference: Record "Item Reference"; BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateReceiptPackageFromScanPage(BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; var BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; var BETFNPackagePreSBLine2: Record "BET FN Package Pre. S. B. Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateReceiptPackageFromScanPageAfterCreatePackageHeader(var BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateReceiptPackageFromScanPageAfterCreatePackageLine(var BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line"; BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header"; BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; BETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateReceiptPackageFromScanPage(var BETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf."; var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    begin
    end;
}
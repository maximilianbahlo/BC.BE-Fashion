namespace BeTerna.Fashion.Test.Purchase;

using System.Security.User;
using Microsoft.Purchases.Vendor;
using Microsoft.Purchases.Document;
/// <summary>
/// This codeunit provides a library for supplier portal related functionality.
/// 
/// [FEATURE] [purchase]
/// </summary>
codeunit 92038 "BET FN Library - S. Portal"
{
    Access = Public;

    procedure SetVendorNoInUserSetup(Vendor: Record Vendor)
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get(UserId()) then begin
            UserSetup."BET FN Vendor No." := Vendor."No.";
            UserSetup.Modify();
        end
        else begin
            UserSetup.Init();
            UserSetup.Validate("User ID", UserId());
            UserSetup."BET FN Vendor No." := Vendor."No.";
            UserSetup.Insert(true);
        end;
    end;

    procedure CreatePackagePreacquisition(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; AllowOvership: Boolean)
    begin
        BETFNPackagePreacquHeader.Init();
        BETFNPackagePreacquHeader."No." := '';
        BETFNPackagePreacquHeader."Allow Overship" := AllowOvership;
        BETFNPackagePreacquHeader.Insert(true);
    end;

    procedure AssignItemAndPurchaseOrderToPackagePre(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; PurchaseHeader: Record "Purchase Header")
    begin
        BETFNPackagePreacquHeader.Validate("Purchase Order No.", PurchaseHeader."No.");
        BETFNPackagePreacquHeader.Modify();
    end;

    procedure ScanItemEANInPackagePreAndCreatePackage(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; PurchaseHeader: Record "Purchase Header"; QuantityFactor: Integer;
                                                      PurchaseLine: Record "Purchase Line")
    var
        TempBETFNPackagePreScanBuf: Record "BET FN Package Pre. Scan Buf." temporary;
        TempBETFNPackagePreSBLine: Record "BET FN Package Pre. S. B. Line" temporary;
        TempBETFNPackagePreSBLine2: Record "BET FN Package Pre. S. B. Line" temporary;
        BETFNPackagePreScanMgt: Codeunit "BET FN Package Pre. Scan Mgt.";
        EANCode: Code[20];
    begin
        EANCode := CopyStr(PurchaseLine."BET FN GTIN Code", 1, MaxStrLen(EANCode));

        BETFNPackagePreScanMgt.OpenScanPage(TempBETFNPackagePreScanBuf, BETFNPackagePreacquHeader);
        TempBETFNPackagePreScanBuf."Quantity Factor" := QuantityFactor;
        TempBETFNPackagePreScanBuf.Modify();
        BETFNPackagePreScanMgt.ScanEAN(TempBETFNPackagePreScanBuf, TempBETFNPackagePreSBLine, TempBETFNPackagePreSBLine2, EANCode);
        BETFNPackagePreScanMgt.CreateReceiptPackageFromScanPage(TempBETFNPackagePreScanBuf, TempBETFNPackagePreSBLine, TempBETFNPackagePreSBLine2, BETFNPackagePreacquHeader);
        BETFNPackagePreacquHeader.Get(BETFNPackagePreacquHeader."No.");
    end;

    procedure GetFirstPurchLine(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindFirst();
    end;

    procedure SimulateMatrixInputAndDisbandMatrix(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
        TempBETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line" temporary;
        TempBETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit" temporary;
        TempBETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot" temporary;
        TempBETFNPackagePreVariant: Record "BET FN Package Pre. Variant" temporary;
        TempBETFNPackagePreIntP: Record "BET FN Package Pre. Int. P." temporary;
        BETFNPackagePreMatrixMgt: Codeunit "BET FN Package Pre. Matrix Mgt";
    begin
        BETFNPackagePreVariant.Reset();
        BETFNPackagePreVariant.Get(BETFNPackagePreacquHeader."No.", PurchaseLine."No.", PurchaseLine."Variant Code");
        TempBETFNPackagePreVariant.Init();
        TempBETFNPackagePreVariant := BETFNPackagePreVariant;
        TempBETFNPackagePreVariant."Quantity to Pack" := 1;
        TempBETFNPackagePreVariant."Quantity Packed" := 1;
        TempBETFNPackagePreVariant.Insert();

        BETFNPackagePreacquUnit.Reset();
        BETFNPackagePreacquUnit.Get(BETFNPackagePreacquHeader."No.", PurchaseLine."No.", PurchaseLine."BET FN Size Run", PurchaseLine."BET FN Size");
        TempBETFNPackagePreacquUnit.Init();
        TempBETFNPackagePreacquUnit := BETFNPackagePreacquUnit;
        TempBETFNPackagePreacquUnit."Quantity to Pack" := 1;
        TempBETFNPackagePreacquUnit."Quantity Packed" := 1;
        TempBETFNPackagePreacquUnit.Insert();

        BETFNPackagePreMatrixMgt.CreateInteralPackage(TempBETFNPackagePreIntP, BETFNPackagePreacquHeader."No.", 1, 30, 40, 50, 2, 3, 1, 1, 1);
        BETFNPackagePreMatrixMgt.CreatePackagePreLine(TempBETFNPackagePreacquLine, BETFNPackagePreacquHeader."No.", 1, PurchaseLine."No.", PurchaseLine."BET FN No 2",
                                                      PurchaseLine."Variant Code", PurchaseLine."BET FN Colour", TempBETFNPackagePreVariant."Size Run Group",
                                                      PurchaseLine."BET FN Size Run", PurchaseLine."BET FN Size", 1);

        BETFNPackagePreMatrixMgt.DisbandMatrix(BETFNPackagePreacquHeader, TempBETFNPackagePreacquUnit, TempBETFNPackagePreacquLot, TempBETFNPackagePreVariant, TempBETFNPackagePreIntP,
                                               TempBETFNPackagePreacquLine);
        BETFNPackagePreacquHeader.Get(BETFNPackagePreacquHeader."No.");
    end;

    procedure CreateWhseRcptPackages(var BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePreMgt: Codeunit "BET FN Package Pre. Mgt.";
    begin
        BETFNPackagePreMgt.CreateWhseReceiptPackages(BETFNPackagePreacquHeader);
    end;

    procedure CreateWhseRcptFreightList(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    begin
        BETFNWhseRcptFreightH.Init();
        BETFNWhseRcptFreightH."No." := '';
        BETFNWhseRcptFreightH.Insert(true);
    end;

    procedure ScanWhseRcptPackage(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H."; BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header")
    var
        BETFNWhseRcptFrMgt: Codeunit "BET FN Whse. Rcpt. Fr. Mgt.";
        ScanField: Code[20];
    begin
        ScanField := BETFNWhseReceiptPHeader."No.";
        BETFNWhseRcptFrMgt.ScanPackageNo(BETFNWhseRcptFreightH, ScanField);
    end;

    procedure ReleaseWhseRcptFreightList(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    var
        BETFNWhseRcptFrMgt: Codeunit "BET FN Whse. Rcpt. Fr. Mgt.";
    begin
        BETFNWhseRcptFrMgt.Release(BETFNWhseRcptFreightH);
    end;

    procedure FinishWhseRcptFreightList(var BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    var
        BETFNWhseRcptFrMgt: Codeunit "BET FN Whse. Rcpt. Fr. Mgt.";
    begin
        BETFNWhseRcptFrMgt.CreateWhseReceipt(BETFNWhseRcptFreightH);
    end;

    procedure PreparePurchaseOrderForPackagePre(var PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
        FirstLinePassed: Boolean;
    begin
        // There will be only one line/item in the purchase order, so no selection dialog is needed
        Clear(FirstLinePassed);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindSet(true) then
            repeat
                if FirstLinePassed then
                    PurchaseLine.Delete(true)
                else
                    FirstLinePassed := true;
            until PurchaseLine.Next() = 0;
    end;
}

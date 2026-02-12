namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Warehouse.Document;
using Microsoft.Purchases.Vendor;
using Microsoft.Purchases.Document;
codeunit 92066 "BET FN Library Whse. Receipt"
{
    Access = Public;

    procedure SetWhseQtyToReceive(SourceType: Integer; SourceNo: Code[20]; OverReceipt: Boolean; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source Type", SourceType);
        WarehouseReceiptLine.SetRange("Source No.", SourceNo);
        WarehouseReceiptLine.FindSet();
        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        if OverReceipt then begin
            WarehouseReceiptHeader."BET FN Allowance Overship" := true;
            WarehouseReceiptHeader.Modify();
        end;
        repeat
            if OverReceipt then
                WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity + 1)
            else
                WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;
    end;

    procedure SetVendorFields(var Vendor: Record Vendor)
    var
        OverReceiptCode: Code[10];
    begin
        CreateOverReceiptCode(OverReceiptCode, 100);
        Vendor."Over-Receipt Code" := OverReceiptCode;
        Vendor.Modify();
    end;

    procedure CreateOverReceiptCode(var Code: Code[10]; OverReceiptTolerance: Decimal)
    var
        OverReceiptCode: Record "Over-Receipt Code";
        LibraryUtility: Codeunit "Library - Utility";
    begin
        OverReceiptCode.Reset();
        OverReceiptCode.Init();
        Code := LibraryUtility.GenerateRandomCode(OverReceiptCode.FieldNo(Code), DATABASE::"Over-Receipt Code");
        OverReceiptCode."Code" := Code;
        OverReceiptCode."Over-Receipt Tolerance %" := OverReceiptTolerance;
        OverReceiptCode.Insert(true);
    end;
}

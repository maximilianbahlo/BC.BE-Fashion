codeunit 5079357 "BET FN IC Whse Receipt Buf"
{
    SingleInstance = true;

    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";

    procedure ClearBuffer()
    begin
        Clear(WarehouseReceiptHeader);
    end;

    procedure SetWarehouseReceiptHeader(var WarehouseReceiptHeaderVar: Record "Warehouse Receipt Header")
    begin
        WarehouseReceiptHeader := WarehouseReceiptHeaderVar;
    end;

    procedure GetWarehouseReceiptHeader(var WarehouseReceiptHeaderVar: Record "Warehouse Receipt Header")
    begin
        WarehouseReceiptHeaderVar := WarehouseReceiptHeader;
    end;
}
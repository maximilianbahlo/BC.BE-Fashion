/// <summary>
/// [warehouse-receipt]
/// Modules: 
/// </summary>
codeunit 5138716 "BET FN Warehouse Rcpt Hdr Func"
{
    Access = Public;
    Permissions = tabledata "Warehouse Receipt Line" = r;

    /// <summary>
    /// CheckIfLinesExists_FN.
    /// </summary>
    /// <param name="WhsRecHeader_PT">Record "Warehouse Receipt Header".</param>
    procedure CheckIfLinesExists_FN(WhsRecHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        ModifyNotAllowedErr: Label 'Modify not allowed, lines existing.';
    begin
        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsRecHeader_PT."No.");
        if not WhsRecLine_LT.IsEmpty() then
            Error(ModifyNotAllowedErr);
    end;

    procedure UpdateCurrencyFromVendor_FN(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        Vendor_LT: Record Vendor;
    begin
        if Vendor_LT.Get(WarehouseReceiptHeader."BET FN Vendor No") then
            WarehouseReceiptHeader."BET FN Currency Code" := Vendor_LT."Currency Code"
        else
            WarehouseReceiptHeader."BET FN Currency Code" := '';
    end;

    procedure UpdateDestinationData_FN(var WhseRcptHeader: Record "Warehouse Receipt Header"; xWhseRcptHeader: Record "Warehouse Receipt Header")
    var
        Customer_LT: Record Customer;
        Location_LT: Record Location;
        Vendor_LT: Record Vendor;
    begin
        if WhseRcptHeader."BET FN Destination No" <> xWhseRcptHeader."BET FN Destination No" then begin
            CheckIfLinesExists_FN(WhseRcptHeader);

            WhseRcptHeader."BET FN Currency Code" := '';
            WhseRcptHeader."BET FN Destination Name" := '';

            case WhseRcptHeader."BET FN Destination Type" of
                WhseRcptHeader."BET FN Destination Type"::Vendor:
                    if Vendor_LT.Get(WhseRcptHeader."BET FN Destination No") then begin
                        WhseRcptHeader."BET FN Currency Code" := Vendor_LT."Currency Code";
                        WhseRcptHeader."BET FN Vendor No" := Vendor_LT."No."; //old FN
                        WhseRcptHeader."BET FN Destination Name" := Vendor_LT.Name;
                    end;
                WhseRcptHeader."BET FN Destination Type"::Customer:
                    if Customer_LT.Get(WhseRcptHeader."BET FN Destination No") then begin
                        WhseRcptHeader."BET FN Currency Code" := Customer_LT."Currency Code";
                        WhseRcptHeader."BET FN Destination Name" := Customer_LT.Name;
                    end;
                WhseRcptHeader."BET FN Destination Type"::Location:
                    if Location_LT.Get(CopyStr(WhseRcptHeader."BET FN Destination No", 1, MaxStrLen(Location_LT.Code))) then
                        WhseRcptHeader."BET FN Destination Name" := Location_LT.Name;
            end;
        end;
    end;
}


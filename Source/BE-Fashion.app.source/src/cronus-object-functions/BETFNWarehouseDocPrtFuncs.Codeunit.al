/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079450 "BET FN Warehouse Doc Prt Funcs"
{


    procedure PrintRcptHeader_FN(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var IsHandled_P: Boolean)
    begin
        // beterna CLI 10.05.19
        WarehouseReceiptHeader_PT.SetRange("No.", WarehouseReceiptHeader_PT."No.");
        Report.Run(Report::"BET FN Warehouse Receipt FN", true, false, WarehouseReceiptHeader_PT);
        IsHandled_P := true;
    end;

    procedure PrintPostedRcptHeader_FN(var PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; var IsHandled_P: Boolean)
    begin
        // beterna CLI 10.05.19
        PostedWhseReceiptHeader_PT.SetRange("No.", PostedWhseReceiptHeader_PT."No.");
        Report.Run(Report::"BET FN Warehouse Pstd Rcpt FN", true, false, PostedWhseReceiptHeader_PT);
        IsHandled_P := true;
    end;

    procedure PrintPostedShptHeader_FN(var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var IsHandled_P: Boolean)
    begin
        // beterna CLI 10.05.19
        PostedWhseShipmentHeader_PT.SetRange("No.", PostedWhseShipmentHeader_PT."No.");
        Report.Run(Report::"BET FN Warehouse Pstd Shpt FN", true, false, PostedWhseShipmentHeader_PT);
        IsHandled_P := true;
    end;
}


/// <summary>
/// Runner Codeunit for scan check control scan.
/// Uses OnRun() trigger to enable error handling without TryFunction.
/// 
/// Modules: [scancheck]
/// </summary>
codeunit 5079290 "BET FN Scan Check Runner"
{
    Access = Public;

    var
        ScanCheckHeader_G: Record "BET FN Scan Check Header";
        Barcode_G: Code[20];
        Cancel_G: Boolean;
        Qty_G: Decimal;
        LineNo_G: Integer;

    trigger OnRun()
    var
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
    begin
        LineNo_G := BETFNScanCheckMgt.ControlScan(Barcode_G, Cancel_G, Qty_G, ScanCheckHeader_G);
    end;

    /// <summary>
    /// Sets the parameters for the scan check control scan.
    /// </summary>
    /// <param name="Barcode">Barcode to scan</param>
    /// <param name="Cancel">Cancel flag</param>
    /// <param name="Qty">Quantity</param>
    /// <param name="ScanCheckHeader">Scan Check Header record</param>
    procedure SetParameters(Barcode: Code[20]; Cancel: Boolean; Qty: Decimal; var ScanCheckHeader: Record "BET FN Scan Check Header")
    begin
        Barcode_G := Barcode;
        Cancel_G := Cancel;
        Qty_G := Qty;
        ScanCheckHeader_G := ScanCheckHeader;
    end;

    /// <summary>
    /// Gets the line number result from ControlScan.
    /// </summary>
    /// <returns>Line number</returns>
    procedure GetLineNo(): Integer
    begin
        exit(LineNo_G);
    end;
}

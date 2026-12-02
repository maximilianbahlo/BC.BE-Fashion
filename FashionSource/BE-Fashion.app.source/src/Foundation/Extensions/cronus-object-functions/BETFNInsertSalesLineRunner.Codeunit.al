/// <summary>
/// Runner Codeunit for inserting sales lines from barcode scan.
/// Uses OnRun() trigger to enable error handling without TryFunction.
/// 
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079249 "BET FN Insert SalesLine Runner"
{
    Access = Public;

    var
        SalesHeader_G: Record "Sales Header";
        TempSalesScanBuffer: Record "BET FN Scan Document Buffer";
        Barcode_G: Code[20];
        Cancel_G: Boolean;
        OpenMatrix_G: Boolean;
        UseSalesScanBuffer: Boolean;

    trigger OnRun()
    var
        SalesLine: Record "Sales Line";
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
    begin
        if UseSalesScanBuffer then begin
            BETFNBarcodeScanMgt.ProcessSalesScan(SalesHeader_G, TempSalesScanBuffer, SalesLine);
            exit;
        end;

        BETFNBarcodeScanMgt.SetOpenMatrix(OpenMatrix_G);
        BETFNBarcodeScanMgt.InsertSalesLineFromScanfield(Barcode_G, SalesHeader_G, Cancel_G, '');
    end;

    /// <summary>
    /// Sets the parameters for the sales line insertion.
    /// </summary>
    /// <param name="Barcode">Barcode to scan</param>
    /// <param name="SalesHeader">Sales Header record</param>
    /// <param name="Cancel">Cancel flag</param>
    /// <param name="OpenMatrix">Open matrix flag</param>
    procedure SetParameters(Barcode: Code[20]; var SalesHeader: Record "Sales Header"; Cancel: Boolean; OpenMatrix: Boolean)
    begin
        UseSalesScanBuffer := false;
        Barcode_G := Barcode;
        SalesHeader_G := SalesHeader;
        Cancel_G := Cancel;
        OpenMatrix_G := OpenMatrix;
    end;

    internal procedure SetSalesScanParameters(SalesHeader: Record "Sales Header"; SalesScanBuffer: Record "BET FN Scan Document Buffer")
    begin
        SalesHeader_G := SalesHeader;
        TempSalesScanBuffer := SalesScanBuffer;
        UseSalesScanBuffer := true;
    end;

    internal procedure GetSalesScanResult(var SalesScanBuffer: Record "BET FN Scan Document Buffer")
    begin
        SalesScanBuffer := TempSalesScanBuffer;
    end;
}

/// <summary>
/// Runner Codeunit for inserting transfer lines from barcode scan.
/// Uses OnRun() trigger to enable error handling without TryFunction.
/// 
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079289 "BET FN Insert TransLine Runner"
{
    Access = Public;

    var
        TransferHeader_G: Record "Transfer Header";
        TransferLine_G: Record "Transfer Line";
        Barcode_G: Code[20];
        Cancel_G: Boolean;

    trigger OnRun()
    var
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
    begin
        BETFNBarcodeScanMgt.InsertTransLineFromScanfield(Barcode_G, TransferHeader_G, Cancel_G, TransferLine_G);
    end;

    /// <summary>
    /// Sets the parameters for the transfer line insertion.
    /// </summary>
    /// <param name="Barcode">Barcode to scan</param>
    /// <param name="TransferHeader">Transfer Header record</param>
    /// <param name="Cancel">Cancel flag</param>
    procedure SetParameters(Barcode: Code[20]; var TransferHeader: Record "Transfer Header"; Cancel: Boolean)
    begin
        Clear(TransferLine_G);
        Barcode_G := Barcode;
        TransferHeader_G := TransferHeader;
        Cancel_G := Cancel;
    end;

    /// <summary>Returns the line affected by the last successful run.</summary>
    /// <param name="TransferLine">The affected transfer line.</param>
    internal procedure GetScannedLine(var TransferLine: Record "Transfer Line")
    begin
        TransferLine := TransferLine_G;
    end;
}

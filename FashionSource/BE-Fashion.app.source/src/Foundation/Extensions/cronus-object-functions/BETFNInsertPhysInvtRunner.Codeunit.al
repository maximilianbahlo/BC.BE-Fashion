/// <summary>
/// Runner Codeunit for inserting physical inventory recording lines from barcode scan.
/// Uses OnRun() trigger to enable error handling without TryFunction.
/// 
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079272 "BET FN Insert PhysInvt Runner"
{
    Access = Public;

    var
        PhysInvtRecordHeader_G: Record "Phys. Invt. Record Header";
        Barcode_G: Code[20];
        Cancel_G: Boolean;
        ReturnReason_G: Code[10];
        Factor_G: Integer;

    trigger OnRun()
    var
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
    begin
        BETFNBarcodeScanMgt.InsertEANFromBarcodeToINVRecording(Barcode_G, PhysInvtRecordHeader_G, Cancel_G, ReturnReason_G, Factor_G);
    end;

    /// <summary>
    /// Sets the parameters for the physical inventory recording line insertion.
    /// </summary>
    /// <param name="Barcode">Barcode to scan</param>
    /// <param name="PhysInvtRecordHeader">Physical Inventory Record Header</param>
    /// <param name="Cancel">Cancel flag</param>
    /// <param name="ReturnReason">Return reason code</param>
    /// <param name="Factor">Scan factor</param>
    procedure SetParameters(Barcode: Code[20]; var PhysInvtRecordHeader: Record "Phys. Invt. Record Header"; Cancel: Boolean; ReturnReason: Code[10]; Factor: Integer)
    begin
        Barcode_G := Barcode;
        PhysInvtRecordHeader_G := PhysInvtRecordHeader;
        Cancel_G := Cancel;
        ReturnReason_G := ReturnReason;
        Factor_G := Factor;
    end;
}

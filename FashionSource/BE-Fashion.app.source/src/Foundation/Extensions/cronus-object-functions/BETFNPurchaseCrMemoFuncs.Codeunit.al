/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138689 "BET FN Purchase Cr Memo Funcs"
{
    Access = Public;

    /// <summary>
    /// GetReturnShipmentHeaders.
    /// </summary>
    /// <param name="PurchCrMemoHeader_PT">Record "Purchase Header".</param>
    [Obsolete('AB#51015 Pending removal - Only used by obsoleted action "BET FN Get Purchase Ret Shpts", replaced by standard functionality. will be removed in [32.0]', '30.0')]

    procedure GetReturnShipmentHeaders(PurchCrMemoHeader_PT: Record "Purchase Header")
    var
#pragma warning disable AL0432
        GetPurchReturnShipments_LP: Page "BET FN Get Purchase Ret Shpts";
#pragma warning restore AL0432
    begin
        // Übernommen aus PAG98
        PurchCrMemoHeader_PT.TestField("Document Type", PurchCrMemoHeader_PT."Document Type"::"Credit Memo");
        PurchCrMemoHeader_PT.TestField("Buy-from Vendor No.");

        Clear(GetPurchReturnShipments_LP);
        GetPurchReturnShipments_LP.FillTempRecord(PurchCrMemoHeader_PT);
        GetPurchReturnShipments_LP.LookupMode(true);
        GetPurchReturnShipments_LP.Editable(true);
        GetPurchReturnShipments_LP.Run();
    end;
}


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
    procedure GetReturnShipmentHeaders(PurchCrMemoHeader_PT: Record "Purchase Header")
    var
        GetPurchReturnShipments_LP: Page "BET FN Get Purchase Ret Shpts";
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

    /// <summary>
    /// SetVendorItemNoToUppercase.
    /// </summary>
    /// <param name="PurchCrMemoLine_PT">VAR Record "Purch. Cr. Memo Line".</param>
    /// <param name="xPurchCrMemoLine_PT">VAR Record "Purch. Cr. Memo Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    [Obsolete('#30470', '23.4')]
    procedure SetVendorItemNoToUppercase(var PurchCrMemoLine_PT: Record "Purch. Cr. Memo Line"; var xPurchCrMemoLine_PT: Record "Purch. Cr. Memo Line"; CurrFieldNo_P: Integer)
    begin
        // Übernommen aus TAB125
        PurchCrMemoLine_PT."Vendor Item No." := UpperCase(PurchCrMemoLine_PT."Vendor Item No.");
    end;
}


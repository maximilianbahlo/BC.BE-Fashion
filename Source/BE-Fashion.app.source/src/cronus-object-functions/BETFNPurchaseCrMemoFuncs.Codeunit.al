/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138689 "BET FN Purchase Cr Memo Funcs"
{
    // beterna KWE 25.07.2019 - angelegt
    // beterna KWE 16.08.2019 -  Fkt. "OnAfterValidateVendorItemNo_FN" angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetReturnShipmentHeaders(PurchCrMemoHeader_PT: Record "Purchase Header")
    var
        GetPurchReturnShipments_LP: Page "BET FN Get Purchase Ret Shpts";
    begin
        // beterna KWE 25.07.2019
        // Übernommen aus PAG98
        // Fashion BEDAV USC 28.01.2015
        PurchCrMemoHeader_PT.TestField("Document Type", PurchCrMemoHeader_PT."Document Type"::"Credit Memo");
        PurchCrMemoHeader_PT.TestField("Buy-from Vendor No.");

        Clear(GetPurchReturnShipments_LP);
        GetPurchReturnShipments_LP.FillTempRecord(PurchCrMemoHeader_PT);
        GetPurchReturnShipments_LP.LookupMode(true);
        GetPurchReturnShipments_LP.Editable(true);
        GetPurchReturnShipments_LP.Run();
    end;

    [Scope('OnPrem')]
    procedure SetVendorItemNoToUppercase(var PurchCrMemoLine_PT: Record "Purch. Cr. Memo Line"; var xPurchCrMemoLine_PT: Record "Purch. Cr. Memo Line"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 16.08.2019
        // Übernommen aus TAB125
        PurchCrMemoLine_PT."Vendor Item No." := UpperCase(PurchCrMemoLine_PT."Vendor Item No.");
    end;
}


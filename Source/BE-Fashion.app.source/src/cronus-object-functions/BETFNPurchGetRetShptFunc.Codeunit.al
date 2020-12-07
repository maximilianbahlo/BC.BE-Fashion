/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138684 "BET FN Purch Get Ret Shpt Func"
{
    // beterna SKe 18.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetFNFilters(var ReturnShptLine_PT: Record "Return Shipment Line"; PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 18.07.2019
        // FN-Währungsfeld filtern
        // Ursprünglich aus COD6648 "Purch.-Get Return Shipments"
        ReturnShptLine_PT.SetRange("Currency Code"); // Cronus Filter zurücksetzen
        ReturnShptLine_PT.SetRange("BET FN Currency Code Normal", PurchaseHeader_PT."Currency Code");
    end;
}


/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138675 "Sales-Get Ret. Rec. Functions"
{
    // beterna SKe 18.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetFNFilters(var ReturnReceiptLine_PT: Record "Return Receipt Line"; SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 18.07.2019
        // FN-Währungsfeld filtern
        // Ursprünglich aus COD6638 "Sales-Get Ret. Rec. Functions"
        ReturnReceiptLine_PT.SetRange("Currency Code"); // Cronus Filter zurücksetzen
        ReturnReceiptLine_PT.SetRange("Currency Code Normal", SalesHeader_PT."Currency Code");
    end;
}


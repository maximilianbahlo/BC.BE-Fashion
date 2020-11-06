/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232577 "Stockkeeping Unit Functions"
{
    // beterna KWE 19.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetVendorItemNoToUppercase(var StockkeepingUnit_PT: Record "Stockkeeping Unit"; var xStockkeepingUnit_PT: Record "Stockkeeping Unit"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 19.08.2019
        // Übernommen aus TAB5700 Vendor Item No. - OnValidate().
        StockkeepingUnit_PT."Vendor Item No." := UpperCase(StockkeepingUnit_PT."Vendor Item No.");
    end;
}


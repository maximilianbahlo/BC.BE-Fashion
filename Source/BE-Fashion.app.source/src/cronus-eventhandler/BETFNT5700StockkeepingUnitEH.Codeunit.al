/// <summary>
/// Codeunit contains event subscribers for table 5700 "Stockkeeping Unit".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232647 "BET FN T5700StockkeepingUnitEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Stockkeeping Unit", "OnAfterValidateEvent", 'Vendor Item No.', false, false)]
    local procedure OnAfterValidateVendorItemNo(var Rec: Record "Stockkeeping Unit"; var xRec: Record "Stockkeeping Unit"; CurrFieldNo: Integer)
    var
        StockkeepingUnitFunctions_LC: Codeunit "BET FN SK Unit Functions";
    begin
        // [cronus-object-functions]
        StockkeepingUnitFunctions_LC.SetVendorItemNoToUppercase(Rec, xRec, CurrFieldNo);
    end;
}


codeunit 5232647 T_5700_StockkeepingUnit_EH
{
    // beterna KWE 19.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Stockkeeping Unit", 'OnAfterValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnAfterValidateVendorItemNo(var Rec: Record "Stockkeeping Unit"; var xRec: Record "Stockkeeping Unit"; CurrFieldNo: Integer)
    var
        StockkeepingUnitFunctions_LC: Codeunit "Stockkeeping Unit Functions";
    begin
        // beterna KWE 19.08.2019
        StockkeepingUnitFunctions_LC.OnAfterValidateVendorItemNo_FN(Rec, xRec, CurrFieldNo);
    end;
}


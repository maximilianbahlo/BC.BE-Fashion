codeunit 5232607 T_5908_WarrantyLedgerEntry_EH
{
    // beterna CLI 16.08.19 Objekt angelegt, FN-Code aus TAB5908 "Warranty Ledger Entry" in COD5232559 "Warranty Ledger Entry Function" ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warranty Ledger Entry", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo_FN(var Rec: Record "Warranty Ledger Entry"; var xRec: Record "Warranty Ledger Entry"; CurrFieldNo: Integer)
    var
        WarrantyLedgerEntryFunction_LC: Codeunit "Warranty Ledger Entry Function";
    begin
        // beterna CLI 16.08.19
        WarrantyLedgerEntryFunction_LC.OnBeforeValidateVendorItemNo_FN(Rec);
    end;
}


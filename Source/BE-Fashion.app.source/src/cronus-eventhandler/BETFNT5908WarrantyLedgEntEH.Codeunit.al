/// <summary>
/// Codeunit contains event subscribers for table 5908 "Warranty Ledger Entry".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232607 "BET FN T5908WarrantyLedgEntEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Warranty Ledger Entry", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo_FN(var Rec: Record "Warranty Ledger Entry"; var xRec: Record "Warranty Ledger Entry"; CurrFieldNo: Integer)
    var
        WarrantyLedgerEntryFunction_LC: Codeunit "BET FN Warranty Ledg Ent Func";
    begin
        // [cronus-object-functions]
        WarrantyLedgerEntryFunction_LC.SetVendorItemNoToUppercase(Rec);
    end;
}


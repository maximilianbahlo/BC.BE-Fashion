/// <summary>
/// Codeunit contains event subscribers for table 5908 "Warranty Ledger Entry".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232607 T_5908_WarrantyLedgerEntry_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Warranty Ledger Entry", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo_FN(var Rec: Record "Warranty Ledger Entry"; var xRec: Record "Warranty Ledger Entry"; CurrFieldNo: Integer)
    var
        WarrantyLedgerEntryFunction_LC: Codeunit "Warranty Ledger Entry Function";
    begin
        // [cronus-object-functions]
        WarrantyLedgerEntryFunction_LC.SetVendorItemNoToUppercase(Rec);
    end;
}


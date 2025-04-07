/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232559 "BET FN Warranty Ledg Ent Func"
{
    Access = Public;

    /// <summary>
    /// SetVendorItemNoToUppercase.
    /// </summary>
    /// <param name="WarrantyLedgerEntry_PT">VAR Record "Warranty Ledger Entry".</param>
    [Obsolete('#30470', '23.4')]
    procedure SetVendorItemNoToUppercase(var WarrantyLedgerEntry_PT: Record "Warranty Ledger Entry")
    begin
        WarrantyLedgerEntry_PT."Vendor Item No." := UpperCase(WarrantyLedgerEntry_PT."Vendor Item No.");
    end;
}


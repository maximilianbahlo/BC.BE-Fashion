/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232559 "Warranty Ledger Entry Function"
{
    // beterna CLI 16.08.19 Objekt angelegt, FN-Code aus TAB5908 "Warranty Ledger Entry" ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetVendorItemNoToUppercase(var WarrantyLedgerEntry_PT: Record "Warranty Ledger Entry")
    begin
        // beterna CLI 16.08.19 aus TAB5908 "Warranty Ledger Entry" Fkt. "Vendor Item No. - OnValidate"
        WarrantyLedgerEntry_PT."Vendor Item No." := UpperCase(WarrantyLedgerEntry_PT."Vendor Item No.");
    end;
}


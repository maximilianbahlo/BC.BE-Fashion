/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232552 "BET FN Purchase Inv Line Funcs"
{
    // beterna KWE 15.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetVendorItemNoToUppercase(var PurchInvLine_PT: Record "Purch. Inv. Line"; var xPurchInvLine_PT: Record "Purch. Inv. Line"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB123
        PurchInvLine_PT."Vendor Item No." := UpperCase(PurchInvLine_PT."Vendor Item No.");
    end;
}


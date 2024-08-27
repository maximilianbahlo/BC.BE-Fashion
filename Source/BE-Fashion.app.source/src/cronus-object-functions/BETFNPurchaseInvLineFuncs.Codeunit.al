/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232552 "BET FN Purchase Inv Line Funcs"
{

    /// <summary>
    /// SetVendorItemNoToUppercase.
    /// </summary>
    /// <param name="PurchInvLine_PT">VAR Record "Purch. Inv. Line".</param>
    /// <param name="xPurchInvLine_PT">VAR Record "Purch. Inv. Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    [Obsolete('#30470', '23.4')]
    procedure SetVendorItemNoToUppercase(var PurchInvLine_PT: Record "Purch. Inv. Line"; var xPurchInvLine_PT: Record "Purch. Inv. Line"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB123
        PurchInvLine_PT."Vendor Item No." := UpperCase(PurchInvLine_PT."Vendor Item No.");
    end;
}


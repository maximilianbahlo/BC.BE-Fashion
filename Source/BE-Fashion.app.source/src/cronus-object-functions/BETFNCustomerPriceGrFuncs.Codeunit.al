/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232544 "BET FN Customer Price Gr Funcs"
{


    /// <summary>
    /// CheckIfDeletionIsAllowed.
    /// </summary>
    /// <param name="CustomerPriceGroup_PT">VAR Record "Customer Price Group".</param>
    procedure CheckIfDeletionIsAllowed(var CustomerPriceGroup_PT: Record "Customer Price Group")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 07.08.2019
        // Check if deletion is allowed
        RecRefToCheck_LTR.GetTable(CustomerPriceGroup_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}


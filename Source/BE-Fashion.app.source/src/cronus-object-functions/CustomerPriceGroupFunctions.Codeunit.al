/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232544 "Customer Price Group Functions"
{
    // beterna KWE 07.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckIfDeletionIsAllowed(var CustomerPriceGroup_PT: Record "Customer Price Group")
    var
        FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 07.08.2019
        // Check if deletion is allowed
        RecRefToCheck_LTR.GetTable(CustomerPriceGroup_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}


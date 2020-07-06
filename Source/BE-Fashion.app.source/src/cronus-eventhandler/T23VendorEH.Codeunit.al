codeunit 5407810 T_23_Vendor_EH
{
    // beterna KWE 15.08.2019 - Fkt. "OnBeforeDelete" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterValidateEvent', 'Vendor Type', false, false)]
    local procedure OnAfterValidateVendorType_FN(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        VendorTypeMgt_LC.OnAfterValidateVendorType(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterValidateEvent', 'Factory Certified', false, false)]
    local procedure OnAfterValidateFactoryCertified_FN(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "Vendor Type Mgt.";
    begin
        VendorTypeMgt_LC.OnAfterValidateFactoryCertified(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete_FN(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        VendorFunctions_LC: Codeunit "Vendor Functions";
    begin
        // beterna KWE 15.08.2019
        // Check Delete
        If RunTrigger then
            VendorFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete_FN(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        VendorFunctions_LC: Codeunit "Vendor Functions";
    begin
        // beterna KWE 15.08.2019
        // Delete assigned data
        If RunTrigger then
            VendorFunctions_LC.OnAfterDelete_FN(Rec);
    end;
}


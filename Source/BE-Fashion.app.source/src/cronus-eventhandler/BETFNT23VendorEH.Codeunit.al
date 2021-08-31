/// <summary>
/// Codeunit contains event subscribers for table 23 "Vendor".
/// Modules: [vendor-type] [cronus-object-functions]
/// </summary>
codeunit 5407810 "BET FN T23VendorEH"
{

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterValidateEvent', 'BET FN Vendor Type', false, false)]
    local procedure OnAfterValidateVendorType_FN(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "BET FN Vendor Type Mgt";
    begin
        // [vendor-type] Check if change of vendor type is allowed.
        VendorTypeMgt_LC.CheckIfChangeOfVendorTypeIsAllowed(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterValidateEvent', 'BET FN Factory Certified', false, false)]
    local procedure OnAfterValidateFactoryCertified_FN(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    var
        VendorTypeMgt_LC: Codeunit "BET FN Vendor Type Mgt";
    begin
        // [vendor-type] Set "Factory Certified" on assigned factories.
        VendorTypeMgt_LC.SetFactoryCertified(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete_FN(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        VendorFunctions_LC: Codeunit "BET FN Vendor Functions";
    begin
        // [cronus-object-functions] Check if deletion of vendor is allowed.
        If RunTrigger then
            VendorFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete_FN(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        VendorFunctions_LC: Codeunit "BET FN Vendor Functions";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [cronus-object-functions] Delete assigned vendor oversizes.
            VendorFunctions_LC.DeleteAssignedOverSizes(Rec);

            // [cronus-object-functions] Delete assigned supplier conditions.
            VendorFunctions_LC.DeleteAssignedConditions(Rec);

            // [cronus-object-functions] Delete assigned brands.
            VendorFunctions_LC.DeleteAssignedBrands(Rec);

            // [cronus-object-functions] Delete assigned vendor colours.
            VendorFunctions_LC.DeleteAssignedVendorColours(Rec);

            // [cronus-object-functions] Delete assigned gratifications.
            VendorFunctions_LC.DeleteAssignedGratifications(Rec);

            // [cronus-object-functions] Delete assigned item categories.
            VendorFunctions_LC.DeleteAssignedItemCatVendor(Rec);
        end;
    end;
}


/// <summary>
/// Codeunit contains event subscribers for table 23 "Vendor".
/// Modules: [vendor-type] [cronus-object-functions]
/// </summary>
codeunit 5407810 "BET FN T23VendorEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.
    // SKe 01.09.2021 - #14891 removed OnAfterValidateFactoryCertified_FN(), OnAfterValidateVendorType_FN().

    [EventSubscriber(ObjectType::Table, Database::Vendor, OnBeforeDeleteEvent, '', false, false)]
    local procedure Vendor_OnBeforeDeleteEvent(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        VendorFunctions_LC: Codeunit "BET FN Vendor Functions";
    begin
        // [cronus-object-functions] Check if deletion of vendor is allowed.
        if RunTrigger then
            VendorFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, OnAfterDeleteEvent, '', false, false)]
    local procedure Vendor_OnAfterDeleteEvent(var Rec: Record Vendor; RunTrigger: Boolean)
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


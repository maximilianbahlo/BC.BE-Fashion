/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232550 "BET FN Vendor Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Brands Assigned" = rd,
                      tabledata "BET FN Gratification" = rd,
                      tabledata "BET FN Item Category Vendor" = rd,
                      tabledata "BET FN Supplier Condition" = rd,
                      tabledata "BET FN Vendor Colour" = rd,
                      tabledata "BET FN Vendor Oversizes" = rd;

    /// <summary>
    /// Check if deletion of the vendor is allowe.
    /// </summary>
    /// <param name="Vendor_PT">Specifies the vendor that will be checked.</param>
    procedure CheckIfDeletionIsAllowed(var Vendor_PT: Record Vendor)
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // Übernommen aus TAB23 OnDelete().
        RecRefToCheck_LTR.GetTable(Vendor_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);

    end;

    /// <summary>
    /// Delete assigned vendor oversizes.
    /// </summary>
    /// <param name="Vendor_PT">Specifies the vendor for whom the associated data is to be deleted.</param>
    procedure DeleteAssignedOverSizes(var Vendor_PT: Record Vendor)
    var
        OverSize_LT: Record "BET FN Vendor Oversizes";
    begin
        OverSize_LT.Reset();
        OverSize_LT.SetRange("Vendor No.", Vendor_PT."No.");
        OverSize_LT.DeleteAll();
    end;

    /// <summary>
    /// Delete assigned supplier conditions.
    /// </summary>
    /// <param name="Vendor_PT">Specifies the vendor for whom the associated data is to be deleted.</param>
    procedure DeleteAssignedConditions(var Vendor_PT: Record Vendor)
    var
        Condition_LT: Record "BET FN Supplier Condition";
    begin
        Condition_LT.Reset();
        Condition_LT.SetRange(Type, Condition_LT.Type::Vendor);
        Condition_LT.SetRange("Source No.", Vendor_PT."No.");
        Condition_LT.DeleteAll();

    end;

    /// <summary>
    /// Delete assigned brands.
    /// </summary>
    /// <param name="Vendor_PT">Specifies the vendor for whom the associated data is to be deleted.</param>
    procedure DeleteAssignedBrands(var Vendor_PT: Record Vendor)
    var
        BrandsAssig_LT: Record "BET FN Brands Assigned";
    begin
        BrandsAssig_LT.Reset();
        BrandsAssig_LT.SetRange("Vendor No.", Vendor_PT."No.");
        BrandsAssig_LT.DeleteAll(true);
    end;

    /// <summary>
    /// Delete assigned vendor colours.
    /// </summary>
    /// <param name="Vendor_PT">Specifies the vendor for whom the associated data is to be deleted.</param>
    procedure DeleteAssignedVendorColours(var Vendor_PT: Record Vendor)
    var
        VendorColours_LT: Record "BET FN Vendor Colour";
    begin
        VendorColours_LT.Reset();
        VendorColours_LT.SetRange("Vendor No.", Vendor_PT."No.");
        VendorColours_LT.DeleteAll();
    end;

    /// <summary>
    /// Delete assigned gratifications.
    /// </summary>
    /// <param name="Vendor_PT">Specifies the vendor for whom the associated data is to be deleted.</param>
    procedure DeleteAssignedGratifications(var Vendor_PT: Record Vendor)
    var
        Gratific_LT: Record "BET FN Gratification";
    begin
        Gratific_LT.Reset();
        Gratific_LT.SetRange(Type, Gratific_LT.Type::Vendor);
        Gratific_LT.SetRange("No.", Vendor_PT."No.");
        Gratific_LT.DeleteAll(true);
    end;

    /// <summary>
    /// Delete assigned item categories.
    /// </summary>
    /// <param name="Vendor_PT">Specifies the vendor for whom the associated data is to be deleted.</param>
    procedure DeleteAssignedItemCatVendor(var Vendor_PT: Record Vendor)
    var
        ItemCatVendor_LT: Record "BET FN Item Category Vendor";
    begin
        ItemCatVendor_LT.Reset();
        ItemCatVendor_LT.SetRange("Vendor No.", Vendor_PT."No.");
        ItemCatVendor_LT.DeleteAll();
    end;

}


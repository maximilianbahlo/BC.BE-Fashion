codeunit 5232550 "Vendor Functions"
{
    // beterna KWE 15.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckIfDeletionIsAllowed(var Vendor_PT: Record Vendor)
    var
        FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB23 OnDelete().

        with Vendor_PT do begin
            RecRefToCheck_LTR.GetTable(Vendor_PT);
            FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterDelete_FN(var Vendor_PT: Record Vendor)
    var
        OverSize_LT: Record "Vendor Oversizes";
        Condition_LT: Record "Supplier Condition";
        BrandsAssig_LT: Record "Brands Assigned";
        Gratific_LT: Record Gratification;
        ItemCatVendor_LT: Record "Item Category Vendor";
        VendorColours_LT: Record "Vendor Colour";
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB23 OnDelete().
        // Delete assigned data
        with Vendor_PT do begin
            OverSize_LT.Reset();
            OverSize_LT.SetRange("Vendor No.", "No.");
            OverSize_LT.DeleteAll();

            Condition_LT.Reset();
            Condition_LT.SetRange(Type, Condition_LT.Type::Vendor);
            Condition_LT.SetRange("Source No.", "No.");
            Condition_LT.DeleteAll();

            BrandsAssig_LT.Reset();
            BrandsAssig_LT.SetRange("Vendor No.", "No.");
            BrandsAssig_LT.DeleteAll(true);

            VendorColours_LT.Reset();
            VendorColours_LT.SetRange("Vendor No.", "No.");
            VendorColours_LT.DeleteAll();

            Gratific_LT.Reset();
            Gratific_LT.SetRange(Type, Gratific_LT.Type::Vendor);
            Gratific_LT.SetRange("No.", "No.");
            Gratific_LT.DeleteAll(true);

            ItemCatVendor_LT.Reset();
            ItemCatVendor_LT.SetRange("Vendor No.", "No.");
            ItemCatVendor_LT.DeleteAll();
        end;
    end;
}


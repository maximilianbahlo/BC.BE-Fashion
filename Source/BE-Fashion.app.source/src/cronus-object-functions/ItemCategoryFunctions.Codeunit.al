codeunit 5079411 "Item Category Functions"
{
    // beterna CLI 02.11.18 Object created
    // beterna KWE 19.08.2019 - "OnBeforeRename_FN", "OnBeforeDelete_FN", "OnAfterDelete_FN" aus TAB5722 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure DeleteFashionDefaultDimFromItemCategory(var ItemCategory_PT: Record "Item Category")
    var
        FashionDefaultDimension_LT: Record "Fashion Default Dimension";
    begin
        FashionDefaultDimension_LT.Reset();
        FashionDefaultDimension_LT.SetRange("Table ID", Database::"Item Category");
        FashionDefaultDimension_LT.SetRange("No.", ItemCategory_PT.Code);
        if not FashionDefaultDimension_LT.IsEmpty() then
            FashionDefaultDimension_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure OnBeforeRename_FN(var ItemCategory_PT: Record "Item Category"; var xItemCategory_PT: Record "Item Category")
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        // beterna KWE 19.08.2019
        // Übernommen aus TAB5722 OnRename().
        Error(RenameNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure CheckIfDeletionIsAllowed(var ItemCategory_PT: Record "Item Category")
    var
        FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 19.08.2019
        // Übernommen aus TAB5722 OnDelete().
        with ItemCategory_PT do begin
            RecRefToCheck_LTR.GetTable(ItemCategory_PT);
            FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterDelete_FN(var ItemCategory_PT: Record "Item Category")
    var
        ItemCatSizeRun_LT: Record "Item Category Size Run";
        ItemCatVendor_LT: Record "Item Category Vendor";
        ItemCatDim_LT: Record "Default Dimension";
        NOSCorrectionFactor_LT: Record "NOS Correction Factor";
    begin
        // beterna KWE 19.08.2019
        // Übernommen aus TAB5722 OnDelete().
        with ItemCategory_PT do begin
            ItemCatSizeRun_LT.Reset();
            ItemCatSizeRun_LT.SetRange("Item Category Code", Code);
            ItemCatSizeRun_LT.DeleteAll();

            ItemCatVendor_LT.Reset();
            ItemCatVendor_LT.SetRange("Item Category Code", Code);
            ItemCatVendor_LT.DeleteAll();

            ItemCatDim_LT.Reset();
            ItemCatDim_LT.SetRange("Table ID", 5722);
            ItemCatDim_LT.SetRange("No.", Code);
            ItemCatDim_LT.DeleteAll();

            // Fashion NOS...
            NOSCorrectionFactor_LT.Reset();
            NOSCorrectionFactor_LT.SetRange("Item Category Code", Code);
            NOSCorrectionFactor_LT.DeleteAll();
            // ...Fashion NOS
        end;
    end;
}


/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079411 "BET FN Item Category Functions"
{
    // beterna CLI 02.11.18 Object created
    // beterna KWE 19.08.2019 - "OnBeforeRename_FN", "OnBeforeDelete_FN", "OnAfterDelete_FN" aus TAB5722 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure DeleteFashionDefaultDimFromItemCategory(var ItemCategory_PT: Record "Item Category")
    var
        FashionDefaultDimension_LT: Record "BET FN Fashion Default Dim";
    begin
        FashionDefaultDimension_LT.Reset();
        FashionDefaultDimension_LT.SetRange("Table ID", Database::"Item Category");
        FashionDefaultDimension_LT.SetRange("No.", ItemCategory_PT.Code);
        if not FashionDefaultDimension_LT.IsEmpty() then
            FashionDefaultDimension_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure ForbidRename(var ItemCategory_PT: Record "Item Category"; var xItemCategory_PT: Record "Item Category")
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
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 19.08.2019
        // Übernommen aus TAB5722 OnDelete().
        RecRefToCheck_LTR.GetTable(ItemCategory_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);

    end;

    [Scope('OnPrem')]
    procedure DeleteAssignedData(var ItemCategory_PT: Record "Item Category")
    var
        ItemCatSizeRun_LT: Record "BET FN Item Category Size Run";
        ItemCatVendor_LT: Record "BET FN Item Category Vendor";
        ItemCatDim_LT: Record "Default Dimension";
    begin
        // beterna KWE 19.08.2019
        // Übernommen aus TAB5722 OnDelete().
        ItemCatSizeRun_LT.Reset();
        ItemCatSizeRun_LT.SetRange("Item Category Code", ItemCategory_PT.Code);
        if not ItemCatSizeRun_LT.IsEmpty() then
            ItemCatSizeRun_LT.DeleteAll();

        ItemCatVendor_LT.Reset();
        ItemCatVendor_LT.SetRange("Item Category Code", ItemCategory_PT.Code);
        if not ItemCatVendor_LT.IsEmpty() then
            ItemCatVendor_LT.DeleteAll();

        ItemCatDim_LT.Reset();
        ItemCatDim_LT.SetRange("Table ID", 5722);
        ItemCatDim_LT.SetRange("No.", ItemCategory_PT.Code);
        if not ItemCatDim_LT.IsEmpty() then
            ItemCatDim_LT.DeleteAll();
    end;
}


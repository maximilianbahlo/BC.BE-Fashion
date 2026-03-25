/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079411 "BET FN Item Category Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Default Dim" = rd,
                      tabledata "BET FN Item Category Size Run" = rd,
                      tabledata "BET FN Item Category Vendor" = rd,
                      tabledata "Default Dimension" = rd;

    /// <summary>
    /// DeleteFashionDefaultDimFromItemCategory.
    /// </summary>
    /// <param name="ItemCategory_PT">VAR Record "Item Category".</param>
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

    /// <summary>
    /// ForbidRename.
    /// </summary>
    /// <param name="ItemCategory_PT">VAR Record "Item Category".</param>
    /// <param name="xItemCategory_PT">VAR Record "Item Category".</param>
    procedure ForbidRename(var ItemCategory_PT: Record "Item Category"; var xItemCategory_PT: Record "Item Category")
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        // Übernommen aus TAB5722 OnRename().
        Error(RenameNotAllowedErr);
    end;

    /// <summary>
    /// CheckIfDeletionIsAllowed.
    /// </summary>
    /// <param name="ItemCategory_PT">VAR Record "Item Category".</param>
    procedure CheckIfDeletionIsAllowed(var ItemCategory_PT: Record "Item Category")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // Übernommen aus TAB5722 OnDelete().
        RecRefToCheck_LTR.GetTable(ItemCategory_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);

    end;

    /// <summary>
    /// DeleteAssignedData.
    /// </summary>
    /// <param name="ItemCategory_PT">VAR Record "Item Category".</param>
    procedure DeleteAssignedData(var ItemCategory_PT: Record "Item Category")
    var
        ItemCatSizeRun_LT: Record "BET FN Item Category Size Run";
        ItemCatVendor_LT: Record "BET FN Item Category Vendor";
        ItemCatDim_LT: Record "Default Dimension";
    begin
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

    procedure ValidateDefaultIdentNosType_FN(var ItemCategory_PT: Record "Item Category")
    var
        FashSetup_LT: Record "BET FN Fashion Setup";
    begin
        if ItemCategory_PT."BET FN Def Ident Nos Type Enum" = ItemCategory_PT."BET FN Def Ident Nos Type Enum"::"Single Ident" then begin
            FashSetup_LT.Get();
            FashSetup_LT.TestField("Single Ident Allowed");
        end;
    end;

    procedure ValidateRoundedPricesCode_FN(var ItemCategory_PT: Record "Item Category")
    var
        RoundedPricesHeader_LT: Record "BET FN Rounded Prices Header";
    begin
        RoundedPricesHeader_LT.Get(ItemCategory_PT."BET FN Rounded Prices Code");
        RoundedPricesHeader_LT.TestField("Currency Code", '');
    end;

    procedure ValidateDivision_FN(var ItemCategory_PT: Record "Item Category")
    var
        MainWaregroup_LT: Record "BET FN Main Waregroup";
    begin
        if ItemCategory_PT."BET FN Division" <> '' then
            if MainWaregroup_LT.Get(ItemCategory_PT."BET FN Main Waregroup") then
                if MainWaregroup_LT.Division <> ItemCategory_PT."BET FN Division" then
                    ItemCategory_PT."BET FN Main Waregroup" := '';
    end;

    procedure UpdateDivisionFromMainWaregroup_FN(var ItemCategory_PT: Record "Item Category")
    var
        MainWaregroup_LT: Record "BET FN Main Waregroup";
    begin
        if ItemCategory_PT."BET FN Main Waregroup" <> '' then
            if MainWaregroup_LT.Get(ItemCategory_PT."BET FN Main Waregroup") then
                ItemCategory_PT."BET FN Division" := MainWaregroup_LT.Division;
    end;
}


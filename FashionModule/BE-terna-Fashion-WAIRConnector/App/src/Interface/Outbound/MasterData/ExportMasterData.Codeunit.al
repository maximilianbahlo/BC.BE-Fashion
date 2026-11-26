namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Foundation.UOM;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Location;
using System.Environment;
using System.Text;
using System.Utilities;
using Wair.Connector.Api.Image;
using Wair.Connector.Api.Item;
using Wair.Connector.Api.Stock;

codeunit 5241082 "Export Master Data" implements "IExport Master Data Handler"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Attachment Type" = r,
        tabledata "BET FN Brand" = rm,
        tabledata "BET FN Collection Header" = rm,
        tabledata "BET FN Colour" = rm,
        tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Division" = rm,
        tabledata "BET FN Fashion Document" = rm,
        tabledata "BET FN Keep In Stock Qties" = rm,
        tabledata "BET FN Main Waregroup" = rm,
        tabledata "BET FN Material" = rm,
        tabledata "BET FN Season" = rm,
        tabledata "BET FN Sizes Assigned" = rm,
        tabledata "Brand WRG" = ri,
        tabledata "Collection WRG" = ri,
        tabledata "Color WRG" = ri,
        tabledata "Image WRG" = ri,
        tabledata Item = rm,
        tabledata "Item Category" = rm,
        tabledata "Item Reference" = r,
        tabledata "Item Unit of Measure" = r,
        tabledata "Item Unit Of Measure WRG" = i,
        tabledata "Item Variant" = r,
        tabledata "Item WRG" = r,
        tabledata Location = rm,
        tabledata "Location WRG" = ri,
        tabledata "Material WRG" = ri,
        tabledata "Merchandise Category WRG" = ri,
        tabledata "Season WRG" = ri,
        tabledata "Size WRG" = ri,
        tabledata "Stock Target WRG" = ri,
        tabledata "Tenant Media" = r,
        tabledata "Theme WRG" = ri,
        tabledata "Unit of Measure" = rm,
        tabledata "Unit Of Measure WRG" = ri,
        tabledata "WAIR Merch. Category Level" = r;

    #region Brand
    /// <summary>
    /// ExportBrands exports brand master data to WAIR. If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only new/modified records (false).</param>
    procedure ExportBrands(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        BETFNBrand: Record "BET FN Brand";
        TempBrandWRG: Record "Brand WRG";
        BrandApiHandlerWRG: Codeunit "Brand Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        ExportingBrandLbl: Label 'Exporting brands...';
        FailedSendErr: Label 'Brand export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Brands, WAIRTransactionType::"Add Data");

        OnBeforeExportBrands(IsHandled, FullLoad, TempBrandWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                BETFNBrand.SetCurrentKey("BET F2W Sync with WAIR");
                BETFNBrand.SetRange("BET F2W Sync with WAIR", false);
            end;
            if BETFNBrand.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(BETFNBrand.Count(), ExportingBrandLbl);
                repeat
                    CreateBrandWRGFromBrand(BETFNBrand, TempBrandWRG);
                    BETFNDialogMgt.UpdateDialog(0);
                until BETFNBrand.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempBrandWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := BrandApiHandlerWRG.Send(TempBrandWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure CreateBrandWRGFromBrand(var BETFNBrand: Record "BET FN Brand"; var BrandWRG: Record "Brand WRG")
    var
        BETFNBrandToModify: Record "BET FN Brand";
    begin
        if not BrandWRG.Get(BETFNBrand.SystemId) then begin
            BrandWRG.Init();
            BrandWRG.Validate("Brand Id", BETFNBrand.SystemId);
            BrandWRG.Validate(Code, BETFNBrand.Code);
            BrandWRG.Validate(Description, BETFNBrand.Description);
            OnExportBrandsOnBeforeInsertBrandBuffer(BETFNBrand, BrandWRG);
            BrandWRG.Insert(true);

            BETFNBrandToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNBrandToModify.Get(BETFNBrand.Code) and not BETFNBrandToModify."BET F2W Sync with WAIR" then begin
                BETFNBrandToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNBrandToModify.Modify(false);
            end;
        end;
    end;
    #endregion Brand

    #region Merchandise Category
    /// <summary>
    /// ExportMerchandiseCategories exports merchandise category master data to WAIR. 
    /// The merchandise category hierarchy is built based on the Division, Main Waregroup and Item Category entities, and the relationships between them.
    /// If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// The method also ensures that parent categories are exported before their child categories to maintain the integrity of the hierarchy in WAIR.
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only records that have not been previously exported (false).</param>
    procedure ExportMerchandiseCategories(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempMerchandiseCategoryWRG: Record "Merchandise Category WRG";
        MerchCatApiHandlerWRG: Codeunit "Merch. Cat. Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Merchandise category export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::"Merchandise Categories", WAIRTransactionType::"Add Data");

        OnBeforeExportMerchandiseCategories(IsHandled, FullLoad, TempMerchandiseCategoryWRG);
        if not IsHandled then begin
            //Divisions
            CreateMerchCatWRGFromDivisions(FullLoad, TempMerchandiseCategoryWRG, BETFNDialogMgt);

            //Main Waregroups
            CreateMerchCatWRGFromMainWaregroups(FullLoad, TempMerchandiseCategoryWRG, BETFNDialogMgt);

            //Item Categories  
            CreateMerchCatWRGFromItemCategories(FullLoad, TempMerchandiseCategoryWRG, BETFNDialogMgt);
        end;

        TotalRecords := TempMerchandiseCategoryWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := MerchCatApiHandlerWRG.Send(TempMerchandiseCategoryWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure RetrieveMerchCatLevelId(FashionItemHierarchy: Enum "Fashion Item Hierarchy"): Guid
    var
        WAIRMerchCategoryLevel: Record "WAIR Merch. Category Level";
    begin
        WAIRMerchCategoryLevel.Reset();
        WAIRMerchCategoryLevel.SetCurrentKey("Fashion Item Hierarchy");
        WAIRMerchCategoryLevel.SetRange("Fashion Item Hierarchy", FashionItemHierarchy);
        WAIRMerchCategoryLevel.SetLoadFields(SystemId);
        if WAIRMerchCategoryLevel.FindFirst() then
            exit(WAIRMerchCategoryLevel.SystemId);
    end;

    local procedure CreateMerchCatWRGFromDivisions(FullLoad: Boolean; var MerchandiseCategoryWRG: Record "Merchandise Category WRG"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        BETFNDivision: Record "BET FN Division";
        ExportingMerchCatLbl: Label 'Exporting merchandise categories...';
    begin
        if not FullLoad then begin
            BETFNDivision.SetCurrentKey("BET F2W Sync with WAIR");
            BETFNDivision.SetRange("BET F2W Sync with WAIR", false);
        end;
        if BETFNDivision.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNDivision.Count(), ExportingMerchCatLbl);
            repeat
                CreateMerchCatWRGFromDivision(MerchandiseCategoryWRG, BETFNDivision);
                BETFNDialogMgt.UpdateDialog(0);
            until BETFNDivision.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    local procedure CreateMerchCatWRGFromDivision(var MerchandiseCategoryWRG: Record "Merchandise Category WRG"; var BETFNDivision: Record "BET FN Division")
    var
        BETFNDivisionToModify: Record "BET FN Division";
        FashionItemHierarchy: Enum "Fashion Item Hierarchy";
        EmptyGUID: Guid;
    begin
        if not MerchandiseCategoryWRG.Get(BETFNDivision.SystemId) then begin
            MerchandiseCategoryWRG.Init();
            MerchandiseCategoryWRG.Validate("Merchandise Category Id", BETFNDivision.SystemId);
            MerchandiseCategoryWRG.Validate(Code, BETFNDivision.Code);
            MerchandiseCategoryWRG.Validate(Description, BETFNDivision.Description);
            MerchandiseCategoryWRG.Validate("Parent Merchandise Category Id", EmptyGUID); //no parent for division level
            MerchandiseCategoryWRG.Validate("Merchandise Category Level Id", RetrieveMerchCatLevelId(FashionItemHierarchy::Division)); // will be deprecated
            OnExportMerchandiseCategoriesOnBeforeInsertDivisionBuffer(BETFNDivision, MerchandiseCategoryWRG);
            MerchandiseCategoryWRG.Insert(true);

            BETFNDivisionToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNDivisionToModify.Get(BETFNDivision.Code) and not BETFNDivisionToModify."BET F2W Sync with WAIR" then begin
                BETFNDivisionToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNDivisionToModify.Modify(false);
            end;
        end;
    end;

    local procedure CreateMerchCatWRGFromMainWaregroups(FullLoad: Boolean; var MerchandiseCategoryWRG: Record "Merchandise Category WRG"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        ExportingMerchCatLbl: Label 'Exporting merchandise categories...';
    begin
        if not FullLoad then begin
            BETFNMainWaregroup.SetCurrentKey("BET F2W Sync with WAIR");
            BETFNMainWaregroup.SetRange("BET F2W Sync with WAIR", false);
        end;
        if BETFNMainWaregroup.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNMainWaregroup.Count(), ExportingMerchCatLbl);
            repeat
                CreateMerchCatWRGFromMainWaregroup(MerchandiseCategoryWRG, BETFNMainWaregroup);
                BETFNDialogMgt.UpdateDialog(0);
            until BETFNMainWaregroup.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    local procedure CreateMerchCatWRGFromMainWaregroup(var MerchandiseCategoryWRG: Record "Merchandise Category WRG"; var BETFNMainWaregroup: Record "BET FN Main Waregroup")
    var
        BETFNDivision: Record "BET FN Division";
        BETFNMainWaregroupToModify: Record "BET FN Main Waregroup";
        FashionItemHierarchy: Enum "Fashion Item Hierarchy";
    begin
        if not MerchandiseCategoryWRG.Get(BETFNMainWaregroup.SystemId) then begin
            MerchandiseCategoryWRG.Init();
            MerchandiseCategoryWRG.Validate("Merchandise Category Id", BETFNMainWaregroup.SystemId);
            MerchandiseCategoryWRG.Validate(Code, BETFNMainWaregroup.Code);
            MerchandiseCategoryWRG.Validate(Description, BETFNMainWaregroup.Description);
            BETFNDivision.SetLoadFields(SystemId);
            if BETFNDivision.Get(BETFNMainWaregroup.Division) then
                MerchandiseCategoryWRG.Validate("Parent Merchandise Category Id", BETFNDivision.SystemId);
            MerchandiseCategoryWRG.Validate("Merchandise Category Level Id", RetrieveMerchCatLevelId(FashionItemHierarchy::"Main Waregroup")); // will be deprecated
            OnExportMerchandiseCategoriesOnBeforeInsertMainWaregroupBuffer(BETFNMainWaregroup, MerchandiseCategoryWRG);
            MerchandiseCategoryWRG.Insert(true);

            BETFNMainWaregroupToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNMainWaregroupToModify.Get(BETFNMainWaregroup.Code) and not BETFNMainWaregroupToModify."BET F2W Sync with WAIR" then begin
                BETFNMainWaregroupToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNMainWaregroupToModify.Modify(false);
            end;
        end;
    end;

    local procedure CreateMerchCatWRGFromItemCategories(FullLoad: Boolean; var MerchandiseCategoryWRG: Record "Merchandise Category WRG"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        ItemCategory: Record "Item Category";
        ExportingMerchCatLbl: Label 'Exporting merchandise categories...';
    begin
        if not FullLoad then begin
            ItemCategory.SetCurrentKey("BET F2W Sync with WAIR");
            ItemCategory.SetRange("BET F2W Sync with WAIR", false);
        end;
        if ItemCategory.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(ItemCategory.Count(), ExportingMerchCatLbl);
            repeat
                CreateMerchCatWRGFromItemCategory(MerchandiseCategoryWRG, ItemCategory);
                BETFNDialogMgt.UpdateDialog(0);
            until ItemCategory.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    local procedure CreateMerchCatWRGFromItemCategory(var MerchandiseCategoryWRG: Record "Merchandise Category WRG"; var ItemCategory: Record "Item Category")
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        ItemCategoryToModify: Record "Item Category";
        FashionItemHierarchy: Enum "Fashion Item Hierarchy";
    begin
        if not MerchandiseCategoryWRG.Get(ItemCategory.SystemId) then begin
            MerchandiseCategoryWRG.Init();
            MerchandiseCategoryWRG.Validate("Merchandise Category Id", ItemCategory.SystemId);
            MerchandiseCategoryWRG.Validate(Code, ItemCategory.Code);
            MerchandiseCategoryWRG.Validate(Description, ItemCategory.Description);
            BETFNMainWaregroup.SetLoadFields(SystemId);
            if BETFNMainWaregroup.Get(ItemCategory."BET FN Main Waregroup") then
                MerchandiseCategoryWRG.Validate("Parent Merchandise Category Id", BETFNMainWaregroup.SystemId);
            MerchandiseCategoryWRG.Validate("Merchandise Category Level Id", RetrieveMerchCatLevelId(FashionItemHierarchy::"Item Category")); // will be deprecated
            OnExportMerchandiseCategoriesOnBeforeInsertItemCategoryBuffer(ItemCategory, MerchandiseCategoryWRG);
            MerchandiseCategoryWRG.Insert(true);

            ItemCategoryToModify.ReadIsolation(IsolationLevel::UpdLock);
            if ItemCategoryToModify.Get(ItemCategory.Code) and not ItemCategoryToModify."BET F2W Sync with WAIR" then begin
                ItemCategoryToModify.Validate("BET F2W Sync with WAIR", true);
                ItemCategoryToModify.Modify(false);
            end;
        end;
    end;
    #endregion Merchandise Category

    #region Collection
    /// <summary>
    /// ExportCollections exports collection master data to WAIR. 
    /// If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only records that have not been previously exported (false).</param>
    procedure ExportCollections(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempCollectionWRG: Record "Collection WRG";
        BETFNCollectionHeader: Record "BET FN Collection Header";
        CollectionApiHandlerWRG: Codeunit "Collection Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        ExportingCollectionLbl: Label 'Exporting collections...';
        FailedSendErr: Label 'Collection export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Collections, WAIRTransactionType::"Add Data");

        OnBeforeExportCollections(IsHandled, FullLoad, TempCollectionWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                BETFNCollectionHeader.SetCurrentKey("BET F2W Sync with WAIR");
                BETFNCollectionHeader.SetRange("BET F2W Sync with WAIR", false);
            end;
            if BETFNCollectionHeader.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(BETFNCollectionHeader.Count(), ExportingCollectionLbl);
                repeat
                    CreateCollectionWRGFromCollectionHeader(TempCollectionWRG, BETFNCollectionHeader);
                    BETFNDialogMgt.UpdateDialog(0);
                until BETFNCollectionHeader.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempCollectionWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := CollectionApiHandlerWRG.Send(TempCollectionWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure CreateCollectionWRGFromCollectionHeader(var CollectionWRG: Record "Collection WRG"; var BETFNCollectionHeader: Record "BET FN Collection Header")
    var
        BETFNCollectionHdrToModify: Record "BET FN Collection Header";
        BETFNSeason: Record "BET FN Season";
    begin
        if not CollectionWRG.Get(BETFNCollectionHeader.SystemId) then begin
            CollectionWRG.Init();
            CollectionWRG.Validate("Collection Id", BETFNCollectionHeader.SystemId);
            CollectionWRG.Validate(Code, BETFNCollectionHeader."No.");
            CollectionWRG.Validate(Description, BETFNCollectionHeader.Description);
            BETFNSeason.SetLoadFields(SystemId);
            if BETFNSeason.Get(BETFNCollectionHeader.Season) then
                CollectionWRG.Validate("Season Id", BETFNSeason.SystemId);
            OnExportCollectionsOnBeforeInsertCollectionBuffer(BETFNCollectionHeader, CollectionWRG);
            CollectionWRG.Insert(true);

            BETFNCollectionHdrToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNCollectionHdrToModify.Get(BETFNCollectionHeader."No.") and not BETFNCollectionHdrToModify."BET F2W Sync with WAIR" then begin
                BETFNCollectionHdrToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNCollectionHdrToModify.Modify(false);
            end;
        end;
    end;
    #endregion Collection

    #region Color
    /// <summary>
    /// ExportColors exports color master data to WAIR. 
    ///If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only records that have not been previously exported (false).</param>
    procedure ExportColors(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempColorWRG: Record "Color WRG";
        BETFNColour: Record "BET FN Colour";
        ColorApiHandlerWRG: Codeunit "Color Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        ExportingColorLbl: Label 'Exporting colors...';
        FailedSendErr: Label 'Color export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Colors, WAIRTransactionType::"Add Data");

        OnBeforeExportColors(IsHandled, FullLoad, TempColorWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                BETFNColour.SetCurrentKey("BET F2W Sync with WAIR");
                BETFNColour.SetRange("BET F2W Sync with WAIR", false);
            end;
            if BETFNColour.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(BETFNColour.Count(), ExportingColorLbl);
                repeat
                    CreateColorWRGFromFNColour(TempColorWRG, BETFNColour);
                    BETFNDialogMgt.UpdateDialog(0);
                until BETFNColour.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempColorWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := ColorApiHandlerWRG.Send(TempColorWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure CreateColorWRGFromFNColour(var ColorWRG: Record "Color WRG"; var BETFNColour: Record "BET FN Colour")
    var
        BETFNColourToModify: Record "BET FN Colour";
    begin
        if not ColorWRG.Get(BETFNColour.SystemId) then begin
            ColorWRG.Init();
            ColorWRG.Validate("Color Id", BETFNColour.SystemId);
            ColorWRG.Validate(Code, BETFNColour.Code);
            ColorWRG.Validate(Description, BETFNColour.Description);
            OnExportColorsOnBeforeInsertColorBuffer(BETFNColour, ColorWRG);
            ColorWRG.Insert(true);

            BETFNColourToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNColourToModify.Get(BETFNColour.Code) and not BETFNColourToModify."BET F2W Sync with WAIR" then begin
                BETFNColourToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNColourToModify.Modify(false);
            end;
        end;
    end;
    #endregion Color

    #region Unit of Measure
    /// <summary>
    /// ExportUnitsOfMeasure exports unit of measure master data to WAIR. 
    /// If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only records that have not been previously exported (false).</param>
    procedure ExportUnitsOfMeasure(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        UnitofMeasure: Record "Unit of Measure";
        UnitOfMeasureToModify: Record "Unit of Measure";
        TempUnitOfMeasureWRG: Record "Unit Of Measure WRG";
        UoMApiHandlerWRG: Codeunit "UoM Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        ExportingUoMLbl: Label 'Exporting units of measure...';
        FailedSendErr: Label 'Unit of measure export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::"Units of Measure", WAIRTransactionType::"Add Data");

        OnBeforeExportUnitsOfMeasure(IsHandled, FullLoad, TempUnitOfMeasureWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                UnitofMeasure.SetCurrentKey("BET F2W Sync with WAIR");
                UnitofMeasure.SetRange("BET F2W Sync with WAIR", false);
            end;
            if UnitofMeasure.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(UnitofMeasure.Count(), ExportingUoMLbl);
                repeat
                    ExportUnitOfMeasureToWRG(UnitofMeasure, UnitOfMeasureToModify, TempUnitOfMeasureWRG);
                    BETFNDialogMgt.UpdateDialog(0);
                until UnitofMeasure.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempUnitOfMeasureWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := UoMApiHandlerWRG.Send(TempUnitOfMeasureWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure ExportUnitOfMeasureToWRG(var UnitofMeasure: Record "Unit of Measure"; var UnitOfMeasureToModify: Record "Unit of Measure"; var UnitOfMeasureWRG: Record "Unit Of Measure WRG")
    begin
        if not UnitOfMeasureWRG.Get(UnitofMeasure.SystemId) then begin
            UnitOfMeasureWRG.Init();
            UnitOfMeasureWRG.Validate("Unit Of Measure Id", UnitofMeasure.SystemId);
            UnitOfMeasureWRG.Validate(Code, UnitofMeasure.Code);
            UnitOfMeasureWRG.Validate(Description, UnitofMeasure.Description);
            OnExportUnitsOfMeasureOnBeforeInsertUnitOfMeasureBuffer(UnitofMeasure, UnitOfMeasureWRG);
            UnitOfMeasureWRG.Insert(true);

            UnitOfMeasureToModify.ReadIsolation(IsolationLevel::UpdLock);
            if UnitOfMeasureToModify.Get(UnitofMeasure.Code) and not UnitOfMeasureToModify."BET F2W Sync with WAIR" then begin
                UnitOfMeasureToModify.Validate("BET F2W Sync with WAIR", true);
                UnitOfMeasureToModify.Modify(false);
            end;
        end;
    end;
    #endregion Unit of Measure

    #region Material
    /// <summary>
    /// ExportMaterials exports material master data to WAIR. 
    /// If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only records that have not been previously exported (false).</param>
    procedure ExportMaterials(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        BETFNMaterial: Record "BET FN Material";
        TempMaterialWRG: Record "Material WRG";
        MaterialApiHandlerWRG: Codeunit "Material Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        ExportingMaterialLbl: Label 'Exporting materials...';
        FailedSendErr: Label 'Material export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Materials, WAIRTransactionType::"Add Data");

        OnBeforeExportMaterials(IsHandled, FullLoad, TempMaterialWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                BETFNMaterial.SetCurrentKey("BET F2W Sync with WAIR");
                BETFNMaterial.SetRange("BET F2W Sync with WAIR", false);
            end;
            if BETFNMaterial.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(BETFNMaterial.Count(), ExportingMaterialLbl);
                repeat
                    CreateMaterialWRGFromMaterial(BETFNMaterial, TempMaterialWRG);
                    BETFNDialogMgt.UpdateDialog(0);
                until BETFNMaterial.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempMaterialWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := MaterialApiHandlerWRG.Send(TempMaterialWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure CreateMaterialWRGFromMaterial(var BETFNMaterial: Record "BET FN Material"; var MaterialWRG: Record "Material WRG")
    var
        BETFNMaterialToModify: Record "BET FN Material";
    begin
        if not MaterialWRG.Get(BETFNMaterial.SystemId) then begin
            MaterialWRG.Init();
            MaterialWRG.Validate("Material Id", BETFNMaterial.SystemId);
            MaterialWRG.Validate(Code, BETFNMaterial.Code);
            MaterialWRG.Validate(Description, BETFNMaterial.Description);
            OnExportMaterialsOnBeforeInsertMaterialBuffer(BETFNMaterial, MaterialWRG);
            MaterialWRG.Insert(true);

            BETFNMaterialToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNMaterialToModify.Get(BETFNMaterial.Code) and not BETFNMaterialToModify."BET F2W Sync with WAIR" then begin
                BETFNMaterialToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNMaterialToModify.Modify(false);
            end;
        end;
    end;
    #endregion Material

    #region Season
    /// <summary>
    /// ExportSeasons exports season master data to WAIR. 
    /// If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only records that have not been previously exported (false).</param>
    procedure ExportSeasons(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        BETFNSeason: Record "BET FN Season";
        TempSeasonWRG: Record "Season WRG";
        SeasonApiHandlerWRG: Codeunit "Season Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        ExportingSeasonLbl: Label 'Exporting seasons...';
        FailedSendErr: Label 'Season export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Seasons, WAIRTransactionType::"Add Data");

        OnBeforeExportSeasons(IsHandled, FullLoad, TempSeasonWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                BETFNSeason.SetCurrentKey("BET F2W Sync with WAIR");
                BETFNSeason.SetRange("BET F2W Sync with WAIR", false);
            end;
            if BETFNSeason.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(BETFNSeason.Count(), ExportingSeasonLbl);
                repeat
                    CreateSeasonWRGFromSeason(BETFNSeason, TempSeasonWRG);
                    BETFNDialogMgt.UpdateDialog(0);
                until BETFNSeason.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempSeasonWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := SeasonApiHandlerWRG.Send(TempSeasonWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure CreateSeasonWRGFromSeason(var BETFNSeason: Record "BET FN Season"; var SeasonWRG: Record "Season WRG")
    var
        BETFNSeasonToModify: Record "BET FN Season";
    begin
        if not SeasonWRG.Get(BETFNSeason.SystemId) then begin
            SeasonWRG.Init();
            SeasonWRG.Validate("Season Id", BETFNSeason.SystemId);
            SeasonWRG.Validate(Code, BETFNSeason.Code);
            SeasonWRG.Validate(Description, BETFNSeason.Description);
            OnExportSeasonsOnBeforeInsertSeasonBuffer(BETFNSeason, SeasonWRG);
            SeasonWRG.Insert(true);

            BETFNSeasonToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNSeasonToModify.Get(BETFNSeason.Code) and not BETFNSeasonToModify."BET F2W Sync with WAIR" then begin
                BETFNSeasonToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNSeasonToModify.Modify(false);
            end;
        end;
    end;
    #endregion Season

    #region Sizes
    /// <summary>
    /// ExportSizes exports Size master data to WAIR. 
    /// If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only records that have not been previously exported (false).</param>
    procedure ExportSizes(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempSizeWRG: Record "Size WRG";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        SizeApiHandlerWRG: Codeunit "Size Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        ExportingSizesLbl: Label 'Exporting sizes...';
        FailedSendErr: Label 'Size export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Sizes, WAIRTransactionType::"Add Data");

        OnBeforeExportSizes(IsHandled, FullLoad, TempSizeWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                BETFNSizesAssigned.SetCurrentKey("BET F2W Sync with WAIR");
                BETFNSizesAssigned.SetRange("BET F2W Sync with WAIR", false);
            end;
            if BETFNSizesAssigned.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(BETFNSizesAssigned.Count(), ExportingSizesLbl);
                repeat
                    CreateSizeWRGFromSizesAssigned(TempSizeWRG, BETFNSizesAssigned);
                    BETFNDialogMgt.UpdateDialog(0);
                until BETFNSizesAssigned.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempSizeWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := SizeApiHandlerWRG.Send(TempSizeWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure BuildSizeCode(var BETFNSizesAssigned: Record "BET FN Sizes Assigned") SizeCode: Code[50]
    var
        IsHandled: Boolean;
    begin
        OnBeforeBuildSizeCode(IsHandled, BETFNSizesAssigned, SizeCode);
        if not IsHandled then
            SizeCode := BETFNSizesAssigned."Size Run" + '-' + BETFNSizesAssigned.Size;

        exit(SizeCode);
    end;

    local procedure CreateSizeWRGFromSizesAssigned(var SizeWRG: Record "Size WRG"; var BETFNSizesAssigned: Record "BET FN Sizes Assigned")
    var
        BETFNSizesAssignedToModify: Record "BET FN Sizes Assigned";
    begin
        if not SizeWRG.Get(BETFNSizesAssigned.SystemId) then begin
            SizeWRG.Init();
            SizeWRG.Validate("Size Id", BETFNSizesAssigned.SystemId);
            SizeWRG.Validate(Code, BuildSizeCode(BETFNSizesAssigned));
            SizeWRG.Validate(Description, BETFNSizesAssigned.Description);
            SizeWRG.Validate("Sort Order", Format(BETFNSizesAssigned.Sequence));
            //SizeWRG.horizontalComponent := in next release
            //SizeWRG.verticalComponent := in next release
            OnExportSizesOnBeforeInsertSizeBuffer(BETFNSizesAssigned, SizeWRG);
            SizeWRG.Insert(true);

            BETFNSizesAssignedToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNSizesAssignedToModify.GetBySystemId(BETFNSizesAssigned.SystemId) and not BETFNSizesAssignedToModify."BET F2W Sync with WAIR" then begin
                BETFNSizesAssignedToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNSizesAssignedToModify.Modify(false);
            end;
        end;
    end;
    #endregion Sizes

    #region Item Api
    /// <summary>
    ///  Exports Items along with their related data such as attributes, style attributes, stock keeping units, SKU barcodes, categories, and units of measure. 
    /// It can perform either a full export or the export of only items that have not yet been synchronized. 
    /// </summary>
    /// <param name="FullLoad">Indicates whether all records should be exported (true) or only records that have not been previously exported (false).</param>
    procedure ExportItems(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        Item: Record Item;
        TempItemWRG: Record "Item WRG";
        TempItemAttributeWRG: Record "Item Attribute WRG";
        TempItemStyleAttributeWRG: Record "Item Style Attribute WRG";
        TempItemStockKeepingUnitWRG: Record "Item Stock Keeping Unit WRG";
        TempItemSkuBarcodeWRG: Record "Item Sku Barcode WRG";
        TempItemCategoryWRG: Record "Item Category WRG";
        TempItemUnitOfMeasureWRG: Record "Item Unit Of Measure WRG";
        ItemApiHandlerWRG: Codeunit "Item Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsSuccessful: Boolean;
        IsHandled: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Item export failed.';
        ExportingItemsLbl: Label 'Exporting items...';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Items, WAIRTransactionType::"Add Data");

        OnBeforeExportItems(IsHandled, TempItemWRG, TempItemAttributeWRG, TempItemStyleAttributeWRG, TempItemStockKeepingUnitWRG, TempItemSkuBarcodeWRG, TempItemCategoryWRG, TempItemUnitOfMeasureWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                Item.SetCurrentKey("BET F2W Sync with WAIR");
                Item.SetRange("BET F2W Sync with WAIR", false);
            end;
            OnExportItemsOnBeforeFindItems(Item);
            if Item.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(Item.Count(), ExportingItemsLbl);
                repeat
                    CreateItemWRGsFromItem(Item, TempItemWRG, TempItemStockKeepingUnitWRG, TempItemSkuBarcodeWRG, TempItemUnitOfMeasureWRG);
                    BETFNDialogMgt.UpdateDialog(0);
                until Item.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempItemWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := ItemApiHandlerWRG.Send(
                    TempItemWRG,
                    TempItemAttributeWRG,
                    TempItemStyleAttributeWRG,
                    TempItemStockKeepingUnitWRG,
                    TempItemSkuBarcodeWRG,
                    TempItemCategoryWRG,
                    TempItemUnitOfMeasureWRG
                    );

        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure CreateItemWRGsFromItem(var Item: Record Item; var ItemWRG: Record "Item WRG"; var ItemStockKeepingUnitWRG: Record "Item Stock Keeping Unit WRG"; var ItemSkuBarcodeWRG: Record "Item Sku Barcode WRG"; var ItemUnitOfMeasureWRG: Record "Item Unit Of Measure WRG")
    var
        ItemToModify: Record Item;
    begin
        CreateItemBuffer(Item, ItemWRG);
        CreateItemStockKeepingUnitBuffer(Item, ItemStockKeepingUnitWRG);
        CreateItemSKUBarCodeBuffer(Item, ItemSkuBarcodeWRG);
        CreateItemUnitOfMeasureBuffer(Item, ItemUnitOfMeasureWRG);

        ItemToModify.ReadIsolation(IsolationLevel::UpdLock);
        if ItemToModify.Get(Item."No.") and not ItemToModify."BET F2W Sync with WAIR" then begin
            ItemToModify.Validate("BET F2W Sync with WAIR", true);
            ItemToModify.Modify(false);
        end;
    end;

    local procedure CreateItemBuffer(Item: Record Item; var ItemWRG: Record "Item WRG" temporary)
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNSeason: Record "BET FN Season";
        BETFNCollectionHeader: Record "BET FN Collection Header";
        BETFNMaterial: Record "BET FN Material";
        ItemCategory: Record "Item Category";
    begin
        ItemWRG.Init();
        ItemWRG."Item Id" := Item.SystemId;
        ItemWRG.Code := Item."No.";
        ItemWRG.Description := Item.Description;
        BETFNBrand.SetLoadFields(Code, SystemId);
        if BETFNBrand.Get(Item."BET FN Brand") then
            ItemWRG."Brand Id" := BETFNBrand.SystemId;
        BETFNSeason.SetLoadFields(Code, SystemId);
        if BETFNSeason.Get(Item."BET FN Season") then
            ItemWRG."Season Id" := BETFNSeason.SystemId;
        BETFNCollectionHeader.SetLoadFields("No.", SystemId);
        if BETFNCollectionHeader.Get(Item."BET FN Collection") then
            ItemWRG."Collection Id" := BETFNCollectionHeader.SystemId;
        BETFNMaterial.SetLoadFields(Code, SystemId);
        if BETFNMaterial.Get(Item."BET FN Main Material") then
            ItemWRG."Material Id" := BETFNMaterial.SystemId;
        ItemCategory.SetLoadFields(Code, SystemId);
        if ItemCategory.Get(Item."Item Category Code") then
            ItemWRG."Merchandise Category Id" := ItemCategory.SystemId;
        OnCreateItemBufferOnBeforeInsertItemBuffer(Item, ItemWRG);
        ItemWRG.Insert(true);
    end;

    local procedure CreateItemStockKeepingUnitBuffer(Item: Record Item; var ItemStockKeepingUnitWRG: Record "Item Stock Keeping Unit WRG" temporary)
    var
        ItemVariant: Record "Item Variant";
        BETFNMaterial: Record "BET FN Material";
        MaterialId: Guid;
    begin
        Clear(MaterialId);
        BETFNMaterial.SetLoadFields(SystemId);
        if BETFNMaterial.Get(Item."BET FN Main Material") then
            MaterialId := BETFNMaterial.SystemId;

        ItemVariant.SetRange("Item No.", Item."No.");
        if ItemVariant.FindSet() then
            repeat
                CreateItemStockKeepingUnitWRGFromItemVariant(Item, ItemStockKeepingUnitWRG, ItemVariant, MaterialId);
            until ItemVariant.Next() = 0;
    end;

    local procedure CreateItemStockKeepingUnitWRGFromItemVariant(var Item: Record Item; var ItemStockKeepingUnitWRG: Record "Item Stock Keeping Unit WRG" temporary; var ItemVariant: Record "Item Variant"; MaterialId: Guid)
    var
        BETFNColour: Record "BET FN Colour";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        BETFNColour.SetLoadFields(SystemId);
        BETFNSizesAssigned.SetLoadFields(SystemId);
        BETFNColoursAssigned.SetLoadFields(SystemId);

        ItemStockKeepingUnitWRG.Init();
        ItemStockKeepingUnitWRG."Item Id" := Item.SystemId;
        ItemStockKeepingUnitWRG."Item Stock Keeping Unit Id" := ItemVariant.SystemId;
        ItemStockKeepingUnitWRG.Code := ItemVariant.Code;

        if BETFNColour.Get(ItemVariant."BET FN Colour") then
            ItemStockKeepingUnitWRG."Color Id" := BETFNColour.SystemId;

        if BETFNSizesAssigned.Get(ItemVariant."BET FN Size Run", ItemVariant."BET FN Size") then
            ItemStockKeepingUnitWRG."Size Id" := BETFNSizesAssigned.SystemId;

        if BETFNColoursAssigned.Get(ItemVariant."Item No.", ItemVariant."BET FN Colour") then
            ItemStockKeepingUnitWRG."Style Id" := BETFNColoursAssigned.SystemId;

        if not IsNullGuid(MaterialId) then
            ItemStockKeepingUnitWRG."Material Id" := MaterialId;
        OnCreateItemStockKeepingUnitBufferOnBeforeInsertItemStockKeepingUnitBuffer(ItemVariant, ItemStockKeepingUnitWRG);
        ItemStockKeepingUnitWRG.Insert(true);
    end;

    local procedure CreateItemSKUBarCodeBuffer(Item: Record Item; var ItemSkuBarcodeWRG: Record "Item Sku Barcode WRG" temporary)
    var
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
    begin
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::"BET FN GTIN");
        ItemVariant.SetLoadFields(SystemId);
        ItemReference.SetLoadFields("Reference No.", SystemId, "Item No.", "Variant Code");
        if ItemReference.FindSet() then
            repeat
                if ItemVariant.Get(ItemReference."Item No.", ItemReference."Variant Code") then begin
                    ItemSkuBarcodeWRG.Init();
                    ItemSkuBarcodeWRG."Item Sku Id" := ItemVariant.SystemId;
                    ItemSkuBarcodeWRG."Item Barcode Id" := ItemReference.SystemId;
                    ItemSkuBarcodeWRG.Code := ItemReference."Reference No.";
                    OnCreateItemSKUBarCodeBufferOnBeforeInsertItemSKUBarCodeBuffer(ItemReference, ItemSkuBarcodeWRG);
                    ItemSkuBarcodeWRG.Insert(true);
                end;
            until ItemReference.Next() = 0;
    end;

    local procedure CreateItemUnitOfMeasureBuffer(Item: Record Item; var ItemUnitOfMeasureWRG: Record "Item Unit Of Measure WRG")
    var
        ItemUnitOfMeasure: Record "Item Unit of Measure";
    begin
        ItemUnitOfMeasure.Reset();
        ItemUnitOfMeasure.SetRange("Item No.", Item."No.");
        if ItemUnitOfMeasure.FindSet() then
            repeat
                ItemUnitOfMeasureWRG.Init();
                ItemUnitOfMeasureWRG.Validate("Item Id", Item.SystemId);
                ItemUnitOfMeasureWRG.Validate("Id", ItemUnitOfMeasure.SystemId);
                ItemUnitOfMeasureWRG.Validate(Code, ItemUnitOfMeasure.Code);
                ItemUnitOfMeasureWRG.Validate("Quantity Per Unit Of Measure", ItemUnitOfMeasure."Qty. per Unit of Measure");
                ItemUnitOfMeasureWRG.Validate(Cubage, ItemUnitOfMeasure.Cubage);
                ItemUnitOfMeasureWRG.Validate(Height, ItemUnitOfMeasure.Height);
                ItemUnitOfMeasureWRG.Validate(Length, ItemUnitOfMeasure.Length);
                ItemUnitOfMeasureWRG.Validate(Width, ItemUnitOfMeasure.Width);
                ItemUnitOfMeasureWRG.Validate(Weight, ItemUnitOfMeasure.Weight);
                OnCreateItemUnitOfMeasureBufferOnBeforeInsertItemUnitOfMeasureBuffer(ItemUnitOfMeasure, ItemUnitOfMeasureWRG);
                ItemUnitOfMeasureWRG.Insert(true);
            until ItemUnitOfMeasure.Next() = 0;
    end;
    #endregion Item Api

    #region Location Api
    /// <summary>
    /// Exports Location master data to WAIR. If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full export or only export records that have not been previously exported.</param>
    procedure ExportLocations(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempLocationWRG: Record "Location WRG";
        Location: Record Location;
        LocationApiHandlerWRG: Codeunit "Location Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Location export failed.';
        ExportingLocationsLbl: Label 'Exporting locations...';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Locations, WAIRTransactionType::"Add Data");

        OnBeforeExportLocations(IsHandled, FullLoad, TempLocationWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                Location.SetCurrentKey("BET F2W Sync with WAIR");
                Location.SetRange("BET F2W Sync with WAIR", false);
            end;
            OnExportLocationsOnBeforeFindLocations(Location);
            if Location.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(Location.Count(), ExportingLocationsLbl);
                repeat
                    CreateLocationWRGFromLocation(TempLocationWRG, Location);
                    BETFNDialogMgt.UpdateDialog(0);
                until Location.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempLocationWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := LocationApiHandlerWRG.Send(TempLocationWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure CreateLocationWRGFromLocation(var LocationWRG: Record "Location WRG"; var Location: Record Location)
    var
        LocationToModify: Record Location;
    begin
        if not LocationWRG.Get(Location.SystemId) then begin
            LocationWRG.Init();
            LocationWRG.Validate("Location Id", Location.SystemId);
            LocationWRG.Validate(Code, Location.Code);
            LocationWRG.Validate(Name, Location.Name);
            LocationWRG.Validate("Postal Code", Location."Post Code");
            LocationWRG.Validate(Address, Location.Address);
            LocationWRG.Validate(City, Location.City);
            LocationWRG.Validate(Country, Location."Country/Region Code");
            LocationWRG.Validate(Email, Location."E-Mail");
            OnExportLocationsOnBeforeInsertLocationBuffer(Location, LocationWRG);
            LocationWRG.Insert(true);

            LocationToModify.ReadIsolation(IsolationLevel::UpdLock);
            if LocationToModify.Get(Location.Code) and not LocationToModify."BET F2W Sync with WAIR" then begin
                LocationToModify.Validate("BET F2W Sync with WAIR", true);
                LocationToModify.Modify(false);
            end;
        end;
    end;
    #endregion Location Api

    #region Stock Targets API
    /// <summary>
    /// Exports stock target master data to the WAIR integration.
    /// </summary>
    /// <remarks>
    /// This procedure exports stock targets along with their related information, including maximum and minimum quantities,
    /// starting and ending dates, and stock keeping unit references. It can perform either a full export or the export
    /// of only stock targets that have not yet been synchronized.
    /// </remarks>
    /// <param name="FullLoad">Indicates whether to perform a full export or only export records that have not been previously exported.</param>
    procedure ExportStockTargets(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempStockTargetWRG: Record "Stock Target WRG";
        KeepInStockQty: Record "BET FN Keep In Stock Qties";
        StockTargetApiHandlerWRG: Codeunit "Stock Targets Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Stock target export failed.';
        ExportingKeepInStockLbl: Label 'Exporting stock targets...';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::"Stock Targets", WAIRTransactionType::"Add Data");

        OnBeforeExportStockTargets(IsHandled, FullLoad, TempStockTargetWRG);
        if not IsHandled then begin
            if not FullLoad then begin
                KeepInStockQty.SetCurrentKey("BET F2W Sync with WAIR");
                KeepInStockQty.SetRange("BET F2W Sync with WAIR", false);
            end;
            OnExportStockTargetsOnBeforeFindKeepInStock(KeepInStockQty);
            if KeepInStockQty.FindSet(true) then begin
                BETFNDialogMgt.OpenDialog(KeepInStockQty.Count(), ExportingKeepInStockLbl);
                repeat
                    CreateStockTargetWRGFromKeepInStockQty(TempStockTargetWRG, KeepInStockQty);
                    BETFNDialogMgt.UpdateDialog(0);
                until KeepInStockQty.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempStockTargetWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := StockTargetApiHandlerWRG.Send(TempStockTargetWRG, FullLoad);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure CreateStockTargetWRGFromKeepInStockQty(var StockTargetWRG: Record "Stock Target WRG"; var KeepInStockQty: Record "BET FN Keep In Stock Qties")
    var
        KeepInStockQtyToModify: Record "BET FN Keep In Stock Qties";
    begin
        if not StockTargetWRG.Get(KeepInStockQty.SystemId) then begin
            StockTargetWRG.Init();
            StockTargetWRG.Validate("Stock Target Id", KeepInStockQty.SystemId);
            StockTargetWRG.Validate("Location Id", WAIRManagement.GetLocationSystemId(KeepInStockQty."Location Code"));
            StockTargetWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(KeepInStockQty."Item No.", KeepInStockQty."Variant Code"));
            StockTargetWRG.Validate("Maximum Quantity", KeepInStockQty."Keep in Stock Quantity");
            StockTargetWRG.Validate("Minimum Quantity", GetMinimumQuantity(KeepInStockQty));
            if KeepInStockQty."Starting Date" <> 0D then
                StockTargetWRG.Validate("Starting Date", CreateDateTime(KeepInStockQty."Starting Date", 120000T));
            if KeepInStockQty."Ending Date" <> 0D then
                StockTargetWRG.Validate("Ending Date", CreateDateTime(KeepInStockQty."Ending Date", 120000T));
            OnExportStockTargetsOnBeforeInsertStockTargetBuffer(KeepInStockQty, StockTargetWRG);
            StockTargetWRG.Insert(true);

            KeepInStockQtyToModify.ReadIsolation(IsolationLevel::UpdLock);
            if KeepInStockQtyToModify.GetBySystemId(KeepInStockQty.SystemId) and not KeepInStockQtyToModify."BET F2W Sync with WAIR" then begin
                KeepInStockQtyToModify.Validate("BET F2W Sync with WAIR", true);
                KeepInStockQtyToModify.Modify(false);
            end;
        end;
    end;

    local procedure GetMinimumQuantity(var KeepInStockQty: Record "BET FN Keep In Stock Qties"): Decimal
    var
        Item: Record Item;
    begin
        Item.SetLoadFields("BET FN NOS Order Limit Qty");
        if Item.Get(KeepInStockQty."Item No.") and (Item."BET FN NOS Order Limit Qty" > 0) then
            exit(Item."BET FN NOS Order Limit Qty")
        else
            exit(KeepInStockQty."Keep in Stock Quantity");
    end;
    #endregion Stock Targets API 

    #region Images
    /// <summary>
    /// Exports Images to WAIR. If the "FullLoad" parameter is set to true, all records will be exported, otherwise only records that have not been previously exported (determined by the "BET F2W Sync with WAIR" field) will be exported.
    /// </summary>
    /// <param name="FullLoad">Indicates whether to perform a full export or only export records that have not been previously exported.</param>
    /// <param name="SendUrl">Indicates whether to send the URL of the images instead of the images themselves in Base64 format.</param>
    procedure ExportImages(FullLoad: Boolean; SendUrl: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempImageWRG: Record "Image WRG";
        BETFNFashionDocument: Record "BET FN Fashion Document";
        ImageApiHandlerWRG: Codeunit "Image Api Handler WRG";
        ImageUrlApiHandlerWRG: Codeunit "Image Url Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsSuccessful: Boolean;
        IsHandled: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Image export failed.';
        ExportingImagesLbl: Label 'Exporting images...';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Master Data", WAIRDataType::Images, WAIRTransactionType::"Add Data");

        OnBeforeExportImages(IsHandled, TempImageWRG);
        if not IsHandled then begin
            FashionDocumentSetFilters(FullLoad, SendUrl, BETFNFashionDocument);
            OnExportImagesOnBeforeFindFashionDocuments(BETFNFashionDocument);
            if BETFNFashionDocument.FindSet(true) then begin
                Clear(BETFNDialogMgt);
                BETFNDialogMgt.OpenDialog(BETFNFashionDocument.Count(), ExportingImagesLbl);
                repeat
                    CreateImageWRGFromFashionDocument(TempImageWRG, BETFNFashionDocument);
                    BETFNDialogMgt.UpdateDialog(0);
                until BETFNFashionDocument.Next() = 0;
                BETFNDialogMgt.CloseDialog();
            end;
        end;

        TotalRecords := TempImageWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            if not SendUrl then
                IsSuccessful := ImageApiHandlerWRG.Send(TempImageWRG)
            else
                IsSuccessful := ImageUrlApiHandlerWRG.Send(TempImageWRG);
        CommitAndLogExport(WAIREventLog, IsSuccessful, TotalRecords, FailedSendErr);
    end;

    local procedure FillImageBuffer(var ImageWRG: Record "Image WRG"; BETFNFashionDocument: Record "BET FN Fashion Document"; ItemId: Guid; ColorId: Guid)
    var
        BETFNFashionDocumentToModify: Record "BET FN Fashion Document";
        BETFNAttachmentType: Record "BET FN Attachment Type";
        TenantMedia: Record "Tenant Media";
        Base64Convert: Codeunit "Base64 Convert";
        InStr: InStream;
        OutStr: OutStream;
        Base64Text: Text;
    begin
        if not ImageWRG.Get(BETFNFashionDocument.SystemId) then begin
            ImageWRG.Init();
            ImageWRG.Validate("Image Id", BETFNFashionDocument.SystemId);
            ImageWRG.Validate("Item Id", ItemId);
            ImageWRG.Validate("Color Id", ColorId);
            GetWAIRAttachmentType(BETFNFashionDocument, BETFNAttachmentType);
            // ImageWRG.Validate(Type, BETFNAttachmentType."WAIR Attachment Type"); // TODO 51287 
            TenantMedia.SetLoadFields(ID);
            case BETFNFashionDocument."Storage Type Ex" of
                BETFNFashionDocument."Storage Type Ex"::"Azure Blob Storage":
                    FillImageWRGFromAzBlobBase64(ImageWRG, BETFNFashionDocument, Base64Convert, InStr, OutStr, Base64Text);
                BETFNFashionDocument."Storage Type Ex"::Database:
                    FillImageWRGFromMediaBase64(ImageWRG, BETFNFashionDocument, TenantMedia, Base64Convert, InStr, OutStr, Base64Text);
                BETFNFashionDocument."Storage Type Ex"::URL:
                    FillImageWRGFromURL(ImageWRG, BETFNFashionDocument);
            end;

            ImageWRG.Insert(true);

            BETFNFashionDocumentToModify.ReadIsolation(IsolationLevel::UpdLock);
            if BETFNFashionDocumentToModify.Get(BETFNFashionDocument."Entry No.") and not BETFNFashionDocumentToModify."BET F2W Sync with WAIR" then begin
                BETFNFashionDocumentToModify.Validate("BET F2W Sync with WAIR", true);
                BETFNFashionDocumentToModify.Modify(false);
            end;
        end;
    end;

    local procedure CreateImageWRGFromFashionDocument(var ImageWRG: Record "Image WRG"; var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        case BETFNFashionDocument."Source Table" of
            Database::Item:
                FillImageBufferForItem(ImageWRG, BETFNFashionDocument);
            Database::"BET FN Colours Assigned":
                FillImageBufferForItemColour(ImageWRG, BETFNFashionDocument);
        end;
    end;

    local procedure FashionDocumentSetFilters(FullLoad: Boolean; SendUrl: Boolean; var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        if not FullLoad then begin
            BETFNFashionDocument.SetCurrentKey("BET F2W Sync with WAIR");
            BETFNFashionDocument.SetRange("BET F2W Sync with WAIR", false);
        end;
        BETFNFashionDocument.SetFilter("Source Table", '%1|%2', Database::Item, Database::"BET FN Colours Assigned");
        if SendUrl then
            BETFNFashionDocument.SetRange("Storage Type Ex", BETFNFashionDocument."Storage Type Ex"::URL)
        else
            BETFNFashionDocument.SetFilter("Storage Type Ex", '<>%1', BETFNFashionDocument."Storage Type Ex"::URL);
    end;

    local procedure FillImageWRGFromAzBlobBase64(var ImageWRG: Record "Image WRG"; var BETFNFashionDocument: Record "BET FN Fashion Document"; var Base64Convert: Codeunit "Base64 Convert"; var InStr: InStream; var OutStr: OutStream; var Base64Text: Text)
    var
        BETFNAzureBlobStorageMgt: Codeunit "BET FN FN Doc Az Blob Stor. Ex";
        TempBlob: Codeunit "Temp Blob";
    begin
        BETFNAzureBlobStorageMgt.FetchFileFromRemote(BETFNFashionDocument, TempBlob);
        TempBlob.CreateInStream(InStr);
        Base64Text := Base64Convert.ToBase64(InStr);

        ImageWRG.Validate("Format Type", ImageWRG."Format Type"::Base64);
        ImageWRG.Base64.CreateOutStream(OutStr);
        Base64Convert.FromBase64(Base64Text, OutStr);
    end;

    local procedure FillImageWRGFromMediaBase64(var ImageWRG: Record "Image WRG"; var BETFNFashionDocument: Record "BET FN Fashion Document"; var TenantMedia: Record "Tenant Media"; var Base64Convert: Codeunit "Base64 Convert"; var InStr: InStream; var OutStr: OutStream; var Base64Text: Text)
    begin
        if not IsNullGuid(BETFNFashionDocument.Media.MediaId()) and TenantMedia.Get(BETFNFashionDocument.Media.MediaId()) then begin
            TenantMedia.CalcFields(Content);
            TenantMedia.Content.CreateInStream(InStr);
            Base64Text := Base64Convert.ToBase64(InStr);

            ImageWRG.Validate("Format Type", ImageWRG."Format Type"::Base64);
            ImageWRG.Base64.CreateOutStream(OutStr);
            Base64Convert.FromBase64(Base64Text, OutStr);
        end;
    end;

    local procedure FillImageWRGFromURL(var ImageWRG: Record "Image WRG"; var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        ImageWRG.Validate("Format Type", ImageWRG."Format Type"::Url);
        ImageWRG.Validate(URL, CopyStr(BETFNFashionDocument."Storage Pointer", 1, MaxStrLen(ImageWRG.URL)));
    end;

    local procedure GetWAIRAttachmentType(var BETFNFashionDocument: Record "BET FN Fashion Document"; var BETFNAttachmentType: Record "BET FN Attachment Type")
    var
        WAIRAttachmentTypeNotFoundErr: Label 'WAIR Attachment Type not found for the given BET FN Attachment Type %1.', Comment = '%1 FN Attachment Type';
    begin
        BETFNFashionDocument.TestField("Attachment Type");

        // BETFNAttachmentType.SetLoadFields("WAIR Attachment Type"); // TODO 51287
        if not BETFNAttachmentType.Get(BETFNFashionDocument."Attachment Type") then
            Error(WAIRAttachmentTypeNotFoundErr, BETFNFashionDocument."Attachment Type");
    end;

    local procedure FillImageBufferForItem(var ImageWRG: Record "Image WRG"; var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNColour: Record "BET FN Colour";
        ColorId: Guid;
        EmptyGUID: Guid;
    begin
        ColorId := EmptyGUID;

        BETFNColour.SetLoadFields(SystemId);
        if (BETFNFashionDocument."Colour Code" <> '') and
            BETFNColour.Get(BETFNFashionDocument."Colour Code")
        then
            ColorId := BETFNColour.SystemId;

        FillImageBuffer(ImageWRG, BETFNFashionDocument, BETFNFashionDocument."Source SystemId", ColorId);
    end;

    local procedure FillImageBufferForItemColour(var ImageWRG: Record "Image WRG"; var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        Item: Record Item;
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ColorId: Guid;
        EmptyGUID: Guid;
    begin
        ColorId := EmptyGUID;

        Item.SetLoadFields(SystemId);
        BETFNColour.SetLoadFields(SystemId);
        BETFNColoursAssigned.SetLoadFields("Colour Code", "Item No.");
        if BETFNColoursAssigned.GetBySystemId(BETFNFashionDocument."Source SystemId") and
            Item.Get(BETFNColoursAssigned."Item No.") and
            BETFNColour.Get(BETFNColoursAssigned."Colour Code")
        then begin
            ColorId := BETFNColour.SystemId;
            FillImageBuffer(ImageWRG, BETFNFashionDocument, Item.SystemId, ColorId);
        end;
    end;
    #endregion Images

    local procedure CommitAndLogExport(var WAIREventLog: Record "WAIR Event Log"; IsSuccessful: Boolean; TotalRecords: Integer; ExportFailedMessage: Text)
    var
        SuppressCommit: Boolean;
        HideMessage: Boolean;
    begin
        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, TotalRecords);

        OnBeforeCommitExport(SuppressCommit, HideMessage);
        if not SuppressCommit then
            Commit();  // Make sure to commit the transaction after all data is sent

        if not IsSuccessful and not HideMessage then
            Message(ExportFailedMessage);
    end;

    var
        WAIRManagement: Codeunit "WAIR Management";
        WAIRInterfaceType: Enum "WAIR Interface Type";
        WAIRTransactionType: Enum "WAIR Transaction Type";
        WAIREventType: Enum "WAIR Event Type";
        WAIRDataType: Enum "WAIR Data Type";
        WAIRResult: Enum "WAIR Result";

    #region Integration Events
    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportBrands(var IsHandled: Boolean; FullLoad: Boolean; var BrandWRG: Record "Brand WRG")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportMerchandiseCategories(var IsHandled: Boolean; FullLoad: Boolean; var MerchandiseCategoryWRG: Record "Merchandise Category WRG")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportCollections(var IsHandled: Boolean; FullLoad: Boolean; var CollectionWRG: Record "Collection WRG")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportColors(var IsHandled: Boolean; FullLoad: Boolean; var ColorWRG: Record "Color WRG")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportUnitsOfMeasure(var IsHandled: Boolean; FullLoad: Boolean; var UnitOfMeasureWRG: Record "Unit Of Measure WRG")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportMaterials(var IsHandled: Boolean; FullLoad: Boolean; var MaterialWRG: Record "Material WRG")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportSeasons(var IsHandled: Boolean; FullLoad: Boolean; var SeasonWRG: Record "Season WRG")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportSizes(var IsHandled: Boolean; FullLoad: Boolean; var SizeWRG: Record "Size WRG")
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportItems(var IsHandled: Boolean; var ItemWRG: Record "Item WRG" temporary; var ItemAttributeWRG: Record "Item Attribute WRG" temporary; var ItemStyleAttributeWRG: Record "Item Style Attribute WRG" temporary; var ItemStockKeepingUnitWRG: Record "Item Stock Keeping Unit WRG" temporary; var ItemSkuBarcodeWRG: Record "Item Sku Barcode WRG" temporary; var ItemCategoryWRG: Record "Item Category WRG" temporary; var ItemUnitOfMeasureWRG: Record "Item Unit Of Measure WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBuildSizeCode(var IsHandled: Boolean; var BETFNSizesAssigned: Record "BET FN Sizes Assigned"; var SizeCode: Code[50])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportLocations(var IsHandled: Boolean; FullLoad: Boolean; var LocationWRG: Record "Location WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportImages(var IsHandled: Boolean; var ImageWRG: Record "Image WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportItemsOnBeforeFindItems(var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportImagesOnBeforeFindFashionDocuments(var BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportLocationsOnBeforeFindLocations(var Location: Record Location)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportLocationsOnBeforeInsertLocationBuffer(Location: Record Location; var LocationWRG: Record "Location WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateItemBufferOnBeforeInsertItemBuffer(Item: Record Item; var ItemWRG: Record "Item WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateItemStockKeepingUnitBufferOnBeforeInsertItemStockKeepingUnitBuffer(ItemVariant: Record "Item Variant"; var ItemStockKeepingUnitWRG: Record "Item Stock Keeping Unit WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateItemSKUBarCodeBufferOnBeforeInsertItemSKUBarCodeBuffer(ItemReference: Record "Item Reference"; var ItemSkuBarcodeWRG: Record "Item Sku Barcode WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateItemUnitOfMeasureBufferOnBeforeInsertItemUnitOfMeasureBuffer(ItemUnitOfMeasure: Record "Item Unit of Measure"; var ItemUnitOfMeasureWRG: Record "Item Unit Of Measure WRG" temporary)
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnExportSizesOnBeforeInsertSizeBuffer(BETFNSizesAssigned: Record "BET FN Sizes Assigned"; var SizeWRG: Record "Size WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportSeasonsOnBeforeInsertSeasonBuffer(BETFNSeason: Record "BET FN Season"; var SeasonWRG: Record "Season WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportMaterialsOnBeforeInsertMaterialBuffer(BETFNMaterial: Record "BET FN Material"; var MaterialWRG: Record "Material WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportUnitsOfMeasureOnBeforeInsertUnitOfMeasureBuffer(UnitofMeasure: Record "Unit of Measure"; var UnitOfMeasureWRG: Record "Unit Of Measure WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportColorsOnBeforeInsertColorBuffer(BETFNColour: Record "BET FN Colour"; var ColorWRG: Record "Color WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportCollectionsOnBeforeInsertCollectionBuffer(BETFNCollectionHeader: Record "BET FN Collection Header"; var CollectionWRG: Record "Collection WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportMerchandiseCategoriesOnBeforeInsertItemCategoryBuffer(ItemCategory: Record "Item Category"; var MerchandiseCategoryWRG: Record "Merchandise Category WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportMerchandiseCategoriesOnBeforeInsertMainWaregroupBuffer(BETFNMainWaregroup: Record "BET FN Main Waregroup"; var MerchandiseCategoryWRG: Record "Merchandise Category WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportMerchandiseCategoriesOnBeforeInsertDivisionBuffer(BETFNDivision: Record "BET FN Division"; var MerchandiseCategoryWRG: Record "Merchandise Category WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportBrandsOnBeforeInsertBrandBuffer(BETFNBrand: Record "BET FN Brand"; var BrandWRG: Record "Brand WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportStockTargets(var IsHandled: Boolean; FullLoad: Boolean; var StockTargetWRG: Record "Stock Target WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportStockTargetsOnBeforeFindKeepInStock(var KeepInStockQty: Record "BET FN Keep In Stock Qties")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportStockTargetsOnBeforeInsertStockTargetBuffer(KeepInStockQty: Record "BET FN Keep In Stock Qties"; var StockTargetWRG: Record "Stock Target WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCommitExport(var SuppressCommit: Boolean; var HideMessage: Boolean)
    begin
    end;
    #endregion Integration Events
}
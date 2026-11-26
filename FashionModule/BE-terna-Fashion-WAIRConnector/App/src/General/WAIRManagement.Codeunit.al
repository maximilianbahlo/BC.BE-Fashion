namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Vendor;
using System.Utilities;

/// <summary>
/// WAIR Management codeunit that contains helper methods and event log management for WAIR synchronization. 
/// </summary>
codeunit 5241089 "WAIR Management"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Brand" = rm,
        tabledata "BET FN Collection Header" = rm,
        tabledata "BET FN Collection Themes" = rm,
        tabledata "BET FN Colour" = rm,
        tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Division" = rm,
        tabledata "BET FN Fashion Document" = rm,
        tabledata "BET FN Main Waregroup" = rm,
        tabledata "BET FN Season" = rm,
        tabledata "BET FN Sizes Assigned" = rm,
        tabledata Item = rm,
        tabledata "Item Category" = rm,
        tabledata "Item Variant" = r,
        tabledata Location = rm,
        tabledata Vendor = r,
        tabledata "WAIR Event Log" = rim;

    #region Helper Methods
    internal procedure GetLocationSystemId(LocationCode: Code[10]): Guid
    var
        Location: Record Location;
    begin
        Location.SetLoadFields(Code, SystemId);
        if Location.Get(LocationCode) then
            exit(Location.SystemId);
    end;

    internal procedure GetItemVariantSystemId(ItemNo: Code[20]; VariantCode: Code[10]): Guid
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.SetLoadFields("Item No.", Code, SystemId);
        if ItemVariant.Get(ItemNo, VariantCode) then
            exit(ItemVariant.SystemId);
    end;

    internal procedure GetItemColourSystemId(ItemNo: Code[20]; ColourCode: Code[35]): Guid
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
    begin
        ColoursAssigned.SetLoadFields("Item No.", "Colour Code", SystemId);
        if ColoursAssigned.Get(ItemNo, ColourCode) then
            exit(ColoursAssigned.SystemId);
    end;

    internal procedure GetSizeAssignedSystemId(SizeRun: Code[10]; SizeCode: Code[10]): Guid
    var
        SizesAssigned: Record "BET FN Sizes Assigned";
    begin
        SizesAssigned.SetLoadFields("Size Run", "Size", SystemId);
        if SizesAssigned.Get(SizeRun, SizeCode) then
            exit(SizesAssigned.SystemId);
    end;

    internal procedure GetColourSystemId(ColourCode: Code[35]): Guid
    var
        Colour: Record "BET FN Colour";
    begin
        Colour.SetLoadFields(Code, SystemId);
        if Colour.Get(ColourCode) then
            exit(Colour.SystemId);
    end;

    internal procedure GetSeasonSystemId(SeasonCode: Code[10]): Guid
    var
        Season: Record "BET FN Season";
    begin
        Season.SetLoadFields(Code, SystemId);
        if Season.Get(SeasonCode) then
            exit(Season.SystemId);
    end;

    internal procedure GetCollectionSystemId(CollectionCode: Code[20]): Guid
    var
        Collection: Record "BET FN Collection Header";
    begin
        Collection.SetLoadFields("No.", SystemId);
        if Collection.Get(CollectionCode) then
            exit(Collection.SystemId);
    end;

    internal procedure GetCollectionThemeSystemId(CollectionCode: Code[20]): Guid
    var
        Collection: Record "BET FN Collection Header";
        CollectionTheme: Record "BET FN Collection Themes";
    begin
        Collection.SetLoadFields("No.", SystemId, "Theme");
        CollectionTheme.SetLoadFields(Code, SystemId);
        if Collection.Get(CollectionCode) and CollectionTheme.Get(Collection."Theme") then
            exit(CollectionTheme.SystemId);
    end;

    internal procedure GetVendorSystemId(VendorNo: Code[20]): Guid
    var
        Vendor: Record Vendor;
    begin
        Vendor.SetLoadFields("No.", SystemId);
        if Vendor.Get(VendorNo) then
            exit(Vendor.SystemId);
    end;

    internal procedure GetBrandSystemId(BrandCode: Code[10]): Guid
    var
        Brand: Record "BET FN Brand";
    begin
        Brand.SetLoadFields(Code, SystemId);
        if Brand.Get(BrandCode) then
            exit(Brand.SystemId);
    end;

    internal procedure ResetMasterDataExportStatus(AskQuestion: Boolean)
    var
        Brand: Record "BET FN Brand";
        Collection: Record "BET FN Collection Header";
        Theme: Record "BET FN Collection Themes";
        Colour: Record "BET FN Colour";
        Division: Record "BET FN Division";
        FashionDocs: Record "BET FN Fashion Document";
        MainWaregroup: Record "BET FN Main Waregroup";
        Season: Record "BET FN Season";
        SizesAssigned: Record "BET FN Sizes Assigned";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        Location: Record Location;
        ConfirmMgt: Codeunit "Confirm Management";
        ConfirmQst: Label 'Do you really want to reset the synchronization status for all master data? This action cannot be undone.';
    begin
        if AskQuestion then
            if not ConfirmMgt.GetResponse(ConfirmQst) then
                exit;

        Brand.Reset();
        Brand.SetCurrentKey("BET F2W Sync with WAIR");
        Brand.SetRange("BET F2W Sync with WAIR", true);
        Brand.ModifyAll("BET F2W Sync with WAIR", false, false);

        Collection.Reset();
        Collection.SetCurrentKey("BET F2W Sync with WAIR");
        Collection.SetRange("BET F2W Sync with WAIR", true);
        Collection.ModifyAll("BET F2W Sync with WAIR", false, false);

        Theme.Reset();
        Theme.SetCurrentKey("BET F2W Sync with WAIR");
        Theme.SetRange("BET F2W Sync with WAIR", true);
        Theme.ModifyAll("BET F2W Sync with WAIR", false, false);

        Colour.Reset();
        Colour.SetCurrentKey("BET F2W Sync with WAIR");
        Colour.SetRange("BET F2W Sync with WAIR", true);
        Colour.ModifyAll("BET F2W Sync with WAIR", false, false);

        Division.Reset();
        Division.SetCurrentKey("BET F2W Sync with WAIR");
        Division.SetRange("BET F2W Sync with WAIR", true);
        Division.ModifyAll("BET F2W Sync with WAIR", false, false);

        FashionDocs.Reset();
        FashionDocs.SetCurrentKey("BET F2W Sync with WAIR");
        FashionDocs.SetRange("BET F2W Sync with WAIR", true);
        FashionDocs.ModifyAll("BET F2W Sync with WAIR", false, false);

        MainWaregroup.Reset();
        MainWaregroup.SetCurrentKey("BET F2W Sync with WAIR");
        MainWaregroup.SetRange("BET F2W Sync with WAIR", true);
        MainWaregroup.ModifyAll("BET F2W Sync with WAIR", false, false);

        Season.Reset();
        Season.SetCurrentKey("BET F2W Sync with WAIR");
        Season.SetRange("BET F2W Sync with WAIR", true);
        Season.ModifyAll("BET F2W Sync with WAIR", false, false);

        SizesAssigned.Reset();
        SizesAssigned.SetCurrentKey("BET F2W Sync with WAIR");
        SizesAssigned.SetRange("BET F2W Sync with WAIR", true);
        SizesAssigned.ModifyAll("BET F2W Sync with WAIR", false, false);

        Item.Reset();
        Item.SetCurrentKey("BET F2W Sync with WAIR");
        Item.SetRange("BET F2W Sync with WAIR", true);
        Item.ModifyAll("BET F2W Sync with WAIR", false, false);

        ItemCategory.Reset();
        ItemCategory.SetCurrentKey("BET F2W Sync with WAIR");
        ItemCategory.SetRange("BET F2W Sync with WAIR", true);
        ItemCategory.ModifyAll("BET F2W Sync with WAIR", false, false);

        Location.Reset();
        Location.SetCurrentKey("BET F2W Sync with WAIR");
        Location.SetRange("BET F2W Sync with WAIR", true);
        Location.ModifyAll("BET F2W Sync with WAIR", false, false);
    end;
    #endregion

    #region Event Log
    internal procedure InitEventLog(var WAIREventJournal: Record "WAIR Event Log"; InterfaceType: Enum "WAIR Interface Type"; EventType: Enum "WAIR Event Type"; DataType: Enum "WAIR Data Type"; WairTransactionType: Enum "WAIR Transaction Type")
    var
        SeqNoMgt: Codeunit "Sequence No. Mgt.";
    begin
        WAIREventJournal.Init();
        WAIREventJournal.Validate("Entry No.", SeqNoMgt.GetNextSeqNo(Database::"WAIR Event Log"));
        WAIREventJournal.Validate("Interface Type", InterfaceType);
        WAIREventJournal.Validate("Event Type", EventType);
        WAIREventJournal.Validate("Data Type", DataType);
        WAIREventJournal.Validate("Transaction Type", WairTransactionType);
        WAIREventJournal.Validate("Started at", CurrentDateTime());
        WAIREventJournal.Insert(false);
    end;

    internal procedure FinishEventLog(var WAIREventJournal: Record "WAIR Event Log"; Result: Enum "WAIR Result"; NoOfRecords: Integer)
    begin
        WAIREventJournal.Validate("Ended at", CurrentDateTime());
        WAIREventJournal.Validate("WAIR Result", Result);
        WAIREventJournal.Validate("No. of Records", NoOfRecords);
        WAIREventJournal.Modify(false);
    end;
    #endregion
}
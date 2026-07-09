namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Foundation.NoSeries;
using Microsoft.Foundation.UOM;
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
        tabledata "BET FN Brand" = m,
        tabledata "BET FN Collection Header" = m,
#pragma warning disable AL0432
        tabledata "BET FN Collection Themes" = m,
#pragma warning restore AL0432
        tabledata "BET FN Colour" = m,
        tabledata "BET FN Division" = m,
        tabledata "BET FN Fashion Document" = m,
        tabledata "BET FN Main Waregroup" = m,
        tabledata "BET FN Material" = m,
        tabledata "BET FN Season" = rm,
        tabledata "BET FN Sizes Assigned" = m,
        tabledata Item = m,
        tabledata "Item Category" = m,
        tabledata "Item Variant" = r,
        tabledata Location = rm,
        tabledata "Unit of Measure" = m,
        tabledata Vendor = r,
        tabledata "WAIR Event Log" = im;

    #region Helper Methods
    internal procedure GetLocationSystemId(LocationCode: Code[10]): Guid
    var
        Location: Record Location;
    begin
        Location.SetLoadFields("Code", SystemId);
        if Location.Get(LocationCode) then
            exit(Location.SystemId);
    end;

    internal procedure GetItemVariantSystemId(ItemNo: Code[20]; VariantCode: Code[10]): Guid
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.SetLoadFields("Item No.", "Code", SystemId);
        if ItemVariant.Get(ItemNo, VariantCode) then
            exit(ItemVariant.SystemId);
    end;

    internal procedure GetSeasonSystemId(SeasonCode: Code[10]): Guid
    var
        Season: Record "BET FN Season";
    begin
        Season.SetLoadFields("Code", SystemId);
        if Season.Get(SeasonCode) then
            exit(Season.SystemId);
    end;

    internal procedure GetVendorSystemId(VendorNo: Code[20]): Guid
    var
        Vendor: Record Vendor;
    begin
        Vendor.SetLoadFields("No.", SystemId);
        if Vendor.Get(VendorNo) then
            exit(Vendor.SystemId);
    end;

    internal procedure ResetMasterDataExportStatus(AskQuestion: Boolean)
    var
        Brand: Record "BET FN Brand";
        Collection: Record "BET FN Collection Header";
        Colour: Record "BET FN Colour";
        Division: Record "BET FN Division";
        FashionDocs: Record "BET FN Fashion Document";
        MainWaregroup: Record "BET FN Main Waregroup";
        Material: Record "BET FN Material";
        Season: Record "BET FN Season";
        SizesAssigned: Record "BET FN Sizes Assigned";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        Location: Record Location;
        UnitOfMeasure: Record "Unit of Measure";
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

        Material.Reset();
        Material.SetCurrentKey("BET F2W Sync with WAIR");
        Material.SetRange("BET F2W Sync with WAIR", true);
        Material.ModifyAll("BET F2W Sync with WAIR", false, false);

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

        UnitOfMeasure.Reset();
        UnitOfMeasure.SetCurrentKey("BET F2W Sync with WAIR");
        UnitOfMeasure.SetRange("BET F2W Sync with WAIR", true);
        UnitOfMeasure.ModifyAll("BET F2W Sync with WAIR", false, false);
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
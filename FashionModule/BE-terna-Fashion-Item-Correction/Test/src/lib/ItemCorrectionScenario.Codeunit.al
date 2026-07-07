namespace BeTerna.Fashion.Inventory.ItemCorrection.Test;

using BeTerna.Fashion.Inventory.ItemCorrection;
using BeTerna.Core.FeatureKey;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Transfer;
using Microsoft.Purchases.Vendor;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;

codeunit 91002 "Item Correction Scenario"
{
    Access = Internal;

    var
        Assert: Codeunit Assert;
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
        FeatureKeyFacade: Codeunit "Feature Key Facade";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";

    procedure EnableItemCorrection()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Item Correction", false);

        if BETFNFashionSetup.Get() then
            if BETFNFashionSetup."Use Item Correction" then
                exit;

        BETFNFashionSetup.Validate("Use Item Correction", true);
        BETFNFashionSetup.Modify(true);
    end;

    procedure PrepareItemCategoryForItem(var ItemCategory: Record "Item Category"; Item: Record Item)
    var
        ItemCategoryRecRef: RecordRef;
        Changed: Boolean;
    begin
        ItemCategoryRecRef.GetTable(ItemCategory);

        ApplyDefaultField(ItemCategoryRecRef, 5407702, Item."Gen. Prod. Posting Group", Changed);
        ApplyDefaultField(ItemCategoryRecRef, 5407703, Item."Inventory Posting Group", Changed);
        ApplyDefaultField(ItemCategoryRecRef, 5407700, Item."Gen. Prod. Posting Group", Changed);
        ApplyDefaultField(ItemCategoryRecRef, 5407701, Item."Inventory Posting Group", Changed);
        ApplyDefaultField(ItemCategoryRecRef, 5407704, Item."Tax Group Code", Changed);
        ApplyDefaultField(ItemCategoryRecRef, 5407706, Item."VAT Prod. Posting Group", Changed);
        ApplyDefaultField(ItemCategoryRecRef, 5407705, Item."Costing Method", Changed);
        ApplyDefaultField(ItemCategoryRecRef, 5407707, Item."Costing Method", Changed);

        if not Changed then
            exit;

        ItemCategoryRecRef.Modify(true);
        ItemCategoryRecRef.SetTable(ItemCategory);
    end;

    procedure CreateItemWithPreparedItemCategories(var Item: Record Item; var OldItemCategory: Record "Item Category"; var NewItemCategory: Record "Item Category"; var OldItemCategoryCode: Code[20]; var NewItemCategoryCode: Code[20])
    begin
        LibraryInventory.CreateItem(Item);
        LibraryInventory.CreateItemCategory(OldItemCategory);
        LibraryInventory.CreateItemCategory(NewItemCategory);
        PrepareItemCategoryForItem(OldItemCategory, Item);
        PrepareItemCategoryForItem(NewItemCategory, Item);

        OldItemCategoryCode := OldItemCategory.Code;
        NewItemCategoryCode := NewItemCategory.Code;

        Item.Validate("Item Category Code", OldItemCategoryCode);
        Item.Modify(true);
    end;

    procedure ChangeItemCategoryAndProcessCorrection(var Item: Record Item; OldItemCategoryCode: Code[20]; NewItemCategoryCode: Code[20])
    begin
        Item.Validate("Item Category Code", NewItemCategoryCode);
        Item.Modify(true);
        ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("Item Category Code"), OldItemCategoryCode, NewItemCategoryCode);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
    end;

    procedure CreateSalesLineForItem(var SalesLine: Record "Sales Line"; ItemNo: Code[20]; ItemCategoryCode: Code[20])
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
    begin
        LibrarySales.CreateCustomer(Customer);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, Customer."No.");
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, ItemNo, 1);
        SalesLine.Validate("Item Category Code", ItemCategoryCode);
        SalesLine.Modify(true);
    end;

    procedure CreatePurchaseLineForItem(var PurchaseLine: Record "Purchase Line"; ItemNo: Code[20]; ItemCategoryCode: Code[20])
    var
        PurchaseHeader: Record "Purchase Header";
        Vendor: Record Vendor;
    begin
        LibraryPurchase.CreateVendor(Vendor);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, Vendor."No.");
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, ItemNo, 1);
        if ItemCategoryCode <> '' then begin
            PurchaseLine.Validate("Item Category Code", ItemCategoryCode);
            PurchaseLine.Modify(true);
        end;
    end;

    procedure CreatePurchaseLineForItemVariant(var PurchaseLine: Record "Purchase Line"; ItemVariant: Record "Item Variant"; Description: Text[100]; Description2: Text[50])
    begin
        CreatePurchaseLineForItem(PurchaseLine, ItemVariant."Item No.", '');
        PurchaseLine.Validate("Variant Code", ItemVariant.Code);
        PurchaseLine.Validate(Description, Description);
        PurchaseLine.Validate("Description 2", Description2);
        PurchaseLine.Modify(true);
    end;

    procedure CreateTransferLineForItem(var TransferLine: Record "Transfer Line"; ItemNo: Code[20]; ItemCategoryCode: Code[20])
    var
        FromLocation: Record Location;
        InTransitLocation: Record Location;
        ToLocation: Record Location;
        TransferHeader: Record "Transfer Header";
    begin
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        LibraryWarehouse.CreateTransferHeader(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code);
        LibraryWarehouse.CreateTransferLine(TransferHeader, TransferLine, ItemNo, 1);
        TransferLine.Validate("Item Category Code", ItemCategoryCode);
        TransferLine.Modify(true);
    end;

    procedure CreateStockkeepingUnitForItem(var StockkeepingUnit: Record "Stockkeeping Unit"; ItemNo: Code[20]; VendorItemNo: Code[50])
    var
        Location: Record Location;
    begin
        LibraryWarehouse.CreateLocation(Location);
        StockkeepingUnit.Init();
        StockkeepingUnit.Validate("Location Code", Location.Code);
        StockkeepingUnit.Validate("Item No.", ItemNo);
        StockkeepingUnit.Validate("Vendor Item No.", VendorItemNo);
        StockkeepingUnit.Insert(true);
    end;

    procedure ClearOpenCorrectionEntries(ItemNo: Code[20])
    var
        ItemCorrectionEntry: Record "Item Correction Entry";
    begin
        ItemCorrectionEntry.SetRange("Item No.", ItemNo);
        ItemCorrectionEntry.SetRange("Correction Done", false);
        ItemCorrectionEntry.DeleteAll(false);
    end;

    procedure AssertNoOpenCorrectionEntries(ItemNo: Code[20])
    var
        ItemCorrectionEntry: Record "Item Correction Entry";
    begin
        ItemCorrectionEntry.SetRange("Item No.", ItemNo);
        ItemCorrectionEntry.SetRange("Correction Done", false);
        Assert.IsTrue(ItemCorrectionEntry.IsEmpty(), 'No open correction entries should exist.');
    end;

    procedure RandomCode50(): Code[50]
    begin
        exit(CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, 50));
    end;

    local procedure ApplyDefaultField(var ItemCategoryRecRef: RecordRef; FieldNo: Integer; NewValue: Variant; var Changed: Boolean)
    begin
        if SetFieldIfEmpty(ItemCategoryRecRef, FieldNo, NewValue) then
            Changed := true;
    end;

    local procedure SetFieldIfEmpty(var RecordRefInput: RecordRef; FieldNoInput: Integer; NewValue: Variant): Boolean
    var
        FieldRefInput: FieldRef;
    begin
        if not RecordRefInput.FieldExist(FieldNoInput) then
            exit(false);

        FieldRefInput := RecordRefInput.Field(FieldNoInput);
        if Format(FieldRefInput.Value()) <> '' then
            exit(false);

        if Format(NewValue) = '' then
            exit(false);

        FieldRefInput.Validate(NewValue);
        exit(true);
    end;
}
namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Inventory;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;

/// <summary>
/// This codeunit provides a library for creating scannable items for MDE tests.
///
/// Builds Item + Item Variant + a GTIN Item Reference, which is what
/// BET FN MDE General Mgt.WhatIsScanned classifies as
/// "BET FN MDE Scanned Value"::EAN and what
/// GetItemVariantFromItemReferenceBarcode resolves back to an Item Variant.
///
/// [FEATURE] [mde]
/// </summary>
codeunit 92135 MDEItemFactory
{
    Access = Public;

    var
        InventoryScenarioLib: Codeunit InventoryScenario;
        LibraryRandom: Codeunit "Library - Random";
        GTINPrefixTok: Label 'GTIN', Locked = true;

    /// <summary>
    /// Creates an item with a single variant and a scannable GTIN.
    /// </summary>
    /// <param name="Item">Receives the created item.</param>
    /// <param name="ItemVariant">Receives the created item variant.</param>
    /// <returns>The GTIN code that can be passed to the MDE scan field.</returns>
    procedure CreateItemWithVariantAndGTIN(var Item: Record Item; var ItemVariant: Record "Item Variant"): Code[20]
    begin
        InventoryScenarioLib.CreateItemWithSingleVariant(Item, ItemVariant);
        exit(CreateGTINForItemVariant(Item, ItemVariant));
    end;

    procedure CreateBarcodeReference(Item: Record Item; ItemVariant: Record "Item Variant"): Code[50]
    var
        ItemReference: Record "Item Reference";
        Assert: Codeunit Assert;
    begin
        ItemReference.Init();
        ItemReference.Validate("Item No.", Item."No.");
        ItemReference.Validate("Variant Code", ItemVariant.Code);
        ItemReference."Unit of Measure" := Item."Base Unit of Measure";
        ItemReference."Reference Type" := ItemReference."Reference Type"::"Bar Code";
        ItemReference."Reference Type No." := '';
        ItemReference."Reference No." := CopyStr('REF' + DelChr(Format(CreateGuid()), '=', '{}-') + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(ItemReference."Reference No."));
        ItemReference.Insert(true);
        Assert.AreEqual(50, StrLen(ItemReference."Reference No."), 'Barcode reference tests must use the full 50-character reference number.');
        exit(ItemReference."Reference No.");
    end;

    /// <summary>
    /// Adds a GTIN Item Reference for an existing item variant.
    /// </summary>
    /// <param name="Item">The item the reference belongs to.</param>
    /// <param name="ItemVariant">The variant the reference belongs to.</param>
    /// <returns>The generated GTIN code.</returns>
    procedure CreateGTINForItemVariant(Item: Record Item; ItemVariant: Record "Item Variant"): Code[20]
    var
        ItemReference: Record "Item Reference";
        GTINCode: Code[20];
    begin
        // Kept well under 20 characters: WhatIsScanned only evaluates the GTIN
        // branch for values with StrLen(Value) <= 20. Alphanumeric on purpose, so
        // the value cannot fall through to the Quantity branch (Evaluate to Decimal).
        GTINCode := CopyStr(GTINPrefixTok + UpperCase(LibraryRandom.RandText(10)), 1, MaxStrLen(GTINCode));

        ItemReference.Init();
        ItemReference.Validate("Item No.", Item."No.");
        ItemReference.Validate("Variant Code", ItemVariant.Code);
        ItemReference."Unit of Measure" := Item."Base Unit of Measure";
        ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
        ItemReference."Reference Type No." := '';
        ItemReference."Reference No." := GTINCode;
        ItemReference.Insert(true);

        exit(GTINCode);
    end;
}

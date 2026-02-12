namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry;

codeunit 5079381 "Item Fast Entry Create Item D" implements "I Item Fast Entry Item Creation"
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    procedure CheckData(ItemFastEntryItem: Record "Item Fast Entry Item"; var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary; CreateVendorColour: Boolean)
    var
        BETFNItFECreatDInt: Codeunit "IFE Create Item Default";
    begin
        BETFNItFECreatDInt.CheckData(ItemFastEntryItem, TempItemFastEntryColour, TempItemFastEntryVariant, CreateVendorColour);
    end;

    procedure CreateItem(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"): Code[20]
    var
        BETFNItFECreatDInt: Codeunit "IFE Create Item Default";
    begin
        exit(BETFNItFECreatDInt.CreateItem(ItemFastEntryItem, ItemFastEntryColour));
    end;

    procedure CreateColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]; CreateVendorColour: Boolean)
    var
        BETFNItFECreatDInt: Codeunit "IFE Create Item Default";
    begin
        BETFNItFECreatDInt.CreateColoursAssigned(ItemFastEntryItem, ItemFastEntryColour, ItemNo, CreateVendorColour);
    end;

    procedure CreateSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20])
    var
        BETFNItFECreatDInt: Codeunit "IFE Create Item Default";
    begin
        BETFNItFECreatDInt.CreateSizeRunsAssigned(ItemFastEntryItem, ItemFastEntryColour, ItemNo);
    end;

    procedure CreateVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]): Code[10]
    var
        BETFNItFECreatDInt: Codeunit "IFE Create Item Default";
    begin
        exit(BETFNItFECreatDInt.CreateVariant(ItemFastEntryItem, ItemFastEntryVariant, ItemNo));
    end;

    procedure CreateGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    var
        BETFNItFECreatDInt: Codeunit "IFE Create Item Default";
    begin
        BETFNItFECreatDInt.CreateGTIN(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode);
    end;

    procedure CreatePrices(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    var
        BETFNItFECreatDInt: Codeunit "IFE Create Item Default";
    begin
        BETFNItFECreatDInt.CreatePrices(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode);
    end;
}
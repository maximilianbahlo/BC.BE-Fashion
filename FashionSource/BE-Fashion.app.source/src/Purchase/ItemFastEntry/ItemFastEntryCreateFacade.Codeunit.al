namespace BeTerna.Fashion.ItemFastEntry;
using BeTerna.Fashion.Inventory.ItemFastEntry;
using BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry.Setup;
codeunit 5407540 "Item Fast Entry Create Facade"
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    procedure CheckData(ItemFastEntryItem: Record "Item Fast Entry Item"; var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary; CreateVendorColour: Boolean)
    begin
        ItemFastEntryCreationFactory().CheckData(ItemFastEntryItem, TempItemFastEntryColour, TempItemFastEntryVariant, CreateVendorColour);
    end;

    procedure CreateItem(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"): Code[20]
    begin
        exit(ItemFastEntryCreationFactory().CreateItem(ItemFastEntryItem, ItemFastEntryColour));
    end;

    procedure CreateColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]; CreateVendorColour: Boolean)
    begin
        ItemFastEntryCreationFactory().CreateColoursAssigned(ItemFastEntryItem, ItemFastEntryColour, ItemNo, CreateVendorColour);
    end;

    procedure CreateSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20])
    begin
        ItemFastEntryCreationFactory().CreateSizeRunsAssigned(ItemFastEntryItem, ItemFastEntryColour, ItemNo);
    end;

    procedure CreateVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]): Code[10]
    begin
        exit(ItemFastEntryCreationFactory().CreateVariant(ItemFastEntryItem, ItemFastEntryVariant, ItemNo));
    end;

    procedure CreateGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    begin
        ItemFastEntryCreationFactory().CreateGTIN(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode);
    end;

    procedure CreatePrices(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    begin
        ItemFastEntryCreationFactory().CreatePrices(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode);
    end;

    local procedure ItemFastEntryCreationFactory(): Interface "I Item Fast Entry Item Creation"
    var
        ItemFastEntrySetup: Record "Item Fast Entry Setup";
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.GetItemFastEntrySetup(ItemFastEntrySetup);
        exit(ItemFastEntrySetup."Item F. E. Creation Type");
    end;
}
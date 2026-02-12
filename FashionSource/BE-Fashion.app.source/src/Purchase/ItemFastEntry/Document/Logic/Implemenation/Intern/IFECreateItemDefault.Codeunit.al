namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

codeunit 5079389 "IFE Create Item Default"
{
    Access = Internal;

    trigger OnRun()
    begin
    end;

    procedure CheckData(ItemFastEntryItem: Record "Item Fast Entry Item"; var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary; CreateVendorColour: Boolean)
    var
        TempItemFastEntryColour2: Record "Item Fast Entry Colour" temporary;
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.CheckItemFields(ItemFastEntryItem);

        TempItemFastEntryColour2.Copy(TempItemFastEntryColour, true);
        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryColour2.Reset();
        TempItemFastEntryColour2.SetCurrentKey("Primary Key", "Colour Code", "Size Run Sorting Key");
        TempItemFastEntryColour2.SetRange("Primary Key", ItemFastEntryItem."Primary Key");
        TempItemFastEntryColour2.Find('-');    // must exist

        repeat
            ItemFastEntryMgt.CheckColourFields(TempItemFastEntryColour2, CreateVendorColour);

            TempItemFastEntryVariant2.Reset();
            TempItemFastEntryVariant2.SetCurrentKey("Primary Key", "Colour Code", "Size Run", "Sequence Size");
            TempItemFastEntryVariant2.SetRange("Primary Key", ItemFastEntryItem."Primary Key");
            TempItemFastEntryVariant2.SetRange("Colour Code", TempItemFastEntryColour2."Colour Code");
            TempItemFastEntryVariant2.SetRange("Size Run", TempItemFastEntryColour2."Size Run");
            TempItemFastEntryVariant2.SetRange("Create Variant", true);
            TempItemFastEntryVariant2.Find('-');    // must exist

            repeat
                ItemFastEntryMgt.CheckVariantFields(TempItemFastEntryVariant2);
            until TempItemFastEntryVariant2.Next() = 0;
        until TempItemFastEntryColour2.Next() = 0;
    end;

    procedure CreateItem(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"): Code[20]
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        exit(ItemFastEntryMgt.CallCreateItemsFromOrder(ItemFastEntryItem, ItemFastEntryColour));
    end;

    procedure CreateColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]; CreateVendorColour: Boolean)
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.CreateColoursAssigned(ItemFastEntryItem, ItemFastEntryColour, ItemNo, CreateVendorColour);
    end;

    procedure CreateSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20])
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.CreateSizeRunsAssigned(ItemFastEntryItem, ItemFastEntryColour, ItemNo);
    end;

    procedure CreateVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]): Code[10]
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        exit(ItemFastEntryMgt.CreateVariant(ItemFastEntryItem, ItemFastEntryVariant, ItemNo));
    end;

    procedure CreateGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.CreateGTIN(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode);
    end;

    procedure CreatePrices(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.CreatePrices(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode);
    end;
}
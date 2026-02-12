namespace BeTerna.Fashion.Inventory.ItemFastEntry;

using BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry.Setup;

codeunit 5079288 "Item Fast Entry Colour Facade"
{
    Access = Internal;

    procedure ValidateColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    begin
        ItemFastEntryColourFactory().ValidateColourCode(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateSizeFrom(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    begin
        ItemFastEntryColourFactory().ValidateSizeFrom(Rec, xRec, CurrFieldNo, TempItemFastEntryVariant);
    end;

    procedure ValidateSizeTo(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    begin
        ItemFastEntryColourFactory().ValidateSizeTo(Rec, xRec, CurrFieldNo, TempItemFastEntryVariant);
    end;

    procedure ValidateVendorColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    begin
        ItemFastEntryColourFactory().ValidateVendorColourCode(Rec, xRec, CurrFieldNo);
    end;

    procedure OnInsert(var Rec: Record "Item Fast Entry Colour")
    begin
        ItemFastEntryColourFactory().OnInsert(Rec);
    end;

    procedure OnDelete(var Rec: Record "Item Fast Entry Colour"; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    begin
        ItemFastEntryColourFactory().OnDelete(Rec, TempItemFastEntryVariant);
    end;

    procedure ValidateVendorColourDescription(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    begin
        ItemFastEntryColourFactory().ValidateVendorColourDescription(Rec, xRec, CurrFieldNo);
    end;

    local procedure ItemFastEntryColourFactory(): Interface "I Item Fast Entry Colour"
    var
        ItemFastEntrySetup: Record "Item Fast Entry Setup";
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.GetItemFastEntrySetup(ItemFastEntrySetup);
        exit(ItemFastEntrySetup."Item Fast Entry Item Type");
    end;
}
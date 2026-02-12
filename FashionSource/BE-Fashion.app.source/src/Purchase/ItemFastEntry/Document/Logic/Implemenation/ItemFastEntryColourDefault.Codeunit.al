namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry;

codeunit 5079287 "Item Fast Entry Colour Default" implements "I Item Fast Entry Colour"
{
    Access = Public;

    procedure ValidateColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    var
        BETFNItFEColDInt: Codeunit "IFE Colour Colour Default";
    begin
        BETFNItFEColDInt.ValidateColourCode(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateSizeFrom(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        BETFNItFEColDInt: Codeunit "IFE Colour Colour Default";
    begin
        BETFNItFEColDInt.ValidateSizeFrom(Rec, xRec, CurrFieldNo, TempItemFastEntryVariant);
    end;

    procedure ValidateSizeTo(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        BETFNItFEColDInt: Codeunit "IFE Colour Colour Default";
    begin
        BETFNItFEColDInt.ValidateSizeTo(Rec, xRec, CurrFieldNo, TempItemFastEntryVariant);
    end;

    procedure ValidateVendorColourCode(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    var
        BETFNItFEColDInt: Codeunit "IFE Colour Colour Default";
    begin
        BETFNItFEColDInt.ValidateVendorColourCode(Rec, xRec, CurrFieldNo);
    end;

    procedure ValidateVendorColourDescription(var Rec: Record "Item Fast Entry Colour"; var xRec: Record "Item Fast Entry Colour"; CurrFieldNo: Integer)
    var
        BETFNItFEColDInt: Codeunit "IFE Colour Colour Default";
    begin
        BETFNItFEColDInt.ValidateVendorColourDescription(Rec, xRec, CurrFieldNo);
    end;

    procedure OnInsert(var Rec: Record "Item Fast Entry Colour")
    var
        BETFNItFEColDInt: Codeunit "IFE Colour Colour Default";
    begin
        BETFNItFEColDInt.OnInsert(Rec);
    end;

    procedure OnDelete(var Rec: Record "Item Fast Entry Colour"; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        BETFNItFEColDInt: Codeunit "IFE Colour Colour Default";
    begin
        BETFNItFEColDInt.OnDelete(Rec, TempItemFastEntryVariant);
    end;
}
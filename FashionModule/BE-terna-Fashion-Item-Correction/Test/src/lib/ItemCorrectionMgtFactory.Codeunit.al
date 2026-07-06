namespace BeTerna.Fashion.Inventory.ItemCorrection.Test;

using BeTerna.Fashion.Inventory.ItemCorrection;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;

codeunit 90504 "Item Correction Mgt Factory"
{
    Access = Internal;

    var
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";

    procedure CreateCorrectionEntry(ItemNo: Code[20]; ChangeFieldNo: Integer; CorrectionDone: Boolean)
    var
        ItemCorrectionEntry: Record "Item Correction Entry";
    begin
        ItemCorrectionEntry.Init();
        ItemCorrectionEntry.Validate("Entry No.", SequenceNoMgt.GetNextSeqNo(Database::"Item Correction Entry"));
        ItemCorrectionEntry.Validate("Item No.", ItemNo);
        ItemCorrectionEntry.Validate("Change Field", ChangeFieldNo);
        ItemCorrectionEntry.Validate("Old Value", RandomCode20());
        ItemCorrectionEntry.Validate("New Value", RandomCode20());
        ItemCorrectionEntry.Validate("Correction Done", CorrectionDone);
        ItemCorrectionEntry.Insert(true);
    end;

    procedure CreateTempCorrectionEntry(var TempCorrectionEntry: Record "Item Correction Entry" temporary; ItemNo: Code[20]; ChangeFieldNo: Integer)
    begin
        TempCorrectionEntry.Init();
        TempCorrectionEntry."Entry No." := TempCorrectionEntry.Count() + 1;
        TempCorrectionEntry."Item No." := ItemNo;
        TempCorrectionEntry."Change Field" := ChangeFieldNo;
        TempCorrectionEntry.Insert(false);
    end;

    procedure InitializeItemForRecordRef(var TempItem: Record Item temporary; VendorItemNo: Code[50])
    begin
        TempItem.Init();
        TempItem."No." := RandomCode20();
        TempItem."Vendor Item No." := VendorItemNo;
    end;

    procedure RandomCode20(): Code[20]
    begin
        exit(CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, 20));
    end;

    procedure RandomCode50(): Code[50]
    begin
        exit(CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, 50));
    end;
}
namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Inventory;
using Microsoft.Inventory.Item;
/// <summary>
/// This codeunit provides a library for label print job related functionality.
/// 
/// [FEATURE] [label-print-job]
/// </summary>
codeunit 92024 "BET FN Library - Lbl Prnt Job"
{
    Access = Public;

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";

    procedure CreateLabelPrintJob(var BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
        Index: Integer;
        Quantity: Decimal;
    begin
        CreateLabelPrintJobHeader(BETFNLabelPrintJobHeader);

        for Index := 1 to 1 + LibraryRandom.RandInt(8) do begin
            BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
            Quantity := LibraryRandom.RandInt(10);
            CreateLabelPrintJobLine(BETFNLabelPrintJobLine, BETFNLabelPrintJobHeader, Item."No.", ItemVariant.Code, Quantity);
        end;
    end;

    procedure CreateLabelPrintJobHeader(var BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        BETFNLabelType: Record "BET FN Label Type";
        Printer: Text[250];
    begin
        CreateLabelType(BETFNLabelType);
        Printer := CopyStr(LibraryRandom.RandText(MaxStrLen(Printer)), 1, MaxStrLen(Printer));

        BETFNLabelPrintJobHeader.Init();
        BETFNLabelPrintJobHeader."No." := '';
        BETFNLabelPrintJobHeader.Insert(true);

        BETFNLabelPrintJobHeader.Validate("Label Type", BETFNLabelType.Code);
        BETFNLabelPrintJobHeader."Printer Name" := Printer;
        BETFNLabelPrintJobHeader.Modify();
    end;


    procedure CreateLabelPrintJobLine(var BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line"; BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header"; ItemNo: Code[20]; VariantCode: Code[10]; Quantity: Decimal)
    var
        RecordRef: RecordRef;
    begin
        BETFNLabelPrintJobLine.Init();
        BETFNLabelPrintJobLine."Document No." := BETFNLabelPrintJobHeader."No.";
        RecordRef.GetTable(BETFNLabelPrintJobLine);
        BETFNLabelPrintJobLine."Line No." := LibraryUtility.GetNewLineNo(RecordRef, BETFNLabelPrintJobLine.FieldNo("Line No."));

        BETFNLabelPrintJobLine.Validate("Item No.", ItemNo);
        BETFNLabelPrintJobLine.Validate("Variant Code", VariantCode);
        BETFNLabelPrintJobLine.Validate(Quantity, Quantity);
        BETFNLabelPrintJobLine.Insert();
    end;

    procedure ReleaseLabelPrintJob(var BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
    begin
        BETFNLabelPrintJobMgt.Release(BETFNLabelPrintJobHeader, true);
    end;

    procedure ReOpenLabelPrintJob(var BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
    begin
        BETFNLabelPrintJobMgt.ReOpen(BETFNLabelPrintJobHeader, true);
    end;

    procedure PrintLabelPrintJob(var BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
    begin
        BETFNLabelPrintJobMgt.PrintLabels(BETFNLabelPrintJobHeader, true);
        //LabelPrintJobMgt.Preview(LabelPrintJobHeader);
    end;

    /// <summary>
    /// Create Label Type.
    /// </summary>
    /// <param name="BETFNLabelType"></param>
    procedure CreateLabelType(var BETFNLabelType: Record "BET FN Label Type")
    begin
        BETFNLabelType.Init();
        BETFNLabelType.Code := LibraryUtility.GenerateRandomCode(BETFNLabelType.FieldNo(Code), Database::"BET FN Label Type");
        BETFNLabelType.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNLabelType.Description)), 1, 30);
        BETFNLabelType."Label Type Process" := Enum::"BET FN Label Type Process"::"Self printing";
        BETFNLabelType.Insert();
    end;
}
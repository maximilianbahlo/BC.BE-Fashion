codeunit 92024 "BET FN Library - Lbl Prnt Job"
{
    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";
        LibraryInventoryFN: Codeunit "BET FN Library - Inventory";

    procedure CreateLabelPrintJob(var LabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        LabelPrintJobLine: Record "BET FN Label Print Job Line";
        Index: Integer;
        Quantity: Decimal;
    begin
        CreateLabelPrintJobHeader(LabelPrintJobHeader);

        for Index := 1 to 1 + LibraryRandom.RandInt(8) do begin
            LibraryInventoryFN.CreateItemWithVariant(Item, ItemVariant);
            Quantity := LibraryRandom.RandInt(10);
            CreateLabelPrintJobLine(LabelPrintJobLine, LabelPrintJobHeader, Item."No.", ItemVariant.Code, Quantity);
        end;
    end;

    procedure CreateLabelPrintJobHeader(var LabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        LabelType: Record "BET FN Label Type";
        Printer: Text[250];
    begin
        // beterna THK 23.04.20
        CreateLabelType(LabelType);
        Printer := GetFirstPrinter();

        if Printer = '' then
            Printer := CopyStr(LibraryRandom.RandText(MaxStrLen(Printer)), 1, MaxStrLen(Printer));

        LabelPrintJobHeader.Init();
        LabelPrintJobHeader."No." := '';
        LabelPrintJobHeader.Insert(true);

        LabelPrintJobHeader.Validate("Label Type", LabelType.Code);
        LabelPrintJobHeader."Printer Name" := Printer;
        LabelPrintJobHeader.Modify();
    end;


    procedure CreateLabelPrintJobLine(var LabelPrintJobLine: Record "BET FN Label Print Job Line"; LabelPrintJobHeader: Record "BET FN Label Print Job Header"; ItemNo: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        RecRefR: RecordRef;
    begin
        // beterna THK 23.04.20
        LabelPrintJobLine.Init();
        LabelPrintJobLine."Document No." := LabelPrintJobHeader."No.";
        RecRefR.GetTable(LabelPrintJobLine);
        LabelPrintJobLine."Line No." := LibraryUtility.GetNewLineNo(RecRefR, LabelPrintJobLine.FieldNo("Line No."));

        LabelPrintJobLine.Validate("Item No.", ItemNo);
        LabelPrintJobLine.Validate("Variant Code", VariantCode_P);
        LabelPrintJobLine.Validate(Quantity, Quantity_P);
        LabelPrintJobLine.Insert();
    end;


    procedure ReleaseLabelPrintJob(var LabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt.Release(LabelPrintJobHeader, true);
    end;


    procedure ReOpenLabelPrintJob(var LabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt.ReOpen(LabelPrintJobHeader, true);
    end;


    procedure PrintLabelPrintJob(var LabelPrintJobHeader: Record "BET FN Label Print Job Header")
    var
        LabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
    begin
        LabelPrintJobMgt.PrintLabels(LabelPrintJobHeader, TRUE);
        //LabelPrintJobMgt.Preview(LabelPrintJobHeader);
    end;

    /// <summary>
    /// Create Label Type
    /// </summary>
    /// <param name="LabelType"></param>
    procedure CreateLabelType(var LabelType: Record "BET FN Label Type")
    begin
        LabelType.Init();
        LabelType.Code := LibraryUtility.GenerateRandomCode(LabelType.FieldNo(Code), DATABASE::"BET FN Label Type");
        LabelType.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(LabelType.Description)), 1, 30);
        LabelType.Process := LabelType.Process::"Self printing";
        LabelType.Insert();
    end;

    /// <summary>
    /// Find First Printer on the System
    /// </summary>
    /// <returns></returns>
    procedure GetFirstPrinter(): Text[250]
    var
        Printer: Record Printer;
    begin
        Printer.Reset();
        if Printer.FindFirst() then
            exit(Printer.ID)
        else
            exit('');
    end;
}


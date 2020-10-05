codeunit 92024 "Library - Label Print Job"
{

    trigger OnRun()
    begin
    end;

    var
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryRandom_GC: Codeunit "Library - Random";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";


    procedure CreateLabelPrintJob(var LabelPrintJobHeader_PT: Record "Label Print Job Header")
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        LabelPrintJobLine_LT: Record "Label Print Job Line";
        Index_L: Integer;
        Quantity_L: Decimal;
    begin
        CreateLabelPrintJobHeader(LabelPrintJobHeader_PT);

        for Index_L := 1 to 1 + LibraryRandom_GC.RandInt(8) do begin
            LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            Quantity_L := LibraryRandom_GC.RandInt(10);
            CreateLabelPrintJobLine(LabelPrintJobLine_LT, LabelPrintJobHeader_PT, Item_LT."No.", ItemVariant_LT.Code, Quantity_L);
        end;
    end;


    procedure CreateLabelPrintJobHeader(var LabelPrintJobHeader_PT: Record "Label Print Job Header")
    var
        LabelType_LT: Record "Label Type";
        Printer_L: Text[250];
    begin
        // beterna THK 23.04.20
        CreateLabelType(LabelType_LT);
        Printer_L := GetFirstPrinter();

        if Printer_L = '' then
            Printer_L := CopyStr(LibraryRandom_GC.RandText(MaxStrLen(Printer_L)), 1, MaxStrLen(Printer_L));

        LabelPrintJobHeader_PT.Init();
        LabelPrintJobHeader_PT."No." := '';
        LabelPrintJobHeader_PT.Insert(true);

        LabelPrintJobHeader_PT.Validate("Label Type", LabelType_LT.Code);
        LabelPrintJobHeader_PT."Printer Name" := Printer_L;
        LabelPrintJobHeader_PT.Modify();
    end;


    procedure CreateLabelPrintJobLine(var LabelPrintJobLine_PT: Record "Label Print Job Line"; LabelPrintJobHeader_PT: Record "Label Print Job Header"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        RecRef_LTR: RecordRef;
    begin
        // beterna THK 23.04.20
        LabelPrintJobLine_PT.Init();
        LabelPrintJobLine_PT."Document No." := LabelPrintJobHeader_PT."No.";
        RecRef_LTR.GetTable(LabelPrintJobLine_PT);
        LabelPrintJobLine_PT."Line No." := LibraryUtility_GC.GetNewLineNo(RecRef_LTR, LabelPrintJobLine_PT.FieldNo("Line No."));

        LabelPrintJobLine_PT.Validate("Item No.", ItemNo_P);
        LabelPrintJobLine_PT.Validate("Variant Code", VariantCode_P);
        LabelPrintJobLine_PT.Validate(Quantity, Quantity_P);
        LabelPrintJobLine_PT.Insert();
    end;


    procedure ReleaseLabelPrintJob(var LabelPrintJobHeader_PT: Record "Label Print Job Header")
    var
        LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
    begin
        LabelPrintJobMgt_LC.Release(LabelPrintJobHeader_PT, true);
    end;


    procedure ReOpenLabelPrintJob(var LabelPrintJobHeader_PT: Record "Label Print Job Header")
    var
        LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
    begin
        LabelPrintJobMgt_LC.ReOpen(LabelPrintJobHeader_PT, true);
    end;


    procedure PrintLabelPrintJob(var LabelPrintJobHeader_PT: Record "Label Print Job Header")
    var
        LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
    begin
        //LabelPrintJobMgt_LC.PrintLabels(LabelPrintJobHeader_PT,TRUE);
        LabelPrintJobMgt_LC.Preview(LabelPrintJobHeader_PT);
    end;


    procedure CreateLabelType(var LabelType_PT: Record "Label Type")
    begin
        // beterna THK 23.04.20
        // Create Label Type
        LabelType_PT.Init();
        LabelType_PT.Code := LibraryUtility_GC.GenerateRandomCode(LabelType_PT.FieldNo(Code), DATABASE::"Label Type");
        LabelType_PT.Description := CopyStr(LibraryRandom_GC.RandText(MaxStrLen(LabelType_PT.Description)), 1, 30);
        LabelType_PT.Process := LabelType_PT.Process::"Self printing";
        LabelType_PT.Insert();
    end;


    procedure GetFirstPrinter(): Text[250]
    var
        Printer_LT: Record Printer;
    begin
        // beterna THK 23.04.20
        // Find First Printer on the System
        Printer_LT.Reset();
        if Printer_LT.FindFirst() then
            exit(Printer_LT.ID)
        else
            exit('');
    end;
}


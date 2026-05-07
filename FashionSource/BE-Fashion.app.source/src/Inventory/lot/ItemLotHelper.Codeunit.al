namespace BeTerna.Fashion.Inventory.Lot;

using BeTerna.Fashion.Inventory.Lot.Document;
using Microsoft.Finance.Analysis;
using Microsoft.Foundation.Enums;
using Microsoft.Inventory.Item;

codeunit 5232701 "Item Lot Helper"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Lot Detail Line" = rmid,
                      tabledata "BET FN Lot Header" = rm,
                      tabledata "BET FN Lot Line" = rmid,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Size Runs Total" = r,
                      tabledata "BET FN Sizes Assigned" = rid,
                      tabledata "Item Variant" = rid;

    /// <summary>
    /// Checks if there are any default lot detail lines associated with the given lot header.
    /// </summary>
    /// <param name="BETFNLotHeader"></param>
    internal procedure CheckLotDetailLinesExist(BETFNLotHeader: Record "BET FN Lot Header")
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        SizeRunTypeChangeErr: Label 'You can not change the size run type or size run type code. There are still default lot lines with quantities.';
    begin
        BETFNLotDetailLine.Reset();
        BETFNLotDetailLine.SetRange("Item No.", BETFNLotHeader."Item No.");
        BETFNLotDetailLine.SetRange("Lot Code", BETFNLotHeader."Lot Code");
        if not BETFNLotDetailLine.IsEmpty() then
            Error(SizeRunTypeChangeErr);
    end;

    /// <summary>
    /// Checks if the size run type code is valid for the given lot header.
    /// </summary>
    /// <param name="BETFNLotHeader"></param>
    internal procedure CheckSizeRunTypeCode(BETFNLotHeader: Record "BET FN Lot Header")
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        Found: Boolean;
        SizeRunGroupMustBeAssignedToItemErr: Label 'Size run group is not assigned to item.';
    begin
        if BETFNLotHeader."Size Run Type Code" = '' then
            exit;

        case BETFNLotHeader."Size Run Type" of
            BETFNLotHeader."Size Run Type"::"Size Run Group":
                begin
                    BETFNSizeRunsAssigned.Reset();
                    BETFNSizeRunsAssigned.SetRange("Item No.", BETFNLotHeader."Item No.");
                    BETFNSizeRunsAssigned.SetAutoCalcFields("Size Run Group");
                    if BETFNSizeRunsAssigned.Find('-') then
                        repeat
                            Found := BETFNSizeRunsAssigned."Size Run Group" = BETFNLotHeader."Size Run Type Code";
                        until (BETFNSizeRunsAssigned.Next() = 0) or Found;

                    if not Found then
                        Error(SizeRunGroupMustBeAssignedToItemErr);
                end;
        end;
    end;

    /// <summary>
    /// Creates the lot matrix for the given lot header and associated records.
    /// </summary>
    /// <param name="BETFNLotHeader"></param>
    /// <param name="BETFNSizesAssigned"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="BETFNLotLine"></param>
    /// <param name="ShowOnlyRecordedVariants"></param>
    internal procedure CreateLotMatrix(BETFNLotHeader: Record "BET FN Lot Header";
                                       var BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                                       var ItemVariant: Record "Item Variant";
                                       var BETFNLotLine: Record "BET FN Lot Line";
                                       ShowOnlyRecordedVariants: Boolean)
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizesAssignedLoop: Record "BET FN Sizes Assigned";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        ItemVariantLoop: Record "Item Variant";
        SizeRunFilter: Text;
        NextLineNo: Integer;
        Sequence: Integer;
        SizeIsRecorded: Boolean;
    begin
        BETFNLotLine.Reset();
        if not BETFNLotLine.IsEmpty() then
            BETFNLotLine.DeleteAll();

        BETFNSizesAssigned.Reset();
        if not BETFNSizesAssigned.IsEmpty() then
            BETFNSizesAssigned.DeleteAll();

        ItemVariant.Reset();
        if not ItemVariant.IsEmpty() then
            ItemVariant.DeleteAll();

        Sequence := 0;

        if (BETFNLotHeader."Item No." = '') or (BETFNLotHeader."Lot Code" = '') then
            exit;

        if BETFNLotHeader."Size Run Type Code" = '' then
            exit;

        GetSizeRunFilter(BETFNLotHeader, SizeRunFilter);

        //Generate the size line
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run Group Sequence");
        BETFNSizeRunsAssigned.SetRange("Item No.", BETFNLotHeader."Item No.");
        BETFNSizeRunsAssigned.SetFilter("Size Run", SizeRunFilter);
        if BETFNSizeRunsAssigned.Find('-') then begin
            CreateItemLotLine(BETFNLotHeader,
                              BETFNLotLine."Item Lot Line Type"::Size,
                              '',
                              BETFNLotHeader."Size Run Type Code",
                              BETFNLotLine,
                              NextLineNo);
            repeat
                BETFNSizesAssignedLoop.Reset();
                BETFNSizesAssignedLoop.SetCurrentKey("Size Run", Sequence, Size);
                BETFNSizesAssignedLoop.SetRange("Size Run", BETFNSizeRunsAssigned."Size Run");
                if BETFNSizesAssignedLoop.Find('-') then
                    repeat
                        SizeIsRecorded := true;

                        if ShowOnlyRecordedVariants then begin
                            BETFNLotDetailLine.Reset();
                            BETFNLotDetailLine.SetRange("Item No.", BETFNLotHeader."Item No.");
                            BETFNLotDetailLine.SetRange("Lot Code", BETFNLotHeader."Lot Code");
                            BETFNLotDetailLine.SetRange("Size Run", BETFNSizesAssignedLoop."Size Run");
                            BETFNLotDetailLine.SetRange(Size, BETFNSizesAssignedLoop.Size);
                            SizeIsRecorded := not BETFNLotDetailLine.IsEmpty();
                        end;

                        if SizeIsRecorded then
                            if not BETFNSizesAssigned.Get(BETFNLotHeader."Size Run Type Code", BETFNSizesAssignedLoop.Size) then begin
                                BETFNSizesAssigned.Init();
                                BETFNSizesAssigned := BETFNSizesAssignedLoop;
                                BETFNSizesAssigned."Size Run" := BETFNLotHeader."Size Run Type Code";
                                BETFNSizesAssigned.Sequence := Sequence;
                                Sequence += 1;
                                BETFNSizesAssigned.Insert();
                            end;
                    until BETFNSizesAssignedLoop.Next() = 0;
            until BETFNSizeRunsAssigned.Next() = 0;
        end;

        //Generate the colour lines
        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", BETFNLotHeader."Item No.");
        if BETFNColoursAssigned.Find('-') then
            repeat
                BETFNSizeRunsAssigned.Reset();
                BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run Group Sequence");
                BETFNSizeRunsAssigned.SetRange("Item No.", BETFNColoursAssigned."Item No.");
                BETFNSizeRunsAssigned.SetFilter("Size Run", SizeRunFilter);
                if BETFNSizeRunsAssigned.Find('-') then
                    repeat
                        CreateItemLotLine(BETFNLotHeader,
                                          BETFNLotLine."Item Lot Line Type"::Quantity,
                                          BETFNColoursAssigned."Colour Code",
                                          BETFNSizeRunsAssigned."Size Run",
                                          BETFNLotLine,
                                          NextLineNo);

                        ItemVariantLoop.Reset();
                        ItemVariantLoop.SetRange("Item No.", BETFNColoursAssigned."Item No.");
                        ItemVariantLoop.SetRange("BET FN Colour", BETFNColoursAssigned."Colour Code");
                        ItemVariantLoop.SetRange("BET FN Size Run", BETFNSizeRunsAssigned."Size Run");
                        if ItemVariantLoop.Find('-') then
                            repeat
                                ItemVariant.Init();
                                ItemVariant := ItemVariantLoop;
                                ItemVariant.Insert();
                            until ItemVariantLoop.Next() = 0;
                    until BETFNSizeRunsAssigned.Next() = 0;

            until BETFNColoursAssigned.Next() = 0;

        if BETFNLotLine.FindFirst() then;
    end;

    /// <summary>
    /// Generates the size captions for the matrix entry based on the given parameters.
    /// </summary>
    /// <param name="BETFNLotHeader"></param>
    /// <param name="SizeRunFilter"></param>
    local procedure GetSizeRunFilter(BETFNLotHeader: Record "BET FN Lot Header"; var SizeRunFilter: Text)
    var
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
    begin
        Clear(SizeRunFilter);

        case BETFNLotHeader."Size Run Type" of
            BETFNLotHeader."Size Run Type"::"Size Run Group":
                begin
                    BETFNSizeRunsTotal.Reset();
                    BETFNSizeRunsTotal.SetCurrentKey("Size Run Group", "Size Run Group Sequence");
                    BETFNSizeRunsTotal.SetRange("Size Run Group", BETFNLotHeader."Size Run Type Code");
                    if BETFNSizeRunsTotal.Find('-') then
                        repeat
                            if SizeRunFilter <> '' then
                                SizeRunFilter += '|';
                            SizeRunFilter += BETFNSizeRunsTotal.Code;
                        until BETFNSizeRunsTotal.Next() = 0;
                end;
            BETFNLotHeader."Size Run Type"::"Size Run":
                SizeRunFilter := BETFNLotHeader."Size Run Type Code";
        end;
    end;

    /// <summary>
    /// Creates a new item lot line with the specified parameters.
    /// </summary>
    /// <param name="BETFNLotHeader"></param>
    /// <param name="LineType"></param>
    /// <param name="Colour"></param>
    /// <param name="SizeRun"></param>
    /// <param name="BETFNLotLine"></param>
    /// <param name="NextLineNo"></param>
    local procedure CreateItemLotLine(BETFNLotHeader: Record "BET FN Lot Header";
                                      LineType: Enum "Item Lot Line Type";
                                      Colour: Code[35];
                                      SizeRun: Code[10];
                                      var BETFNLotLine: Record "BET FN Lot Line";
                                      var NextLineNo: Integer)
    begin
        BETFNLotLine.Init();
        BETFNLotLine."Item No." := BETFNLotHeader."Item No.";
        BETFNLotLine."Lot Code" := BETFNLotHeader."Lot Code";
        BETFNLotLine."Item Lot Line Type" := LineType;
        BETFNLotLine.Colour := Colour;
        BETFNLotLine."Size Run Type Code" := BETFNLotHeader."Size Run Type Code";
        BETFNLotLine."Size Run" := SizeRun;
        NextLineNo += 10000;
        BETFNLotLine."Line No." := NextLineNo;
        BETFNLotLine.Insert();
    end;

    /// <summary>
    /// Calculates the lot line quantities based on the provided parameters.
    /// </summary>
    /// <param name="BETFNLotLine"></param>
    /// <param name="BETFNSizesAssigned"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="SizeSet"></param>
    /// <param name="VariantSet"></param>
    /// <param name="ValueSet"></param>
    internal procedure CalculateItemLotMatrixValues(BETFNLotLine: Record "BET FN Lot Line";
                                                    var BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                                                    var ItemVariant: Record "Item Variant";
                                                    var SizeSet: array[32] of Text[10];
                                                    var VariantSet: array[32] of Code[10];
                                                    var ValueSet: array[32] of Text)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        i: Integer;
    begin
        Clear(SizeSet);
        Clear(VariantSet);
        Clear(ValueSet);

        if (BETFNLotLine."Item No." = '') or (BETFNLotLine."Size Run" = '') then
            exit;

        BETFNFashionSetup.Get();

        CreateSizeArray(BETFNLotLine, BETFNSizesAssigned, ItemVariant, SizeSet, VariantSet);

        for i := 1 to ArrayLen(SizeSet) do
            case BETFNLotLine."Item Lot Line Type" of
                BETFNLotLine."Item Lot Line Type"::Size:
                    ValueSet[i] := SizeSet[i];
                BETFNLotLine."Item Lot Line Type"::Quantity:
                    if SizeSet[i] <> '' then
                        if VariantSet[i] = '' then
                            ValueSet[i] := BETFNFashionSetup."Symb. Invalid Variants Matrix"
                        else
                            if BETFNLotDetailLine.Get(BETFNLotLine."Item No.", BETFNLotLine."Lot Code", VariantSet[i]) then
                                ValueSet[i] := Format(BETFNLotDetailLine.Quantity);
            end;
    end;

    /// <summary>
    /// Creates an array of sizes and variants based on the provided lot line and sizes assigned.
    /// </summary>
    /// <param name="BETFNLotLine"></param>
    /// <param name="BETFNSizesAssigned"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="SizeSet"></param>
    /// <param name="VariantSet"></param>
    internal procedure CreateSizeArray(BETFNLotLine: Record "BET FN Lot Line";
                                       var BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                                       var ItemVariant: Record "Item Variant";
                                       var SizeSet: array[32] of Text[10];
                                       var VariantSet: array[32] of Code[10])
    var
        i: Integer;
    begin
        Clear(SizeSet);
        Clear(VariantSet);

        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetCurrentKey("Size Run", Sequence, Size);
        if BETFNSizesAssigned.Find('-') then
            repeat
                i += 1;
                SizeSet[i] := BETFNSizesAssigned.Size;

                if CheckVariantExist(BETFNLotLine, BETFNSizesAssigned.Size, ItemVariant) then
                    VariantSet[i] := ItemVariant.Code;
            until BETFNSizesAssigned.Next() = 0;

    end;

    /// <summary>
    /// Checks if there are any variants associated with the given lot line and size.
    /// </summary>
    /// <param name="BETFNLotLine"></param>
    /// <param name="Size"></param>
    /// <param name="ItemVariant"></param>
    /// <returns></returns>
    internal procedure CheckVariantExist(BETFNLotLine: Record "BET FN Lot Line"; Size: Code[10]; var ItemVariant: Record "Item Variant"): Boolean
    begin
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", BETFNLotLine."Item No.");
        ItemVariant.SetRange("BET FN Colour", BETFNLotLine.Colour);
        ItemVariant.SetRange("BET FN Size Run", BETFNLotLine."Size Run");
        ItemVariant.SetRange("BET FN Size", Size);
        exit(ItemVariant.FindFirst());
    end;

    /// <summary>
    /// Saves the value from the matrix entry to the lot detail line.
    /// </summary>
    /// <param name="BETFNLotLine"></param>
    /// <param name="Variant"></param>
    /// <param name="Value"></param>
    internal procedure SaveValueFromMatrix(BETFNLotLine: Record "BET FN Lot Line"; Variant: Code[10]; var Value: Text)
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        ValueDecimal: Decimal;
        ValueLessZeroErr: Label 'The value must be greater than or equal to zero.';
    begin
        if Value = '' then
            ValueDecimal := 0
        else
            Evaluate(ValueDecimal, Value);

        if ValueDecimal = 0 then
            Value := '';

        if ValueDecimal < 0 then
            Error(ValueLessZeroErr);

        if BETFNLotDetailLine.Get(BETFNLotLine."Item No.", BETFNLotLine."Lot Code", Variant) then begin
            if ValueDecimal = 0 then
                BETFNLotDetailLine.Delete()
            else begin
                BETFNLotDetailLine.Quantity := ValueDecimal;
                BETFNLotDetailLine.Modify();
            end;
        end else
            if ValueDecimal = 0 then
                exit
            else begin
                BETFNLotDetailLine.Init();
                BETFNLotDetailLine."Item No." := BETFNLotLine."Item No.";
                BETFNLotDetailLine."Lot Code" := BETFNLotLine."Lot Code";
                BETFNLotDetailLine.Validate("Variant Code", Variant);
                BETFNLotDetailLine.Quantity := ValueDecimal;
                BETFNLotDetailLine.Insert();
            end;
    end;

    /// <summary>
    /// Updates the item lot header information based on the provided lot line.
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="LotCode"></param>
    internal procedure UpdateItemLotHeaderInformation(ItemNo: Code[20]; LotCode: Code[10])
    var
        BETFNLotHeader: Record "BET FN Lot Header";
        ItemLotHeaderInfo: Query "Item Lot Header Info";
        ColourText: Text;
        ColourCounter: Integer;
    begin
        BETFNLotHeader.Get(ItemNo, LotCode);
        BETFNLotHeader."Lot Description" := '';
        BETFNLotHeader."Item Lot Type" := BETFNLotHeader."Item Lot Type"::"-";

        Clear(ItemLotHeaderInfo);
        ItemLotHeaderInfo.SetRange(ItemNo, ItemNo);
        ItemLotHeaderInfo.SetRange(LotCode, LotCode);
        ItemLotHeaderInfo.Open();
        while ItemLotHeaderInfo.Read() do begin
            ColourCounter += 1;

            if ColourText <> '' then
                ColourText += '/';

            if ItemLotHeaderInfo.Colour_Description <> '' then
                ColourText += ItemLotHeaderInfo.Colour_Description
            else
                ColourText += ' ... ';
        end;

        BETFNLotHeader."Lot Description" := CopyStr(ColourText, 1, MaxStrLen(BETFNLotHeader."Lot Description"));

        case ColourCounter of
            0:
                BETFNLotHeader."Item Lot Type" := BETFNLotHeader."Item Lot Type"::"-";
            1:
                BETFNLotHeader."Item Lot Type" := BETFNLotHeader."Item Lot Type"::"Single Colour";
            else
                BETFNLotHeader."Item Lot Type" := BETFNLotHeader."Item Lot Type"::"Multi Colour";
        end;

        BETFNLotHeader."No. of Item Lot Colours" := ColourCounter;
        BETFNLotHeader.Modify();
    end;

    /// <summary>
    /// Generates the size captions for the matrix entry based on the given parameters.
    /// </summary>
    /// <param name="StepType"></param>
    /// <param name="BETFNSizesAssigned"></param>
    /// <param name="Records"></param>
    /// <param name="CaptionSet"></param>
    /// <param name="PKFirstRecInCurrSet"></param>
    /// <param name="CaptionRange"></param>
    /// <param name="CurrentNoOfColumns"></param>
    internal procedure GenerateSizeCaptionsForSizeRun(StepType: Enum "Matrix Page Step Type";
                                                      var BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                                                      var Records: array[32] of Record "BET FN Sizes Assigned";
                                                      var CaptionSet: array[32] of Text[10];
                                                      var PKFirstRecInCurrSet: Text;
                                                      var CaptionRange: Text;
                                                      var CurrentNoOfColumns: Integer)
    var
        MatrixMgt: Codeunit "Matrix Management";
        RecRef: RecordRef;
        CurrentMatrixRecordOrdinal: Integer;
        CaptionField: Integer;
    begin
        Clear(Records);
        Clear(CaptionSet);
        CurrentMatrixRecordOrdinal := 1;
        CaptionField := 2; // Size

        RecRef.GetTable(BETFNSizesAssigned);
        RecRef.SetTable(BETFNSizesAssigned);


        MatrixMgt.GenerateMatrixData(RecRef,
                                     StepType.AsInteger(),
                                     ArrayLen(Records),
                                     CaptionField,
                                     PKFirstRecInCurrSet,
                                     CaptionSet,
                                     CaptionRange,
                                     CurrentNoOfColumns);


        if CurrentNoOfColumns > 0 then begin
            BETFNSizesAssigned.SetCurrentKey("Size Run", Size);
            BETFNSizesAssigned.SetPosition(PKFirstRecInCurrSet);
            BETFNSizesAssigned.Find();
            repeat
                Records[CurrentMatrixRecordOrdinal].Copy(BETFNSizesAssigned);
                CurrentMatrixRecordOrdinal := CurrentMatrixRecordOrdinal + 1;
            until (CurrentMatrixRecordOrdinal > CurrentNoOfColumns) or (BETFNSizesAssigned.Next() <> 1);
        end;
    end;
}

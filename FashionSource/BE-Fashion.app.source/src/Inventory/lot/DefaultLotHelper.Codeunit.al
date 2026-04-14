namespace BeTerna.Fashion.Inventory.Lot;

using BeTerna.Fashion.Inventory.Lot;
using BeTerna.Fashion.Inventory.Lot.Document;
using Microsoft.Finance.Analysis;
using Microsoft.Foundation.Enums;
using Microsoft.Inventory.Item;

codeunit 5232700 "Default Lot Helper"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Lot Detail Line" = rid,
                      tabledata "BET FN Lot Header" = ri,
                      tabledata "BET FN Size Runs Total" = r,
                      tabledata "BET FN Sizes Assigned" = rid,
                      tabledata "Default Lot Detail Line" = rmid,
                      tabledata "Default Lot Header" = r,
                      tabledata "Item Variant" = r;

    /// <summary>
    /// Checks if there are any default lot detail lines associated with the given lot header.
    /// </summary>
    /// <param name="DefaultLotHeader"></param>
    internal procedure CheckIfDefaultLotLinesWithQuantityExists(DefaultLotHeader: Record "Default Lot Header")
    var
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        SizeRunTypeChangeErr: Label 'You can not change the size run type or size run type code. There are still default lot lines with quantities.';
    begin
        DefaultLotDetailLine.Reset();
        DefaultLotDetailLine.SetRange("Default Lot No.", DefaultLotHeader."No.");
        if not DefaultLotDetailLine.IsEmpty() then
            Error(SizeRunTypeChangeErr);
    end;

    /// <summary>
    /// Creates the lot matrix for the default lot based on the header and assigned sizes.
    /// </summary>
    /// <param name="DefaultLotHeader"></param>
    /// <param name="BETFNSizesAssigned"></param>
    /// <param name="BETFNSizesAssignedTotal"></param>
    /// <param name="DefaultLotLine"></param>
    /// <param name="ShowOnlyRecordedSizes"></param>
    internal procedure CreateLotMatrix(DefaultLotHeader: Record "Default Lot Header";
                                       var BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                                       var BETFNSizesAssignedTotal: Record "BET FN Sizes Assigned";
                                       var DefaultLotLine: Record "Default Lot Line";
                                       ShowOnlyRecordedSizes: Boolean)
    var
        BETFNSizeRunsTotalLoop: Record "BET FN Size Runs Total";
        BETFNSizesAssignedLoop: Record "BET FN Sizes Assigned";
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        SizeRunFilter: Text;
        Sequence: Integer;
        NextLineNo: Integer;
        SizeIsRecorded: Boolean;
    begin
        DefaultLotLine.Reset();
        if not DefaultLotLine.IsEmpty() then
            DefaultLotLine.DeleteAll();

        BETFNSizesAssigned.Reset();
        if not BETFNSizesAssigned.IsEmpty() then
            BETFNSizesAssigned.DeleteAll();

        Sequence := 0;

        if DefaultLotHeader."Source Code" = '' then
            exit;

        GetSizeRunFilter(DefaultLotHeader, SizeRunFilter);

        //Generate the size line
        BETFNSizeRunsTotalLoop.Reset();
        BETFNSizeRunsTotalLoop.SetCurrentKey("Size Run Group", "Size Run Group Sequence");
        BETFNSizeRunsTotalLoop.SetFilter(Code, SizeRunFilter);
        if BETFNSizeRunsTotalLoop.Find('-') then begin
            CreateDefaultLotLine(DefaultLotHeader,
                                 DefaultLotLine."Default Lot Line Type"::"Size Run Group",
                                 DefaultLotHeader."Source Code",
                                 DefaultLotLine,
                                 NextLineNo);
            repeat
                BETFNSizesAssignedLoop.Reset();
                BETFNSizesAssignedLoop.SetCurrentKey("Size Run", Sequence, Size);
                BETFNSizesAssignedLoop.SetRange("Size Run", BETFNSizeRunsTotalLoop.Code);
                if BETFNSizesAssignedLoop.Find('-') then
                    repeat
                        SizeIsRecorded := true;

                        if ShowOnlyRecordedSizes then begin
                            DefaultLotDetailLine.Reset();
                            DefaultLotDetailLine.SetRange("Default Lot No.", DefaultLotHeader."No.");
                            DefaultLotDetailLine.SetRange("Size Run", BETFNSizesAssignedLoop."Size Run");
                            DefaultLotDetailLine.SetRange(Size, BETFNSizesAssignedLoop.Size);
                            DefaultLotDetailLine.SetFilter(Quantity, '>0');
                            SizeIsRecorded := not DefaultLotDetailLine.IsEmpty();
                        end;

                        if SizeIsRecorded then begin
                            if not BETFNSizesAssigned.Get(DefaultLotHeader."Source Code", BETFNSizesAssignedLoop.Size) then begin //BETFNSizeRunsTotal.Code
                                BETFNSizesAssigned.Init();
                                BETFNSizesAssigned := BETFNSizesAssignedLoop;
                                BETFNSizesAssigned."Size Run" := DefaultLotHeader."Source Code"; //BETFNSizeRunsTotal.Code;
                                BETFNSizesAssigned.Sequence := Sequence;
                                Sequence += 1;
                                BETFNSizesAssigned.Insert();
                            end;

                            if not BETFNSizesAssignedTotal.Get(BETFNSizesAssignedLoop."Size Run", BETFNSizesAssignedLoop.Size) then begin
                                BETFNSizesAssignedTotal.Init();
                                BETFNSizesAssignedTotal := BETFNSizesAssignedLoop;
                                BETFNSizesAssignedTotal.Insert();
                            end;
                        end;
                    until BETFNSizesAssignedLoop.Next() = 0;

                CreateDefaultLotLine(DefaultLotHeader,
                                     DefaultLotLine."Default Lot Line Type"::"Size Run",
                                     BETFNSizeRunsTotalLoop.Code,
                                     DefaultLotLine,
                                     NextLineNo);

            until BETFNSizeRunsTotalLoop.Next() = 0;
        end;

        if DefaultLotLine.FindFirst() then;
    end;

    /// <summary>
    /// Creates a default lot line based on the provided parameters.
    /// </summary>
    /// <param name="DefaultLotHeader"></param>
    /// <param name="LineType"></param>
    /// <param name="SizeRun"></param>
    /// <param name="DefaultLotLine"></param>
    /// <param name="NextLineNo"></param>
    local procedure CreateDefaultLotLine(DefaultLotHeader: Record "Default Lot Header";
                                         LineType: Enum "Default Lot Line Type";
                                         SizeRun: Code[10];
                                         var DefaultLotLine: Record "Default Lot Line";
                                         var NextLineNo: Integer)
    begin
        DefaultLotLine.Init();
        DefaultLotLine."Default Lot No." := DefaultLotHeader."No.";
        NextLineNo += 10000;
        DefaultLotLine."Line No." := NextLineNo;
        DefaultLotLine."Default Lot Line Type" := LineType;
        DefaultLotLine."Size Run" := SizeRun;
        DefaultLotLine."Default Lot Source Code" := DefaultLotHeader."Source Code";
        DefaultLotLine.Insert();
    end;

    /// <summary>
    /// Calculates the quantities for the default lot line based on the size run and assigned sizes.
    /// </summary>
    /// <param name="DefaultLotLine"></param>
    /// <param name="BETFNSizesAssigned"></param>
    /// <param name="SizeSet"></param>
    /// <param name="ValueSet"></param>
    internal procedure CalculateDefaultLotMatrixValues(DefaultLotLine: Record "Default Lot Line";
                                                       var BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                                                       var SizeSet: array[32] of Text[10];
                                                       var ValueSet: array[32] of Text)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNSizesAssignedCheck: Record "BET FN Sizes Assigned";
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        i: Integer;
    begin
        Clear(SizeSet);
        Clear(ValueSet);

        if DefaultLotLine."Size Run" = '' then
            exit;

        BETFNFashionSetup.Get();

        CreateSizeArray(DefaultLotLine, BETFNSizesAssigned, SizeSet);

        for i := 1 to ArrayLen(SizeSet) do
            case DefaultLotLine."Default Lot Line Type" of
                DefaultLotLine."Default Lot Line Type"::"Size Run Group":
                    ValueSet[i] := SizeSet[i];
                DefaultLotLine."Default Lot Line Type"::"Size Run":
                    if SizeSet[i] <> '' then
                        if not BETFNSizesAssignedCheck.Get(DefaultLotLine."Size Run", SizeSet[i]) then
                            ValueSet[i] := BETFNFashionSetup."Symb. Invalid Variants Matrix"
                        else
                            if DefaultLotDetailLine.Get(DefaultLotLine."Default Lot No.", DefaultLotLine."Size Run", SizeSet[i]) then
                                ValueSet[i] := Format(DefaultLotDetailLine.Quantity);
            end;
    end;

    /// <summary>
    /// Creates an array of sizes based on the default lot line and assigned sizes.
    /// </summary>
    /// <param name="DefaultLotLine"></param>
    /// <param name="BETFNSizesAssigned"></param>
    /// <param name="SizeSet"></param>
    internal procedure CreateSizeArray(DefaultLotLine: Record "Default Lot Line";
                                       var BETFNSizesAssigned: Record "BET FN Sizes Assigned";
                                       var SizeSet: array[32] of Text[10])
    var
        i: Integer;
    begin
        Clear(SizeSet);

        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetCurrentKey("Size Run", Sequence, Size);
        if BETFNSizesAssigned.Find('-') then
            repeat
                i += 1;
                SizeSet[i] := BETFNSizesAssigned.Size
            until BETFNSizesAssigned.Next() = 0;

    end;

    /// <summary>
    /// Gets the size run filter for the default lot based on the source type and code.
    /// </summary>
    /// <param name="DefaultLotHeader"></param>
    /// <param name="SizeRunFilter"></param>
    local procedure GetSizeRunFilter(DefaultLotHeader: Record "Default Lot Header"; var SizeRunFilter: Text)
    var
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
    begin
        Clear(SizeRunFilter);

        case DefaultLotHeader."Source Type" of
            DefaultLotHeader."Source Type"::"Size Run Group":
                begin
                    BETFNSizeRunsTotal.Reset();
                    BETFNSizeRunsTotal.SetCurrentKey("Size Run Group", "Size Run Group Sequence");
                    BETFNSizeRunsTotal.SetRange("Size Run Group", DefaultLotHeader."Source Code");
                    if BETFNSizeRunsTotal.Find('-') then
                        repeat
                            if SizeRunFilter <> '' then
                                SizeRunFilter += '|';
                            SizeRunFilter += BETFNSizeRunsTotal.Code;
                        until BETFNSizeRunsTotal.Next() = 0;
                end;
            DefaultLotHeader."Source Type"::"Size Run":
                SizeRunFilter := DefaultLotHeader."Source Code";
        end;
    end;

    /// <summary>
    /// Saves the value from the matrix for the default lot line and size.
    /// </summary>
    /// <param name="DefaultLotLine"></param>
    /// <param name="Size"></param>
    /// <param name="Value"></param>
    internal procedure SaveValueFromMatrix(DefaultLotLine: Record "Default Lot Line"; Size: Code[10]; var Value: Text)
    var
        DefaultLotDetailLine: Record "Default Lot Detail Line";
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

        if DefaultLotDetailLine.Get(DefaultLotLine."Default Lot No.", DefaultLotLine."Size Run", Size) then begin
            if ValueDecimal = 0 then
                DefaultLotDetailLine.Delete()
            else begin
                DefaultLotDetailLine.Quantity := ValueDecimal;
                DefaultLotDetailLine.Modify();
            end;
        end else
            if ValueDecimal = 0 then
                exit
            else begin
                DefaultLotDetailLine.Init();
                DefaultLotDetailLine."Default Lot No." := DefaultLotLine."Default Lot No.";
                DefaultLotDetailLine."Size Run" := DefaultLotLine."Size Run";
                DefaultLotDetailLine.Validate(Size, Size);
                DefaultLotDetailLine.Quantity := ValueDecimal;
                DefaultLotDetailLine.Insert();
            end;
    end;

    /// <summary>
    /// Gets the size range for the default lot based on the default lot header.
    /// </summary>
    /// <param name="DefaultLotHeader"></param>
    /// <returns></returns>
    [Obsolete('#40038 Pending removal - Will be removed. Use GetSizeRangeForDefaultLotCode instead', '27.0')]
    internal procedure GetSizeRangeForDefaultLot(DefaultLotHeader: Record "Default Lot Header"): Text
    var
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        SizeFrom: Code[10];
        SizeTo: Code[10];
        SizeRangeLbl: Label '%1 to %2', Comment = '%1 = Size from, %2 = Size to';
        SizeLbl: Label '%1', Comment = '%1 = Size', Locked = true;
    begin
        DefaultLotDetailLine.Reset();
        DefaultLotDetailLine.SetCurrentKey("Size Run", "Size Sequence", Size);
        DefaultLotDetailLine.SetRange("Default Lot No.", DefaultLotHeader."No.");
        DefaultLotDetailLine.SetFilter(Quantity, '>0');
        if DefaultLotDetailLine.FindFirst() then
            SizeFrom := DefaultLotDetailLine.Size;

        if DefaultLotDetailLine.FindLast() then
            SizeTo := DefaultLotDetailLine.Size;

        if SizeFrom = SizeTo then
            exit(StrSubstNo(SizeLbl, SizeFrom))
        else
            exit(StrSubstNo(SizeRangeLbl, SizeFrom, SizeTo));
    end;

    /// <summary>
    /// Gets the size range for the default lot based on the default lot code.
    /// </summary>
    /// <param name="DefaultLotCode"></param>
    /// <returns></returns>
    procedure GetSizeRangeForDefaultLotCode(DefaultLotCode: Code[20]): Text
    var
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        SizeFrom: Code[10];
        SizeTo: Code[10];
        SizeRangeLbl: Label '%1 to %2', Comment = '%1 = Size from, %2 = Size to';
        SizeLbl: Label '%1', Comment = '%1 = Size', Locked = true;
    begin
        if DefaultLotCode = '' then
            exit('');

        DefaultLotDetailLine.Reset();
        DefaultLotDetailLine.SetCurrentKey("Size Run", "Size Sequence", Size);
        DefaultLotDetailLine.SetRange("Default Lot No.", DefaultLotCode);
        DefaultLotDetailLine.SetFilter(Quantity, '>0');
        if DefaultLotDetailLine.FindFirst() then
            SizeFrom := DefaultLotDetailLine.Size;

        if DefaultLotDetailLine.FindLast() then
            SizeTo := DefaultLotDetailLine.Size;

        if SizeFrom = SizeTo then
            exit(StrSubstNo(SizeLbl, SizeFrom))
        else
            exit(StrSubstNo(SizeRangeLbl, SizeFrom, SizeTo));
    end;

    /// <summary>
    /// Generates size captions for the size run based on the step type and assigned sizes.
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

    /// <summary>
    /// Creates item lots from the default lots based on the provided item record.
    /// </summary>
    /// <param name="Item"></param>
    internal procedure CreateItemLotsFromDefaultLots(Item: Record Item)
    var
        BETFNLotHeader: Record "BET FN Lot Header";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        TempBETFNLotDetailLine: Record "BET FN Lot Detail Line" temporary;
        TempDefaultLotHeader: Record "Default Lot Header" temporary;
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        ItemVariant: Record "Item Variant";
        ItemLotHelper: Codeunit "Item Lot Helper";
        DefaultLotSelectItem: Codeunit "Default Lot Select Item";
        IDefaultLotSelect: Interface "I Default Lot Select";
        CreateLot: Boolean;
    begin
        IDefaultLotSelect := DefaultLotSelectItem;
        IDefaultLotSelect.GetDefaultLots(Item, TempDefaultLotHeader);

        if not TempDefaultLotHeader.FindSet(false) then
            exit;

        repeat
            CreateLot := false;

            TempBETFNLotDetailLine.Reset();
            if not TempBETFNLotDetailLine.IsEmpty() then
                TempBETFNLotDetailLine.DeleteAll();

            DefaultLotDetailLine.Reset();
            DefaultLotDetailLine.SetRange("Default Lot No.", TempDefaultLotHeader."No.");
            if DefaultLotDetailLine.FindSet(false) then
                repeat
                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", Item."No.");
                    ItemVariant.SetRange("BET FN Size Run", DefaultLotDetailLine."Size Run");
                    ItemVariant.SetRange("BET FN Size", DefaultLotDetailLine.Size);
                    if ItemVariant.Find('-') then begin
                        CreateLot := true;
                        repeat
                            TempBETFNLotDetailLine.Init();
                            TempBETFNLotDetailLine."Item No." := ItemVariant."Item No.";
                            TempBETFNLotDetailLine."Variant Code" := ItemVariant.Code;
                            TempBETFNLotDetailLine.Quantity := DefaultLotDetailLine.Quantity;
                            TempBETFNLotDetailLine.Insert();
                        until ItemVariant.Next() = 0;
                    end;
                until DefaultLotDetailLine.Next() = 0;

            if CreateLot then begin
                Clear(BETFNLotHeader);
                BETFNLotHeader.Init();
                BETFNLotHeader."Item No." := Item."No.";
                BETFNLotHeader.Validate("Size Run Type", TempDefaultLotHeader."Source Type");
                BETFNLotHeader.Validate("Size Run Type Code", TempDefaultLotHeader."Source Code");
                BETFNLotHeader.Insert(true);

                TempBETFNLotDetailLine.Reset();
                TempBETFNLotDetailLine.Find('-');
                repeat
                    BETFNLotDetailLine.Init();
                    BETFNLotDetailLine."Item No." := TempBETFNLotDetailLine."Item No.";
                    BETFNLotDetailLine."Lot Code" := BETFNLotHeader."Lot Code";
                    BETFNLotDetailLine.Validate("Variant Code", TempBETFNLotDetailLine."Variant Code");
                    BETFNLotDetailLine.Validate(Quantity, TempBETFNLotDetailLine.Quantity);
                    BETFNLotDetailLine.Insert();
                until TempBETFNLotDetailLine.Next() = 0;

                ItemLotHelper.UpdateItemLotHeaderInformation(BETFNLotHeader."Item No.", BETFNLotHeader."Lot Code");
            end;
        until TempDefaultLotHeader.Next() = 0;
    end;
}

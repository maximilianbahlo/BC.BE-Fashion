namespace BeTerna.Fashion.Inventory.Availability.Matrix;

using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Journal;
using Microsoft.Foundation.Enums;
using Microsoft.Inventory.Item;
using Microsoft.Finance.Analysis;

using BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using BeTerna.Fashion.Inventory.Availability;
using Microsoft.Inventory.Posting;

/// <summary>
/// [availability]
/// This codeunit contains general functions to handle the availability matrix.
/// </summary>
codeunit 5232581 "Item Avail Mtx Function"
{
    Access = Public;
                                                                                                                                          Permissions = 
        tabledata "Availability Apply Entry" = rid,
        tabledata "Availability Entry" = r,
        tabledata "Availability Parameter" = r,
        tabledata "Item Variant" = r;

    /// <summary>
    /// Opens the availability application entries for the selected availability entry.
    /// </summary>
    /// <param name="BETFNAvailabilityEntry"></param>
    /// <param name="AvailabilityApplyEntry"></param>
    internal procedure OpenAvailabilityApplicationEntries(BETFNAvailabilityEntry: Record "Availability Entry"; var AvailabilityApplyEntry: Record "Availability Apply Entry")
    var
        TempAvailabilityApplyEntry: Record "Availability Apply Entry" temporary;
        BETFNAvailApplEntries: Page "Avail. Appl Entries";
    begin
        CalcAvailabilityApplicationEntries(BETFNAvailabilityEntry, AvailabilityApplyEntry, TempAvailabilityApplyEntry);
        BETFNAvailApplEntries.SetApplyEntries(TempAvailabilityApplyEntry);
        BETFNAvailApplEntries.Run();
    end;

    /// <summary>
    /// Calculates the availability application entries based on the given availability entry.
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="AvailabilityApplyEntry"></param>
    /// <param name="AvailabilityApplyEntryRestult"></param>
    local procedure CalcAvailabilityApplicationEntries(AvailabilityEntry: Record "Availability Entry"; var AvailabilityApplyEntry: Record "Availability Apply Entry"; var AvailabilityApplyEntryRestult: Record "Availability Apply Entry")
    begin
        AvailabilityApplyEntryRestult.Reset();
        if not AvailabilityApplyEntryRestult.IsEmpty then
            AvailabilityApplyEntryRestult.DeleteAll();

        AvailabilityApplyEntry.Reset();
        AvailabilityApplyEntry.SetRange("Item No.", AvailabilityEntry."Item No.");
        AvailabilityApplyEntry.SetRange("Variant Code", AvailabilityEntry."Variant Code");
        if AvailabilityEntry.Positive then
            AvailabilityApplyEntry.SetRange("Avail. Entry Date (Apply)", AvailabilityEntry.Date)
        //AvailabilityApplyEntry.SetRange("Apply with Avail. Entry No.", AvailabilityEntry."Entry No.")
        else
            AvailabilityApplyEntry.SetRange("Avail. Entry Date", AvailabilityEntry.Date);
        //AvailabilityApplyEntry.SetRange("Avail. Entry No.", AvailabilityEntry."Entry No.");

        if AvailabilityApplyEntry.FindSet(false) then
            repeat
                AvailabilityApplyEntryRestult.Init();
                AvailabilityApplyEntryRestult := AvailabilityApplyEntry;
                AvailabilityApplyEntryRestult.Insert();
            until AvailabilityApplyEntry.Next() = 0;
    end;

    /// <summary>
    /// Generates the variant codes for the matrix entry based on the given parameters.
    /// </summary>
    /// <param name="StepType"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="Records"></param>
    /// <param name="CaptionSet"></param>
    /// <param name="PKFirstRecInCurrSet"></param>
    /// <param name="CaptionRange"></param>
    /// <param name="CurrentNoOfColumns"></param>
    internal procedure GenerateSizeCaptionsForItem(StepType: Enum "Matrix Page Step Type";
                                                   var ItemVariant: Record "Item Variant";
                                                   var Records: array[32] of Record "Item Variant";
                                                   var CaptionSet: array[32] of Text[80];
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
        CaptionField := 1; // Variant Code

        RecRef.GetTable(ItemVariant);
        RecRef.SetTable(ItemVariant);


        MatrixMgt.GenerateMatrixData(RecRef,
                                     StepType.AsInteger(),
                                     ArrayLen(Records),
                                     CaptionField,
                                     PKFirstRecInCurrSet,
                                     CaptionSet,
                                     CaptionRange,
                                     CurrentNoOfColumns);


        if CurrentNoOfColumns > 0 then begin
            ItemVariant.SetCurrentKey("Item No.", "Code");
            ItemVariant.SetPosition(PKFirstRecInCurrSet);
            ItemVariant.Find();
            repeat
                Records[CurrentMatrixRecordOrdinal].Copy(ItemVariant);
                CurrentMatrixRecordOrdinal := CurrentMatrixRecordOrdinal + 1;
            until (CurrentMatrixRecordOrdinal > CurrentNoOfColumns) or (ItemVariant.Next() <> 1);
        end;
    end;

    /// <summary>
    /// Calculates the availability values for the matrix based on the given parameters.
    /// </summary>
    /// <param name="AvailabilityEntryMatrix"></param>
    /// <param name="AvailabilityParameter"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="VariantSet"></param>
    /// <param name="ValueSet"></param>
    internal procedure CalculateAvailabilityEntryQty(AvailabilityEntryMatrix: Record "Availability Entry";
                                                     AvailabilityParameter: Record "Availability Parameter";
                                                     var ItemVariant: Record "Item Variant";
                                                     var AvailabilityEntry: Record "Availability Entry";
                                                     var VariantSet: array[32] of Text[80];
                                                     var ValueSet: array[33] of Text)
    var
        i: Integer;
        Quantity: Decimal;
    begin
        Clear(VariantSet);
        Clear(ValueSet);

        if (AvailabilityEntryMatrix."Item No." = '') or
           (AvailabilityEntryMatrix.Colour = '') or
           (AvailabilityEntryMatrix."Size Run" = '') or
           (AvailabilityEntryMatrix."Location Code" = '')
        then
            exit;

        // Quantities per Variant
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        ItemVariant.SetRange("Item No.", AvailabilityEntryMatrix."Item No.");
        ItemVariant.SetRange("BET FN Colour", AvailabilityEntryMatrix.Colour);
        ItemVariant.SetRange("BET FN Size Run", AvailabilityEntryMatrix."Size Run");
        if ItemVariant.Find('-') then
            repeat
                i += 1;
                VariantSet[i] := ItemVariant.Code;

                case AvailabilityEntryMatrix."Line Type" of
                    AvailabilityEntryMatrix."Line Type"::Size:
                        ValueSet[i] := ItemVariant."BET FN Size";
                    AvailabilityEntryMatrix."Line Type"::Available:
                        begin
                            AvailabilityEntry.Reset();
                            AvailabilityEntry.SetRange("Item No.", AvailabilityEntryMatrix."Item No.");
                            AvailabilityEntry.SetRange("Variant Code", ItemVariant.Code);
                            AvailabilityEntry.SetRange("Location Code", AvailabilityEntryMatrix."Location Code");
                            case true of
                                (AvailabilityEntryMatrix."Start Date" <> 0D) and (AvailabilityEntryMatrix."End Date" <> 0D):
                                    AvailabilityEntry.SetRange(Date, AvailabilityEntryMatrix."Start Date", AvailabilityEntryMatrix."End Date");
                                (AvailabilityEntryMatrix."Start Date" = 0D) and (AvailabilityEntryMatrix."End Date" <> 0D):
                                    AvailabilityEntry.SetRange(Date, 0D, AvailabilityEntryMatrix."End Date");
                                (AvailabilityEntryMatrix."Start Date" <> 0D) and (AvailabilityEntryMatrix."End Date" = 0D):
                                    AvailabilityEntry.SetFilter(Date, '%1..', AvailabilityEntryMatrix."Start Date");
                            end;

                            case true of
                                AvailabilityParameter."Cumulative Availability":
                                    begin
                                        AvailabilityEntry.CalcSums("Available Qty. (cumulative)");
                                        Quantity := AvailabilityEntry."Available Qty. (cumulative)";
                                    end;
                                else begin
                                    AvailabilityEntry.CalcSums("Available Qty. (actual)");
                                    Quantity := AvailabilityEntry."Available Qty. (actual)";
                                end;
                            end;

                            ValueSet[i] := Format(Quantity);
                        end;
                end;
            until ItemVariant.Next() = 0;

        // Total Quantities
        AvailabilityEntry.Reset();
        AvailabilityEntry.SetRange("Item No.", AvailabilityEntryMatrix."Item No.");
        AvailabilityEntry.SetRange(Colour, AvailabilityEntryMatrix.Colour);
        AvailabilityEntry.SetRange("Size Run", AvailabilityEntryMatrix."Size Run");
        AvailabilityEntry.SetRange("Location Code", AvailabilityEntryMatrix."Location Code");

        case AvailabilityEntryMatrix."Line Type" of
            AvailabilityEntryMatrix."Line Type"::Available:
                case true of
                    (AvailabilityEntryMatrix."Start Date" <> 0D) and (AvailabilityEntryMatrix."End Date" <> 0D):
                        AvailabilityEntry.SetRange(Date, AvailabilityEntryMatrix."Start Date", AvailabilityEntryMatrix."End Date");
                    (AvailabilityEntryMatrix."Start Date" = 0D) and (AvailabilityEntryMatrix."End Date" <> 0D):
                        AvailabilityEntry.SetRange(Date, 0D, AvailabilityEntryMatrix."End Date");
                    (AvailabilityEntryMatrix."Start Date" <> 0D) and (AvailabilityEntryMatrix."End Date" = 0D):
                        AvailabilityEntry.SetFilter(Date, '%1..', AvailabilityEntryMatrix."Start Date");
                end;
        end;

        case true of
            AvailabilityParameter."Cumulative Availability":
                begin
                    AvailabilityEntry.CalcSums("Available Qty. (cumulative)");
                    Quantity := AvailabilityEntry."Available Qty. (cumulative)";
                end;
            else begin
                AvailabilityEntry.CalcSums("Available Qty. (actual)");
                Quantity := AvailabilityEntry."Available Qty. (actual)";
            end;
        end;

        ValueSet[33] := Format(Quantity);
    end;

    /// <summary>
    /// Opens the availability entries for the selected availability matrix entry.
    /// </summary>
    /// <param name="Availability_Matrix"></param>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="AvailabilityApplyEntry"></param>
    /// <param name="VariantCode"></param>
    internal procedure AvailabilityMatrixOnDrillDownQty(Availability_Matrix: Record "Availability Entry";
                                                        var AvailabilityEntry: Record "Availability Entry";
                                                        var AvailabilityApplyEntry: Record "Availability Apply Entry";
                                                        VariantCode: Code[10])
    var
        BETFNAvailabilityEntries: Page "Availability Entries";
    begin
        AvailabilityEntry.Reset();
        AvailabilityEntry.SetRange("Item No.", Availability_Matrix."Item No.");
        if VariantCode <> '' then
            AvailabilityEntry.SetRange("Variant Code", VariantCode)
        else begin
            if Availability_Matrix.Colour <> '' then
                AvailabilityEntry.SetRange(Colour, Availability_Matrix.Colour);
            if Availability_Matrix."Size Run" <> '' then
                AvailabilityEntry.SetRange("Size Run", Availability_Matrix."Size Run");
        end;
        AvailabilityEntry.SetRange("Location Code", Availability_Matrix."Location Code");
        case true of
            (Availability_Matrix."Start Date" <> 0D) and (Availability_Matrix."End Date" <> 0D):
                AvailabilityEntry.SetRange(Date, Availability_Matrix."Start Date", Availability_Matrix."End Date");
            (Availability_Matrix."Start Date" = 0D) and (Availability_Matrix."End Date" <> 0D):
                AvailabilityEntry.SetRange(Date, 0D, Availability_Matrix."End Date");
            (Availability_Matrix."Start Date" <> 0D) and (Availability_Matrix."End Date" = 0D):
                AvailabilityEntry.SetFilter(Date, '%1..', Availability_Matrix."Start Date");
        end;

        Clear(BETFNAvailabilityEntries);
        BETFNAvailabilityEntries.SetAvailabilityEntries(AvailabilityEntry);
        BETFNAvailabilityEntries.SetApplyEntries(AvailabilityApplyEntry);
        BETFNAvailabilityEntries.Run();
    end;

    /// <summary>
    /// Sets the style for the quantity in the matrix based on the given quantity.
    /// </summary>
    /// <param name="Availability_Matrix"></param>
    /// <param name="Value"></param>
    /// <returns></returns>
    internal procedure SetQuantityStyleInMatrix(Availability_Matrix: Record "Availability Entry"; Value: Text): Text
    var
        QuantityDecimal: Decimal;
        ValueStyle: Text;
    begin
        ValueStyle := 'Standard';

        if Availability_Matrix."Line Type" = Availability_Matrix."Line Type"::Separator then
            exit(ValueStyle);

        case Availability_Matrix."Line Type" of
            Availability_Matrix."Line Type"::Available:
                begin
                    if Value = '' then
                        exit(ValueStyle);

                    Evaluate(QuantityDecimal, Value);
                    if QuantityDecimal < 0 then
                        ValueStyle := 'Attention';

                end;
            Availability_Matrix."Line Type"::Size:
                if Value <> '' then
                    ValueStyle := 'Strong';
        end;

        exit(ValueStyle);
    end;

    /// <summary>
    /// Sets the style for the item info in the matrix based on the given availability matrix item.
    /// </summary>
    /// <param name="Availability_Matrix"></param>
    /// <returns></returns>
    internal procedure SetItemInfoStyleInMatrix(Availability_Matrix: Record "Availability Entry"): Text
    var
        ValueStyle: Text;
    begin
        ValueStyle := 'Standard';

        if Availability_Matrix."Line Type" = Availability_Matrix."Line Type"::Available then
            exit(ValueStyle);

        ValueStyle := 'Strong';

        exit(ValueStyle);
    end;

    /// <summary>
    /// Sets the style for the quantity in the availability entry based on the given adjustment type.
    /// </summary>
    /// <param name="PosAdjmt"></param>
    /// <returns></returns>
    internal procedure SetQuantityStyleInAvailabilityEntry(PosAdjmt: Boolean): Text
    var
        QuantityStyle: Text;
    begin
        QuantityStyle := 'Standard';

        if PosAdjmt then
            QuantityStyle := 'AttentionAccent'
        else
            QuantityStyle := 'Attention';

        exit(QuantityStyle);
    end;

    /// <summary>
    /// Opens the documents for the selected availability entry.
    /// </summary>
    /// <param name="BETFNAvailabilityEntry"></param>
    /// <param name="Fieldno"></param>
    internal procedure AvailabilityEntryOnDrillDownQty(AvailabilityEntry: Record "Availability Entry"; FieldNo: Integer)
    var
        AvailabilityFacade: Codeunit "Availability Facade";
    begin
        AvailabilityFacade.AvailabilityEntryOnDrillDownQty(AvailabilityEntry, FieldNo);
    end;

    /// <summary>
    /// Opens the availability entry assignment document.
    /// </summary>
    /// <param name="AvailabilityDocumentAssigned"></param>
    internal procedure OpenAvailabilityEntryAssDocument(AvailabilityDocumentAssigned: Record "Availability Document Assigned")
    var
        AvailabilityFacade: Codeunit "Availability Facade";
    begin
        AvailabilityFacade.OpenAssignedDocument(AvailabilityDocumentAssigned);
    end;
}

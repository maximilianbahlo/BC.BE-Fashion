namespace BeTerna.Fashion.Inventory.Availability.Entry;

using BeTerna.Fashion.Inventory.Availability.Document;
using Microsoft.Sales.Document;

codeunit 5232679 "Availability Entry Mgt"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Apply Entry" = ri,
        tabledata "Availability Entry" = rim,
        tabledata "Sales Line" = r;

    /// <summary>
    /// This function is used to initialize the availability entry.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="BETFNAvailabilityEntry_Date"></param>
    /// <param name="BETFNAvailabilityEntry_Variant"></param>
    /// <param name="BETFNAvailabilityEntry"></param>
    internal procedure InitializeAvailabilityEntry(SalesLine: Record "Sales Line";
                                                   BETFNAvailabilityEntry_Date: Record "Availability Entry";
                                                   BETFNAvailabilityEntry_Variant: Record "Availability Entry";
                                                   var BETFNAvailabilityEntry: Record "Availability Entry")
    var
        AvailEntryEventBridge: Codeunit "Avail Entry Event Bridge";
        Insert: Boolean;
        RecordVariant: Variant;
    begin
        if not BETFNAvailabilityEntry.Get(BETFNAvailabilityEntry_Variant."Entry No.") then begin
            Insert := true;

            BETFNAvailabilityEntry.Init();
            BETFNAvailabilityEntry := BETFNAvailabilityEntry_Variant;
        end else
            BETFNAvailabilityEntry := BETFNAvailabilityEntry_Variant;

        BETFNAvailabilityEntry."Location Code" := SalesLine."Location Code";
        BETFNAvailabilityEntry.Date := BETFNAvailabilityEntry_Date.Date;
        BETFNAvailabilityEntry."Outbound Whse. Handling Time" := BETFNAvailabilityEntry_Date."Outbound Whse. Handling Time";
        BETFNAvailabilityEntry."Date (incl. Outbound Whse. HT)" := BETFNAvailabilityEntry_Date."Date (incl. Outbound Whse. HT)";
        BETFNAvailabilityEntry."Start Date" := BETFNAvailabilityEntry_Date."Start Date";
        BETFNAvailabilityEntry."End Date" := BETFNAvailabilityEntry_Date."End Date";
        BETFNAvailabilityEntry."Immediate Availability" := BETFNAvailabilityEntry_Date."Immediate Availability";
        BETFNAvailabilityEntry."Incl. Overdue Pos. Adjmts." := BETFNAvailabilityEntry_Date."Incl. Overdue Pos. Adjmts.";
        BETFNAvailabilityEntry."Plan Availability" := BETFNAvailabilityEntry_Date."Plan Availability";
        BETFNAvailabilityEntry."Prod Deliv Planning Entry No" := BETFNAvailabilityEntry_Date."Prod Deliv Planning Entry No";

        RecordVariant := BETFNAvailabilityEntry;
        AvailEntryEventBridge.OnInitializeAvailabilityEntry_BeforeInsertOrModify(SalesLine, BETFNAvailabilityEntry_Date, BETFNAvailabilityEntry_Variant, RecordVariant);
        BETFNAvailabilityEntry := RecordVariant;

        if Insert then
            BETFNAvailabilityEntry.Insert()
        else
            BETFNAvailabilityEntry.Modify();
    end;

    /// <summary>
    /// This function is used to copy the availability entry from one record to another.
    /// </summary>
    /// <param name="BETFNAvailabilityEntry_From"></param>
    /// <param name="BETFNAvailabilityEntry_To"></param>
    internal procedure CopyAvailabilityEntry(BETFNAvailabilityEntry_From: Record "Availability Entry"; var BETFNAvailabilityEntry_To: Record "Availability Entry")
    begin
        BETFNAvailabilityEntry_To.Init();
        BETFNAvailabilityEntry_To := BETFNAvailabilityEntry_From;
        BETFNAvailabilityEntry_To.Insert();
    end;

    /// <summary>
    /// This function is used to write the availability entry.
    /// </summary>
    /// <param name="BETFNAvailabilityEntry_CalculatedValues"></param>
    /// <param name="BETFNAvailabilityEntry"></param>
    /// <param name="NextEntryNo"></param>
    internal procedure WriteAvailabilityEntry(BETFNAvailabilityEntry_CalculatedValues: Record "Availability Entry"; var BETFNAvailabilityEntry: Record "Availability Entry"; var NextEntryNo: Integer)
    begin
        BETFNAvailabilityEntry.Init();
        BETFNAvailabilityEntry := BETFNAvailabilityEntry_CalculatedValues;
        BETFNAvailabilityEntry."Entry No." := NextEntryNo;
        NextEntryNo += 1;
        BETFNAvailabilityEntry.Insert();
    end;

    /// <summary>
    /// This function is used to create the availability application entry.
    /// </summary>
    /// <param name="BETFNAvailabilityEntry_ToApply"></param>
    /// <param name="BETFNAvailabilityEntry_Applyable"></param>
    /// <param name="QuantityToApply"></param>
    /// <param name="QuantityApplyable"></param>
    /// <param name="BETFNAvailabilityApplyEntry"></param>
    /// <param name="NextEntryNo"></param>
    internal procedure CreateAvailabilityApplicationEntry(var BETFNAvailabilityEntry_ToApply: Record "Availability Entry";
                                                          var BETFNAvailabilityEntry_Applyable: Record "Availability Entry";
                                                          QuantityToApply: Decimal;
                                                          QuantityApplyable: Decimal;
                                                          var BETFNAvailabilityApplyEntry: Record "Availability Apply Entry";
                                                          var NextEntryNo: Integer)
    var
        AvailEntryEventBridge: Codeunit "Avail Entry Event Bridge";
        RecordVariant: Variant;
    begin
        BETFNAvailabilityApplyEntry.Init();
        BETFNAvailabilityApplyEntry."Entry No." := NextEntryNo;
        NextEntryNo += 1;
        BETFNAvailabilityApplyEntry."Item No." := BETFNAvailabilityEntry_ToApply."Item No.";
        BETFNAvailabilityApplyEntry."Variant Code" := BETFNAvailabilityEntry_ToApply."Variant Code";
        BETFNAvailabilityApplyEntry."Avail. Entry No." := BETFNAvailabilityEntry_ToApply."Entry No.";
        BETFNAvailabilityApplyEntry."Avail. Entry Date" := BETFNAvailabilityEntry_ToApply.Date;
        BETFNAvailabilityApplyEntry."Avail. Entry No. (Apply)" := BETFNAvailabilityEntry_Applyable."Entry No.";
        BETFNAvailabilityApplyEntry."Avail. Entry Date (Apply)" := BETFNAvailabilityEntry_Applyable.Date;
        BETFNAvailabilityApplyEntry."Quantity to Apply" := Abs(QuantityToApply);
        BETFNAvailabilityApplyEntry."Quantity Applyable" := QuantityApplyable;

        //If the quantity can be completely applied, the remaining quantity that still has to be applied corresponds to the difference between the quantity to be applied and the quantity that can be applied
        if BETFNAvailabilityApplyEntry."Quantity to Apply" < BETFNAvailabilityApplyEntry."Quantity Applyable" then begin
            BETFNAvailabilityApplyEntry."Quantity Applied" := BETFNAvailabilityApplyEntry."Quantity to Apply";
            BETFNAvailabilityApplyEntry."Outstanding Quantity Applyable" := BETFNAvailabilityApplyEntry."Quantity Applyable" - BETFNAvailabilityApplyEntry."Quantity to Apply";
            BETFNAvailabilityApplyEntry."Outstanding Quantity to Apply" := 0;
        end else begin
            BETFNAvailabilityApplyEntry."Quantity Applied" := BETFNAvailabilityApplyEntry."Quantity Applyable";
            BETFNAvailabilityApplyEntry."Outstanding Quantity Applyable" := 0;
            BETFNAvailabilityApplyEntry."Outstanding Quantity to Apply" := BETFNAvailabilityApplyEntry."Quantity to Apply" - BETFNAvailabilityApplyEntry."Quantity Applyable";
        end;

        RecordVariant := BETFNAvailabilityApplyEntry;
        AvailEntryEventBridge.CreateAvailabilityApplicationEntry_BeforeInsert(BETFNAvailabilityEntry_ToApply, BETFNAvailabilityEntry_Applyable, RecordVariant);
        BETFNAvailabilityApplyEntry := RecordVariant;

        BETFNAvailabilityApplyEntry.Insert();
    end;

    /// <summary>
    /// Collects the availability dates for a item.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="Date"></param>
    /// <param name="ImmediateAvailability"></param>
    /// <param name="InclOverduePosAdjmts"></param>
    /// <param name="PlanAvailability"></param>
    /// <param name="ProductPlanningEntryNo"></param>
    /// <param name="AvailabilityEntry_Date"></param>
    /// <param name="NextEntryNo"></param>
    internal procedure CollectAvailabilityDate(SalesLine: Record "Sales Line"; Date: Date; ImmediateAvailability: Boolean; InclOverduePosAdjmts: Boolean; PlanAvailability: Boolean; ProductPlanningEntryNo: Integer; var AvailabilityEntry_Date: Record "Availability Entry"; var NextEntryNo: Integer)
    var
        AvailEntryEventBridge: Codeunit "Avail Entry Event Bridge";
        Insert: Boolean;
        RecordVariant: Variant;
    begin
        AvailabilityEntry_Date.Reset();
        AvailabilityEntry_Date.SetRange("Date", Date);
        if not AvailabilityEntry_Date.FindFirst() then begin
            Insert := true;

            AvailabilityEntry_Date.Init();
            AvailabilityEntry_Date."Entry No." := NextEntryNo;
            NextEntryNo += 1;
            AvailabilityEntry_Date."Item No." := SalesLine."No.";
            AvailabilityEntry_Date."Item No. 2" := SalesLine."BET FN No 2";
            AvailabilityEntry_Date.Colour := SalesLine."BET FN Colour";
            AvailabilityEntry_Date."Size Run" := SalesLine."BET FN Size Run";
            AvailabilityEntry_Date."Location Code" := SalesLine."Location Code";
            AvailabilityEntry_Date.Date := Date;
            AvailabilityEntry_Date."Outbound Whse. Handling Time" := SalesLine."Outbound Whse. Handling Time";
            AvailabilityEntry_Date."Date (incl. Outbound Whse. HT)" := CalcDate(AvailabilityEntry_Date."Outbound Whse. Handling Time", AvailabilityEntry_Date.Date);
            AvailabilityEntry_Date."Immediate Availability" := ImmediateAvailability;
            AvailabilityEntry_Date."Incl. Overdue Pos. Adjmts." := InclOverduePosAdjmts;
            AvailabilityEntry_Date."Plan Availability" := PlanAvailability;
            AvailabilityEntry_Date."Prod Deliv Planning Entry No" := ProductPlanningEntryNo;
            AvailabilityEntry_Date."Unit of Measure" := SalesLine."Unit of Measure Code";
            AvailabilityEntry_Date."Qty. per Unit of Measure" := SalesLine."Qty. per Unit of Measure";
        end else begin
            AvailabilityEntry_Date."Immediate Availability" := ImmediateAvailability;
            AvailabilityEntry_Date."Incl. Overdue Pos. Adjmts." := InclOverduePosAdjmts;
            AvailabilityEntry_Date."Plan Availability" := PlanAvailability;
            AvailabilityEntry_Date."Prod Deliv Planning Entry No" := ProductPlanningEntryNo;
        end;

        case true of
            AvailabilityEntry_Date."Immediate Availability":
                begin
                    AvailabilityEntry_Date."Start Date" := CalcDate('<-CW>', AvailabilityEntry_Date."Date");
                    AvailabilityEntry_Date."End Date" := AvailabilityEntry_Date."Date";
                end;
            AvailabilityEntry_Date."Incl. Overdue Pos. Adjmts.":
                begin
                    AvailabilityEntry_Date."Start Date" := AvailabilityEntry_Date."Date";
                    AvailabilityEntry_Date."End Date" := CalcDate('<+CW>', AvailabilityEntry_Date."Date");
                end;
            else begin
                AvailabilityEntry_Date."Start Date" := CalcDate('<-CW>', AvailabilityEntry_Date."Date");
                AvailabilityEntry_Date."End Date" := CalcDate('<+CW>', AvailabilityEntry_Date."Date");
            end;
        end;

        RecordVariant := AvailabilityEntry_Date;
        AvailEntryEventBridge.CollectAvailabilityDate_BeforeAvailabilityDateInsertOrModify(SalesLine, RecordVariant);
        AvailabilityEntry_Date := RecordVariant;

        if Insert then
            AvailabilityEntry_Date.Insert()
        else
            AvailabilityEntry_Date.Modify();
    end;

}
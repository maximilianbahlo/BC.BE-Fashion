namespace BeTerna.Fashion.Inventory.Availability.Entry;

using BeTerna.Fashion.Inventory.Availability;
using BeTerna.Fashion.Inventory.Availability.Matrix;

/// <summary>
/// [availability]
/// Modules:
/// </summary>
page 5407742 "Availability Entries"
{
    ApplicationArea = All;
    Caption = 'Availability Entries';
    PageType = List;
    Editable = false;
    SourceTable = "Availability Entry";
    SourceTableTemporary = true;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                FreezeColumn = "Calendar Week";
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Visible = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                }
                field("Size Sequence"; Rec."Size Sequence")
                {
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Visible = false;
                }
                field("Outbound Whse. Handling Time"; Rec."Outbound Whse. Handling Time")
                {
                    Visible = false;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Visible = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    Visible = false;
                }
                field("Date"; Rec."Date")
                {
                }
                field("Date (incl. Outbound Whse. HT)"; Rec."Date (incl. Outbound Whse. HT)")
                {
                    Visible = false;
                }
                field("Calendar Week"; CalendarWeek)
                {
                    Caption = 'Calendar Week';
                    ToolTip = 'Specifies the Calendar Week.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    Visible = false;
                }
                field("Immediate Availability"; Rec."Immediate Availability")
                {
                }
                field("Plan Availability"; Rec."Plan Availability")
                {
                }
                field("Incl. Overdue Pos. Adjmts."; Rec."Incl. Overdue Pos. Adjmts.")
                {
                }
                field(Positive; Rec.Positive)
                {
                    Visible = false;
                }
                field(Applied; Rec.Applied)
                {
                    Visible = false;
                }
                field("Available Qty. (expected)"; Rec."Available Qty. (expected)")
                {
                }
                field("Available Qty. (actual)"; Rec."Available Qty. (actual)")
                {
                }
                field("Available Qty. (cumulative)"; Rec."Available Qty. (cumulative)")
                {
                }
                field("Inventory Qty."; Rec."Inventory Qty.")
                {
                }
                field("Product Plan Qty."; Rec."Product Plan Qty.")
                {
                }
#pragma warning disable AL0432
                field("Product Planning Code"; Rec."Product Planning Code")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by "Prod Deliv Planning Entry No" field.';
                    ObsoleteTag = '27.6';
                }
#pragma warning restore AL0432
                field("Prod Deliv Planning Entry No"; Rec."Prod Deliv Planning Entry No")
                {
                }
                field("Negative Adjmt. Qty."; Rec."Negative Adjmt. Qty.")
                {
                    StyleExpr = StyleQuantityNegAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Negative Adjmt. Qty."));
                    end;
                }
                field("Sales Order Qty."; Rec."Sales Order Qty.")
                {
                    StyleExpr = StyleQuantityNegAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Sales Order Qty."));
                    end;
                }
                field("Sales Order Qty. (Current SO)"; Rec."Sales Order Qty. (Current SO)")
                {
                    StyleExpr = StyleQuantityNegAdjmt;
                }
                field("Block Order Qty."; Rec."Block Order Qty.")
                {
                    StyleExpr = StyleQuantityNegAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Block Order Qty."));
                    end;
                }
                field("Warehouse Shipment Qty"; Rec."Warehouse Shipment Qty")
                {
                    StyleExpr = StyleQuantityNegAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Warehouse Shipment Qty"));
                    end;
                }
                field("Transfer Shpmt. Qty."; Rec."Transfer Shpmt. Qty.")
                {
                    StyleExpr = StyleQuantityNegAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Transfer Shpmt. Qty."));
                    end;
                }
                field("Ass. Neg. Adjmt. Qty."; Rec."Ass. Neg. Adjmt. Qty.")
                {
                    StyleExpr = StyleQuantityNegAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Ass. Neg. Adjmt. Qty."));
                    end;
                }
                field("Production Order Comp. Qty."; Rec."Production Order Comp. Qty.")
                {
                    StyleExpr = StyleQuantityNegAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Production Order Comp. Qty."));
                    end;
                }
                field("Positive Adjmt. Qty."; Rec."Positive Adjmt. Qty.")
                {
                    StyleExpr = StyleQuantityPosAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Positive Adjmt. Qty."));
                    end;
                }
                field("Purchase Order Qty."; Rec."Purchase Order Qty.")
                {
                    StyleExpr = StyleQuantityPosAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Purchase Order Qty."));
                    end;
                }
                field("Advice Qty."; Rec."Advice Qty.")
                {
                    StyleExpr = StyleQuantityPosAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Advice Qty."));
                    end;
                }
                field("Transfer Rcpt. Qty."; Rec."Transfer Rcpt. Qty.")
                {
                    StyleExpr = StyleQuantityPosAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Transfer Rcpt. Qty."));
                    end;
                }
                field("Ass. Pos. Adjmt. Qty."; Rec."Ass. Pos. Adjmt. Qty.")
                {
                    StyleExpr = StyleQuantityPosAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Ass. Pos. Adjmt. Qty."));
                    end;
                }
                field("Production Order Qty."; Rec."Production Order Qty.")
                {
                    StyleExpr = StyleQuantityPosAdjmt;
                    trigger OnDrillDown()
                    begin
                        ItemAvailMtxFunction.AvailabilityEntryOnDrillDownQty(Rec, Rec.FieldNo("Production Order Qty."));
                    end;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Apply Entries")
                {
                    Caption = 'Apply Entries';
                    ToolTip = 'Shows the Apply Entries';
                    Image = ApplyEntries;
                    trigger OnAction()
                    begin
                        ItemAvailMtxFunction.OpenAvailabilityApplicationEntries(Rec, TempAvailabilityApplyEntry);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Apply Entries_Promoted"; "Apply Entries")
                {
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        CalendarWeek := AvailCalcGenFunction.GetCalendarWeek(Rec.Date);
        SetQuantityStyle();
    end;

    /// <summary>
    /// Sets the style for the quantity fields based on their values.
    /// </summary>
    local procedure SetQuantityStyle()
    begin
        StyleQuantityNegAdjmt := ItemAvailMtxFunction.SetQuantityStyleInAvailabilityEntry(false);
        StyleQuantityPosAdjmt := ItemAvailMtxFunction.SetQuantityStyleInAvailabilityEntry(true);
    end;

    /// <summary>
    /// Sets the availability entries for the BET FN Availability Entry record.
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    internal procedure SetAvailabilityEntries(var AvailabilityEntry: Record "Availability Entry")
    begin
        Rec.Copy(AvailabilityEntry, true);
        if Rec.FindFirst() then;
    end;

    /// <summary>
    /// Sets the apply entries for the BET FN Availability Application Entry record.
    /// </summary>
    /// <param name="AvailabilityApplyEntry"></param>
    internal procedure SetApplyEntries(var AvailabilityApplyEntry: Record "Availability Apply Entry")
    begin
        TempAvailabilityApplyEntry.Copy(AvailabilityApplyEntry, true);
    end;

    var
        TempAvailabilityApplyEntry: Record "Availability Apply Entry" temporary;
        AvailCalcGenFunction: Codeunit "Avail Calc Gen Function";
        ItemAvailMtxFunction: Codeunit "Item Avail Mtx Function";
        CalendarWeek: Code[4];
        StyleQuantityPosAdjmt: Text;
        StyleQuantityNegAdjmt: Text;
}

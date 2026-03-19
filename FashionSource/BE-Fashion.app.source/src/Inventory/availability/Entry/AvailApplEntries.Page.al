namespace BeTerna.Fashion.Inventory.Availability.Entry;

page 5407748 "Avail. Appl Entries"
{
    ApplicationArea = All;
    Caption = 'Availability Apply Entries';
    PageType = List;
    Editable = false;
    SourceTable = "Availability Apply Entry";
    SourceTableTemporary = true;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Avail. Entry Date"; Rec."Avail. Entry Date")
                {
                }
                field("Avail. Entry Date (Apply)"; Rec."Avail. Entry Date (Apply)")
                {
                }
                field("Quantity to Apply"; Rec."Quantity to Apply")
                {
                }
                field("Quantity Applyable"; Rec."Quantity Applyable")
                {
                }
                field("Quantity Applied"; Rec."Quantity Applied")
                {
                }
                field("Outstanding Quantity to Apply"; Rec."Outstanding Quantity to Apply")
                {
                }
                field("Outstanding Quantity Applyable"; Rec."Outstanding Quantity Applyable")
                {
                }
            }
        }
    }

    /// <summary>
    /// Sets the availability apply entries for the BET FN Availability Appl Entry record.
    /// </summary>
    /// <param name="AvailabilityApplyEntry"></param>
    internal procedure SetApplyEntries(var AvailabilityApplyEntry: Record "Availability Apply Entry")
    begin
        Rec.Copy(AvailabilityApplyEntry, true);
    end;
}

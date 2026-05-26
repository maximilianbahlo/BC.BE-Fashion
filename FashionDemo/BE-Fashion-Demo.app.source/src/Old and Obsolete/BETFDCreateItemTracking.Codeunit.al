#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594492 "BET FD Create Item Tracking"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateItemTrackings();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo item trackings
    /// </summary>
    /// <param name="ItemTrackingCode"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    /// <param name="SerialNo"></param>
    /// <param name="Lot"></param>
    local procedure CreateItemTracking(var ItemTrackingCode: Record "Item Tracking Code"; Code: Code[10]; Description: Text[100]; SerialNo: Boolean; Lot: Boolean)
    begin
        ItemTrackingCode.Init();
        ItemTrackingCode.Validate(Code, Code);
        ItemTrackingCode.Validate(Description, Description);
        if SerialNo then
            ItemTrackingCode.Validate("SN Specific Tracking", true);
        if Lot then
            ItemTrackingCode.Validate("Lot Specific Tracking", true);
        ItemTrackingCode.Validate("Use Expiration Dates", true);
        ItemTrackingCode.Insert(true);
    end;

    /// <summary>
    /// Creates fashion item trackings
    /// </summary>
    local procedure CreateItemTrackings()
    var
        ItemTrackingCode: Record "Item Tracking Code";
    begin
        Clear(ItemTrackingCode);
        CreateItemTracking(ItemTrackingCode, 'E-IDNR', 'Individual identification numbers', true, false);
        Clear(ItemTrackingCode);
        CreateItemTracking(ItemTrackingCode, 'G-IDNR', 'Group identification numbers', false, true);
    end;
}
namespace BeTerna.Fashion.Sales.GetShipmentLines;

using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;

codeunit 5581087 GetReturnShipmentLinesSubs
{
    Access = Internal;
    SingleInstance = true;

    var
        ShowOnlyReturnShipmentHeaders: Boolean;

    /// <summary>
    /// Sets the flag to show only shipment headers.
    /// </summary>
    /// <param name="NewValue">The new value for the flag.</param>
    internal procedure SetShowOnlyReturnShipmentHeaders(NewValue: Boolean)
    begin
        ShowOnlyReturnShipmentHeaders := NewValue;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Return Shipments", OnCreateInvLinesOnAfterReturnShptLine2SetFilters, '', false, false)]
    local procedure PurchGetReturnShipments_OnCreateInvLinesOnAfterReturnShptLine2SetFilters(var ReturnShipmentLine: Record "Return Shipment Line")
    var
        ReturnShipmentNoList: List of [Code[20]];
        SelectedReturnShipmentNoFilter: Text;
    begin
        if not ShowOnlyReturnShipmentHeaders then
            exit;

        ReturnShipmentLine.SetCurrentKey("Document No.", "Line No.");
        if ReturnShipmentLine.FindSet(false) then
            repeat
                if (ReturnShipmentLine."Document No." <> '') and (not ReturnShipmentNoList.Contains(ReturnShipmentLine."Document No.")) then begin
                    if SelectedReturnShipmentNoFilter <> '' then
                        SelectedReturnShipmentNoFilter += '|';
                    SelectedReturnShipmentNoFilter += ReturnShipmentLine."Document No.";

                    ReturnShipmentNoList.Add(ReturnShipmentLine."Document No.");
                end;
            until ReturnShipmentLine.Next() = 0;

        if SelectedReturnShipmentNoFilter = '' then
            exit;

        ReturnShipmentLine.MarkedOnly(false);
        ReturnShipmentLine.SetRange("Line No.");
        ReturnShipmentLine.SetFilter("Document No.", SelectedReturnShipmentNoFilter);
   end;
}

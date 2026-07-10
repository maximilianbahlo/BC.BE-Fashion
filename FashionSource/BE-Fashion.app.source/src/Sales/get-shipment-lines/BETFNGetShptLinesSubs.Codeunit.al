namespace BeTerna.Fashion.Sales.GetShipmentLines;

using Microsoft.Sales.Document;
using Microsoft.Sales.History;

codeunit 5407904 "BET FN Get Shpt Lines Subs"
{
    Access = Internal;
    SingleInstance = true;

    var
        ShowOnlyShipmentHeaders: Boolean;

    /// <summary>
    /// Sets the flag to show only shipment headers.
    /// </summary>
    /// <param name="NewValue">The new value for the flag.</param>
    internal procedure SetShowOnlyShipmentHeaders(NewValue: Boolean)
    begin
        ShowOnlyShipmentHeaders := NewValue;
    end;

    /// <summary>
    /// Handles the event before creating invoice lines from sales shipment lines.
    /// </summary>
    /// <param name="Sender">The codeunit that triggered the event.</param>
    /// <param name="SalesShipmentLine2">The sales shipment line record.</param>
    /// <param name="SalesHeader">The sales header record.</param>
    /// <param name="SalesLine">The sales line record.</param>
    /// <param name="SalesShipmentHeader">The sales shipment header record.</param>
    /// <param name="IsHandled">Indicates whether the event has been handled.</param>
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", OnBeforeCreateInvLines, '', false, false)]
    local procedure OnBeforeCreateInvLines(var Sender: Codeunit "Sales-Get Shipment"; var SalesShipmentLine2: Record "Sales Shipment Line"; var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; SalesShipmentHeader: Record "Sales Shipment Header"; var IsHandled: Boolean)
    var
        ShipmentNoList: List of [Code[20]];
        SelectedShipmentNoFilter: Text;
    begin
        if not ShowOnlyShipmentHeaders then
            exit;

        SalesShipmentLine2.SetCurrentKey("Document No.", "Line No.");
        if SalesShipmentLine2.FindSet(false) then
            repeat
                if (SalesShipmentLine2."Document No." <> '') and (not ShipmentNoList.Contains(SalesShipmentLine2."Document No.")) then begin
                    if SelectedShipmentNoFilter <> '' then
                        SelectedShipmentNoFilter += '|';
                    SelectedShipmentNoFilter += SalesShipmentLine2."Document No.";

                    ShipmentNoList.Add(SalesShipmentLine2."Document No.");
                end;
            until SalesShipmentLine2.Next() = 0;

        if SelectedShipmentNoFilter = '' then
            exit;

        SalesShipmentLine2.MarkedOnly(false);
        SalesShipmentLine2.SetRange("Line No.");
        SalesShipmentLine2.SetRange("Order Line No.");
        SalesShipmentLine2.SetRange("Order No.");
        SalesShipmentLine2.SetFilter("Document No.", SelectedShipmentNoFilter);
    end;

}

namespace BeTerna.Fashion.Foundation.Extensions.CronusEventHandler;

using BeTerna.Fashion.Sales.GetShipmentLines;
using Microsoft.Sales.History;

codeunit 5407771 P5708GetShipmentLinesEH
{
    Access = Internal;

    [EventSubscriber(ObjectType::Page, Page::"Get Shipment Lines", OnBeforeOnQueryClosePage, '', false, false)]
    local procedure OnBeforeOnQueryClosePage(var Sender: Page "Get Shipment Lines"; CloseAction: Action; var Result: Boolean; var IsHandled: Boolean; var SalesShipmentLine: Record "Sales Shipment Line")
    var
        BETFNGetShptLinesSubs: Codeunit "BET FN Get Shpt Lines Subs";
    begin
        BETFNGetShptLinesSubs.SetShowOnlyShipmentHeaders(Sender.GetShowOnlyShipmentHeaders());
    end;

}

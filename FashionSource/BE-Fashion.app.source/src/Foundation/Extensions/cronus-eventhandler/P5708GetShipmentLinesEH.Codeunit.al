namespace BeTerna.Fashion.Foundation.Extensions.CronusEventHandler;

using BeTerna.Fashion.Sales.GetShipmentLines;
using Microsoft.Sales.History;

codeunit 5407771 P5708GetShipmentLinesEH
{
    Access = Internal;

    [EventSubscriber(ObjectType::Page, Page::"Get Shipment Lines", OnBeforeOnQueryClosePage, '', false, false)]
    local procedure GetShipmentLines_OnBeforeOnQueryClosePage(var Sender: Page "Get Shipment Lines")
    var
        BETFNGetShptLinesSubs: Codeunit "BET FN Get Shpt Lines Subs";
    begin
        BETFNGetShptLinesSubs.SetShowOnlyShipmentHeaders(Sender.GetShowOnlyShipmentHeaders());
    end;

}

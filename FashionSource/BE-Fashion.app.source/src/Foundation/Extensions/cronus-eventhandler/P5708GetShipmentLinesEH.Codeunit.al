namespace BeTerna.Fashion.Foundation.Extensions.CronusEventHandler;

using BeTerna.Fashion.Sales.GetShipmentLines;
using Microsoft.Sales.History;

codeunit 5407771 P5708GetShipmentLinesEH
{
    Access = Internal;
    ObsoleteState = Pending;
    ObsoleteReason = '#51015 Pending removal - Function called in Get Shipment Lines page (will be removed in 32.0])';
    ObsoleteTag = '30.0';

    [EventSubscriber(ObjectType::Page, Page::"Get Shipment Lines", OnBeforeOnQueryClosePage, '', false, false)]
    local procedure GetShipmentLines_OnBeforeOnQueryClosePage(var Sender: Page "Get Shipment Lines")
    var
        BETFNGetShptLinesSubs: Codeunit "BET FN Get Shpt Lines Subs";
    begin
        BETFNGetShptLinesSubs.SetShowOnlyShipmentHeaders(Sender.GetShowOnlyShipmentHeaders());
    end;

}

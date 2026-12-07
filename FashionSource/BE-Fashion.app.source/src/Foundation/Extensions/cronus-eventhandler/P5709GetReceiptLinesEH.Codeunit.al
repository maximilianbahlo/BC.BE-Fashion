namespace BeTerna.Fashion.Foundation.Extensions.CronusEventHandler;

using BeTerna.Fashion.Purchase.GetReceiptLines;
using Microsoft.Purchases.History;

codeunit 5407770 P5709GetReceiptLinesEH
{
    Access = Internal;
    ObsoleteState = Pending;
    ObsoleteReason = '#51015 Pending removal - Function called in Get Receipt Lines page (will be removed in 32.0])';
    ObsoleteTag = '30.0';

    [EventSubscriber(ObjectType::Page, Page::"Get Receipt Lines", OnBeforeOnQueryClosePage, '', false, false)]
    local procedure GetReceiptLines_OnBeforeOnQueryClosePage(var Sender: Page "Get Receipt Lines")
    var
        BETFNGetRcptLinesSubs: Codeunit "BET FN Get Rcpt Lines Subs";
    begin
        BETFNGetRcptLinesSubs.SetShowOnlyReceiptHeaders(Sender.GetShowOnlyReceiptHeaders());
    end;

}

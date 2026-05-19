namespace BeTerna.Fashion.Foundation.Extensions.CronusEventHandler;

using BeTerna.Fashion.Purchase.GetReceiptLines;
using Microsoft.Purchases.History;

codeunit 5407770 P5709GetReceiptLinesEH
{
    Access = Internal;

    [EventSubscriber(ObjectType::Page, Page::"Get Receipt Lines", OnBeforeOnQueryClosePage, '', false, false)]
    local procedure OnBeforeOnQueryClosePage(var Sender: Page "Get Receipt Lines"; CloseAction: Action; var Result: Boolean; var IsHandled: Boolean)
    var
        BETFNGetRcptLinesSubs: Codeunit "BET FN Get Rcpt Lines Subs";
    begin
        BETFNGetRcptLinesSubs.SetShowOnlyReceiptHeaders(Sender.GetShowOnlyReceiptHeaders());
    end;

}

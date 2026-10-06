namespace BeTerna.Fashion.Purchase.OrderMatrix.Subscriber;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using Microsoft.Purchases.Document;

codeunit 5618865 "T39 PurchaseLine EH"
{
    Access = Internal;

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterDeleteEvent, '', false, false)]
    local procedure PurchaseLine_OnAfterDeleteEvent(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        if Rec.IsTemporary() then
            exit;

        if not RunTrigger then
            exit;

        PurchaseOrderMatrixMgt.DeletePurchMatrixEntriesForPurchaseLine(Rec);
    end;
}

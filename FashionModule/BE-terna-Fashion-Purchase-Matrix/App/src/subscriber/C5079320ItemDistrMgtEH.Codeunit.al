namespace BeTerna.Fashion.Purchase.OrderMatrix.Subscriber;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using Microsoft.Purchases.Document;

codeunit 5618870 "C5079320 ItemDistrMgt EH"
{
    Access = Internal;

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Item Distribution Mgt", OnBeforeCreateDistribHeaderFromPurchOrder, '', false, false)]
    local procedure BETFNItemDistributionMgt_OnBeforeCreateDistribHeaderFromPurchOrder(PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        if IsHandled then
            exit;

        IsHandled := not PurchaseOrderMatrixMgt.CheckCreateDistributions(PurchaseHeader);
    end;

}
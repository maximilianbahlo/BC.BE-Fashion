codeunit 5079396 "BET FN G/L Acc. Appl. Impl. EH"
{
    Access = Public;

    trigger OnRun()
    begin
    end;
#pragma warning disable AC0024
    [IntegrationEvent(false, false)]
    procedure OnBeforeInsertPurchaseLine_AddGLAccountLinesToDocument(PurchaseHeader: Record "Purchase Header"; BETFNFashionSetup: Record "BET FN Fashion Setup"; PurchaseLine: Record "Purchase Line"; var PurchaseLine2: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyPurchaseLine_AddGLAccountLinesToDocument(PurchaseHeader: Record "Purchase Header"; BETFNFashionSetup: Record "BET FN Fashion Setup"; PurchaseLine: Record "Purchase Line"; var PurchaseLine2: Record "Purchase Line")
    begin
    end;
#pragma warning restore AC0024
}
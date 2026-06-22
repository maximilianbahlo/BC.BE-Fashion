namespace BeTerna.Fashion.Purchase.OrderMatrix.Subscriber;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;
using Microsoft.Purchases.Document;

codeunit 5618871 "C415 ReleasePurchaseDoc EH"
{
    Access = Public;
    Permissions =
        tabledata "Purchase Order Matrix Entry" = R;

    trigger OnRun()
    begin
    end;

#pragma warning disable LC0095
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Purchase Document", OnBeforeReleasePurchaseDoc, '', false, false)]
    local procedure OnBeforeReleasePurchaseDoc(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean; var SkipCheckReleaseRestrictions: Boolean; var IsHandled: Boolean; SkipWhseRequestOperations: Boolean)
    begin
        CheckMatrixEntries(PurchaseHeader, PreviewMode);

        // IsHandled not used
    end;
#pragma warning restore LC0095

    local procedure CheckMatrixEntries(var PurchaseHeader: Record "Purchase Header"; PreviewMode: Boolean)
    var
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
        TheOrderCannotBeReleasedIfThereAreMatrixEntriesErr: Label 'The purchase order %1 cannot be released since the matrix input is not completed. Please complete matrix input first.', Comment = '%1 purchase order no.';
    begin
        if PreviewMode or (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Order) then
            exit;

        OnBeforeCheckMatrixEntries(PurchaseHeader);

        if PurchaseHeader."BET FN SkipMatrixCheckonRel" then begin
            // reset this flag, this is to be used only once and must not be saved
            PurchaseHeader.Validate("BET FN SkipMatrixCheckonRel", false);
            exit;
        end;

        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixEntriesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchaseOrderMatrixEntry);

        if PurchaseOrderMatrixEntry.IsEmpty() then
            exit;

        Error(TheOrderCannotBeReleasedIfThereAreMatrixEntriesErr, PurchaseHeader."No.");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckMatrixEntries(var PurchaseHeader: Record "Purchase Header")
    begin
    end;
}

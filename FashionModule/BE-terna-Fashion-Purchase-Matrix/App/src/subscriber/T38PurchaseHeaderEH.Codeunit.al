namespace BeTerna.Fashion.Purchase.OrderMatrix.Subscriber;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Vendor;
using System.Security.User;

codeunit 5618864 T38PurchaseHeaderEH
{
    Access = Public;
    Permissions =
        tabledata "User Setup" = R;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterDeleteEvent(var Rec: Record "Purchase Header"; RunTrigger: Boolean)
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        if Rec.IsTemporary() then
            exit;

        if not RunTrigger then
            exit;

        PurchaseOrderMatrixMgt.DeletePurchMatrixHeadersForPurchaseHeader(Rec);
        PurchaseOrderMatrixMgt.DeletePurchMatrixLinesForPurchaseHeader(Rec);
        PurchaseOrderMatrixMgt.DeletePurchMatrixEntriesForPurchaseHeader(Rec);
        PurchaseOrderMatrixMgt.DeletePurchaseOrderMatrixRecordingLock(Enum::"Purch Matrix Source Type"::"Purchase Header", Rec);
    end;


#pragma warning disable LC0095
    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterCopyBuyFromVendorFieldsFromVendor, '', false, false)]
    local procedure OnAfterCopyBuyFromVendorFieldsFromVendor(var PurchaseHeader: Record "Purchase Header"; Vendor: Record Vendor; xPurchaseHeader: Record "Purchase Header")
    begin
        InitDistributionDirectionFromVendor(PurchaseHeader, Vendor);
    end;
#pragma warning restore LC0095

    local procedure InitDistributionDirectionFromVendor(var PurchaseHeader: Record "Purchase Header"; Vendor: Record Vendor)
    begin
        if PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Order then
            exit;

        if PurchaseHeader."BET FN Distribution Direction" <> PurchaseHeader."BET FN Distribution Direction"::" " then
            exit;

        PurchaseHeader.Validate("BET FN Distribution Direction", Vendor."BET FN Distribution Direction"); // TODO validate?
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterInitRecord, '', false, false)]
    local procedure OnAfterInitRecord(var PurchHeader: Record "Purchase Header")
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.SetLoadFields("BET FN Mtx. Recording Type");
        if not UserSetup.Get(UserId()) then
            exit;

        PurchHeader.Validate("BET FN Matrix Recording Type", UserSetup."BET FN Mtx. Recording Type"); // TODO validate?
    end;
}
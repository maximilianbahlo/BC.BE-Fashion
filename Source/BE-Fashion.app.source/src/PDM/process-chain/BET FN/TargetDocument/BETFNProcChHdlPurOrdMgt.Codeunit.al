namespace BEFashion.app.source.BEFashion.app.source;

using Microsoft.Manufacturing.Capacity;
using Microsoft.Purchases.Document;
using BeTerna.PDM.ProcessChain.Document;

codeunit 5232689 "BET FN Proc Ch Hdl Pur Ord Mgt"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN PDM Setup" = r,
        tabledata "BET FN Sample Type" = r;

    procedure GetSampleNoSeriesForPurchHeader(PurchaseHeader: Record "Purchase Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNPDMSetup: Record "BET FN PDM Setup";
    begin
        if ProcessChainLn."BET FN Sample Type" = '' then
            exit;

        BETFNPDMSetup.Get();

        if BETFNPDMSetup."Sample Sales Orders" <> '' then
            PurchaseHeader."No. Series" := BETFNPDMSetup."Sample Sales Orders"
    end;

    procedure GetSampleValuesForPurchHeader(PurchaseHeader: Record "Purchase Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNSampleType: Record "BET FN Sample Type";
        BETFNPDMSetup: Record "BET FN PDM Setup";
    begin
        if ProcessChainLn."BET FN Sample Type" = '' then
            exit;

        BETFNSampleType.Get(ProcessChainLn."BET FN Sample Type");
        BETFNPDMSetup.Get();

        if BETFNPDMSetup."Sample Sales Location" <> '' then
            PurchaseHeader.Validate("Location Code", BETFNPDMSetup."Sample Sales Location");

        if BETFNSampleType."Order Type Code" <> '' then
            PurchaseHeader.Validate("BET FN Order Type Variable", BETFNSampleType."Order Type Code");
    end;

}

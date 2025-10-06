namespace BEFashion.app.source.BEFashion.app.source;

using Microsoft.Manufacturing.Capacity;
using Microsoft.Sales.Document;
using BeTerna.PDM.ProcessChain.Document;

codeunit 5232693 "BET FN Proc Ch Hdl Sal Ord Mgt"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN PDM Setup" = r,
        tabledata "BET FN Sample Type" = r;

    procedure GetSampleNoSeriesForSalesHeader(SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNPDMSetup: Record "BET FN PDM Setup";
    begin
        if ProcessChainLn."BET FN Sample Type" = '' then
            exit;

        BETFNPDMSetup.Get();

        if BETFNPDMSetup."Sample Sales Orders" <> '' then
            SalesHeader."No. Series" := BETFNPDMSetup."Sample Sales Orders"
    end;

    procedure GetSampleValuesForSalesHeader(SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNSampleType: Record "BET FN Sample Type";
        BETFNPDMSetup: Record "BET FN PDM Setup";
    begin
        if ProcessChainLn."BET FN Sample Type" = '' then
            exit;

        BETFNSampleType.Get(ProcessChainLn."BET FN Sample Type");
        BETFNPDMSetup.Get();

        if BETFNPDMSetup."Sample Sales Location" <> '' then
            SalesHeader.Validate("Location Code", BETFNPDMSetup."Sample Sales Location");

        if BETFNSampleType."Order Type Code" <> '' then
            SalesHeader.Validate("BET FN Order Type Variable", BETFNSampleType."Order Type Code");
    end;

}

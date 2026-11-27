namespace BeTerna.Fashion.Commission.Test;

using BEterna.Core.FeatureKey;
using BeTerna.Fashion.Commission;
using Microsoft.Purchases.Setup;
using Microsoft.Sales.Setup;
using Microsoft.Warehouse.Setup;
codeunit 91036 LazySetupFixture
{
    Access = Internal;
    SingleInstance = true;
    Permissions =
        tabledata "BET FN Fashion Setup" = rm,
        tabledata "Purchases & Payables Setup" = rm,
        tabledata "Sales & Receivables Setup" = rm,
        tabledata "Warehouse Setup" = rm;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        CoreSetupInitialized: Boolean;

    trigger OnRun()
    var
        BETFNFixCronus: Codeunit FixCronusHelper;
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        BETFNFixCronus.Run();
        InsertSetupTables(); // Test app will not Install product App on AL-GO Pipelines
        SetMissingSalesNumberSeries();
        SetMissingPurchaseNumberSeries();
        SetMissingWarehouseNumberSeries();

        if not CoreSetupInitialized then begin
            FeatureKeyFacade.RegisterFeatureKeys();
            CoreSetupInitialized := true;
        end;

        SetDefaultFashionSetup();
    end;


    local procedure InsertSetupTables()
    var
        InitSetups: Codeunit "Init Setups";
    begin
        InitSetups.FirstInsertAllSetups();
    end;

    local procedure SetMissingSalesNumberSeries()
    var
        SalesSetup: Record "Sales & Receivables Setup";
        LibraryERM: Codeunit "Library - ERM";
    begin
        if not SalesSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesSetup.TableCaption(), '');
        if SalesSetup."Order Nos." = '' then
            SalesSetup.Validate("Order Nos.", LibraryERM.CreateNoSeriesCode('SO'));
        if SalesSetup."Invoice Nos." = '' then
            SalesSetup.Validate("Invoice Nos.", LibraryERM.CreateNoSeriesCode('SI'));
        if SalesSetup."Credit Memo Nos." = '' then
            SalesSetup.Validate("Credit Memo Nos.", LibraryERM.CreateNoSeriesCode('SC'));
        if SalesSetup."Return Order Nos." = '' then
            SalesSetup.Validate("Return Order Nos.", LibraryERM.CreateNoSeriesCode('SR'));

        SetMissingPostedSalesNumberSeries(SalesSetup);
        SalesSetup.Modify(true);
    end;

    local procedure SetMissingPostedSalesNumberSeries(var SalesSetup: Record "Sales & Receivables Setup")
    var
        LibraryERM: Codeunit "Library - ERM";
    begin
        if SalesSetup."Posted Invoice Nos." = '' then
            SalesSetup.Validate("Posted Invoice Nos.", LibraryERM.CreateNoSeriesCode('SF'));
        if SalesSetup."Posted Shipment Nos." = '' then
            SalesSetup.Validate("Posted Shipment Nos.", LibraryERM.CreateNoSeriesCode('SS'));
        if SalesSetup."Posted Credit Memo Nos." = '' then
            SalesSetup.Validate("Posted Credit Memo Nos.", LibraryERM.CreateNoSeriesCode('SG'));
        if SalesSetup."Posted Return Receipt Nos." = '' then
            SalesSetup.Validate("Posted Return Receipt Nos.", LibraryERM.CreateNoSeriesCode('ST'));
    end;

    local procedure SetMissingPurchaseNumberSeries()
    var
        PurchaseSetup: Record "Purchases & Payables Setup";
        LibraryERM: Codeunit "Library - ERM";
    begin
        if not PurchaseSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseSetup.TableCaption(), '');
        if PurchaseSetup."Order Nos." = '' then
            PurchaseSetup.Validate("Order Nos.", LibraryERM.CreateNoSeriesCode('PO'));
        if PurchaseSetup."Invoice Nos." = '' then
            PurchaseSetup.Validate("Invoice Nos.", LibraryERM.CreateNoSeriesCode('PI'));
        if PurchaseSetup."Credit Memo Nos." = '' then
            PurchaseSetup.Validate("Credit Memo Nos.", LibraryERM.CreateNoSeriesCode('PC'));
        if PurchaseSetup."Return Order Nos." = '' then
            PurchaseSetup.Validate("Return Order Nos.", LibraryERM.CreateNoSeriesCode('PR'));

        SetMissingPostedPurchaseNumberSeries(PurchaseSetup);
        PurchaseSetup.Modify(true);
    end;

    local procedure SetMissingPostedPurchaseNumberSeries(var PurchaseSetup: Record "Purchases & Payables Setup")
    var
        LibraryERM: Codeunit "Library - ERM";
    begin
        if PurchaseSetup."Posted Invoice Nos." = '' then
            PurchaseSetup.Validate("Posted Invoice Nos.", LibraryERM.CreateNoSeriesCode('PF'));
        if PurchaseSetup."Posted Receipt Nos." = '' then
            PurchaseSetup.Validate("Posted Receipt Nos.", LibraryERM.CreateNoSeriesCode('PE'));
        if PurchaseSetup."Posted Credit Memo Nos." = '' then
            PurchaseSetup.Validate("Posted Credit Memo Nos.", LibraryERM.CreateNoSeriesCode('PG'));
        if PurchaseSetup."Posted Return Shpt. Nos." = '' then
            PurchaseSetup.Validate("Posted Return Shpt. Nos.", LibraryERM.CreateNoSeriesCode('PS'));
    end;

    local procedure SetMissingWarehouseNumberSeries()
    var
        WarehouseSetup: Record "Warehouse Setup";
        LibraryERM: Codeunit "Library - ERM";
    begin
        if not WarehouseSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(WarehouseSetup.TableCaption(), '');
        if WarehouseSetup."Whse. Receipt Nos." = '' then
            WarehouseSetup.Validate("Whse. Receipt Nos.", LibraryERM.CreateNoSeriesCode('WR'));
        if WarehouseSetup."Posted Whse. Receipt Nos." = '' then
            WarehouseSetup.Validate("Posted Whse. Receipt Nos.", LibraryERM.CreateNoSeriesCode('WP'));

        WarehouseSetup.Modify(true);
    end;

    local procedure SetDefaultFashionSetup()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNFashionSetup.TableCaption(), '');
#pragma warning disable PC0037 // Fashion Setup belongs to a dependency; its validation side effects are not part of this fixture.
        BETFNFashionSetup."Suppress Commit" := false;
        BETFNFashionSetup."PostWithemptGen.Bus.PosGr.allo" := true;
#pragma warning restore PC0037
        BETFNFashionSetup.Modify(false);
    end;
}
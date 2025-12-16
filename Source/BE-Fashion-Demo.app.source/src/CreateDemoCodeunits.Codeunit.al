namespace BeTerna.Fashion.Demo;

using Microsoft.Sales.Customer;
using BeTerna.Fashion.Demo.Warehouse;
using BeTerna.Fashion.Demo.Core;
using Microsoft.Finance.RoleCenters;
using BeTerna.Fashion.Demo.Finance;
using BeTerna.Fashion.Demo.Purchase;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Consi;
using BeTerna.Fashion.Demo.MerchandiseMgt;
using BeTerna.Fashion.Demo.Pricing;

codeunit 5240976 "Create Demo Codeunits"
{
    Access = Internal;

    trigger OnRun()
    begin
        CallDemo();
    end;

    local procedure CallDemo()
    var
        BEFashionCoreImpl: Codeunit "BE-Fashion Core Impl";
        BEFashionFinanceImpl: Codeunit "BE-Fashion Finance Impl";
        BEFashionInventoryImpl: Codeunit "BE-Fashion Inventory Impl";
        BEFashionWarehouseImpl: Codeunit "BE-Fashion Warehouse Impl";
        BEFashionPurchaseImpl: Codeunit "BE-Fashion Purchase Impl";
        BEFashionSalesImpl: Codeunit "BE-Fashion Sales Impl";
        BEFashionConsignmentImpl: Codeunit "BE-Fashion Consignment Impl";
        BEFashionMerchandiseMgtImpl: Codeunit "BE-Fashion MerchandiseMgt Impl";
        BeFashionPricingImpl: Codeunit "BE-Fashion Pricing Impl";

    begin
        BEFashionCoreImpl.CreateSetupData();
        BEFashionCoreImpl.CreateMasterData();
        BEFashionCoreImpl.CreateTransactionalData();
        BEFashionCoreImpl.CreateHistoricalData();

        BEFashionFinanceImpl.CreateSetupData();
        BEFashionFinanceImpl.CreateMasterData();
        BEFashionFinanceImpl.CreateTransactionalData();
        BEFashionFinanceImpl.CreateHistoricalData();

        BEFashionInventoryImpl.CreateSetupData();
        BEFashionInventoryImpl.CreateMasterData();
        BEFashionInventoryImpl.CreateTransactionalData();
        BEFashionInventoryImpl.CreateHistoricalData();

        BEFashionConsignmentImpl.CreateSetupData();
        BEFashionConsignmentImpl.CreateMasterData();
        BEFashionConsignmentImpl.CreateTransactionalData();
        BEFashionConsignmentImpl.CreateHistoricalData();

        BEFashionMerchandiseMgtImpl.CreateSetupData();
        BEFashionMerchandiseMgtImpl.CreateMasterData();
        BEFashionMerchandiseMgtImpl.CreateTransactionalData();
        BEFashionMerchandiseMgtImpl.CreateHistoricalData();

        BeFashionPricingImpl.CreateSetupData();
        BeFashionPricingImpl.CreateMasterData();
        BeFashionPricingImpl.CreateTransactionalData();
        BeFashionPricingImpl.CreateHistoricalData();

        BEFashionWarehouseImpl.CreateSetupData();
        BEFashionWarehouseImpl.CreateMasterData();
        BEFashionWarehouseImpl.CreateTransactionalData();
        BEFashionWarehouseImpl.CreateHistoricalData();

        BEFashionPurchaseImpl.CreateSetupData();
        BEFashionPurchaseImpl.CreateMasterData();
        BEFashionPurchaseImpl.CreateTransactionalData();
        BEFashionPurchaseImpl.CreateHistoricalData();

        BEFashionSalesImpl.CreateSetupData();
        BEFashionSalesImpl.CreateMasterData();
        BEFashionSalesImpl.CreateTransactionalData();
        BEFashionSalesImpl.CreateHistoricalData();
    end;
}
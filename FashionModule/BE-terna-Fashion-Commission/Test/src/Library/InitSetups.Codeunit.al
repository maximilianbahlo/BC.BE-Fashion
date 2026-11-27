namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Foundation.Reporting;
using Microsoft.Purchases.Setup;
using Microsoft.Sales.Setup;
using System.Environment;
using System.Visualization;
using BeTerna.Fashion.Commission.Setup;

codeunit 91040 "Init Setups"
{
    Access = Internal;
    Subtype = Install;
    Permissions = tabledata "BET FN BE Warehouse Setup" = ri,
        tabledata "BET FN Commission Setup" = ri,
        tabledata CommissionSetup = ri,
        tabledata "BET FN EDI Error Codes Setup" = ri,
        tabledata "BET FN EDI Setup" = ri,
        tabledata "BET FN Fashion Setup" = rmi,
        tabledata "BET FN Intercompany Setup" = ri,
        tabledata "BET FN Item Request Setup" = ri,
        tabledata "BET FN Mob Storemanager Setup" = ri,
        tabledata "BET FN Notification Use Setup" = ri,
        tabledata "BET FN OLAP Setup" = ri,
        tabledata "BET FN Package Pre. Setup" = ri,
        tabledata "BET FN PDM Setup" = ri,
        tabledata "BET FN Picking Prpsl Bat Setup" = ri,
        tabledata "BET FN Print Container Setup" = ri,
        tabledata "BET FN Providing Setup" = ri,
        tabledata "BET FN Quality Check Setup" = ri,
        tabledata "BET FN Scan Check Source Table" = ri,
        tabledata "Purchases & Payables Setup" = ri,
        tabledata "Report Selections" = rid,
        tabledata "Sales & Receivables Setup" = ri;

    procedure FirstInsertAllSetups()
    begin
        this.InsertWarehouseSetup();
        this.InsertCommissionSetups();
        this.InsertFashionSetups();
        this.InsertEDISetups();
        this.InsertDocumentSetups();
        this.InsertOperationalSetups();
    end;

    local procedure InsertWarehouseSetup()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        if not BETFNBEWarehouseSetup.Get() then begin
            BETFNBEWarehouseSetup.Init();
            BETFNBEWarehouseSetup.Insert(false);
        end;
    end;

    local procedure InsertCommissionSetups()
    var
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        CommissionSetup: Record CommissionSetup;
    begin
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Insert(false);
        end;

        if not CommissionSetup.Get() then begin
            CommissionSetup.Init();
            CommissionSetup.Insert(false);
        end;
    end;

    local procedure InsertFashionSetups()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        BETFNQualityCheckSetup: Record "BET FN Quality Check Setup";
    begin
        if not BETFNFashionSetup.Get() then begin
            BETFNFashionSetup.Init();
            BETFNFashionSetup.Insert(false);
        end;

        if not BETFNIntercompanySetup.Get() then begin
            BETFNIntercompanySetup.Init();
            BETFNIntercompanySetup.Insert(false);
        end;

        if not BETFNItemRequestSetup.Get() then begin
            BETFNItemRequestSetup.Init();
            BETFNItemRequestSetup.Insert(false);
        end;

        if not BETFNPDMSetup.Get() then begin
            BETFNPDMSetup.Init();
            BETFNPDMSetup.Insert(false);
        end;

        if not BETFNProvidingSetup.Get() then begin
            BETFNProvidingSetup.Init();
            BETFNProvidingSetup.Insert(false);
        end;

        if not BETFNQualityCheckSetup.Get() then begin
            BETFNQualityCheckSetup.Init();
            BETFNQualityCheckSetup.Insert(false);
        end;
    end;

    local procedure InsertEDISetups()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
    begin
        if not BETFNEDISetup.Get() then begin
            BETFNEDISetup.Init();
            BETFNEDISetup.Insert(false);
        end;

        if not BETFNEDIErrorCodesSetup.Get() then begin
            BETFNEDIErrorCodesSetup.Init();
            BETFNEDIErrorCodesSetup.Insert(false);
        end;
    end;

    local procedure InsertDocumentSetups()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        if not PurchasesPayablesSetup.Get() then begin
            PurchasesPayablesSetup.Init();
            PurchasesPayablesSetup.Insert(false);
        end;

        if not BETFNPackagePreSetup.Get() then begin
            BETFNPackagePreSetup.Init();
            BETFNPackagePreSetup.Insert(false);
        end;

        if not SalesReceivablesSetup.Get() then begin
            SalesReceivablesSetup.Init();
            SalesReceivablesSetup.Insert(false);
        end;
    end;

    local procedure InsertOperationalSetups()
    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        BETFNPickingPrpslBatSetup: Record "BET FN Picking Prpsl Bat Setup";
        BETFNPrintContainerSetup: Record "BET FN Print Container Setup";
        BETFNNotificationUseSetup: Record "BET FN Notification Use Setup";
    begin
        if not BETFNOLAPSetup.Get() then begin
            BETFNOLAPSetup.Init();
            BETFNOLAPSetup.Insert(false);
        end;

        if not BETFNMobStoremanagerSetup.Get() then begin
            BETFNMobStoremanagerSetup.Init();
            BETFNMobStoremanagerSetup.Insert(false);
        end;

        if not BETFNPickingPrpslBatSetup.Get() then begin
            BETFNPickingPrpslBatSetup.Init();
            BETFNPickingPrpslBatSetup.Insert(false);
        end;

        if not BETFNPrintContainerSetup.Get() then begin
            BETFNPrintContainerSetup.Init();
            BETFNPrintContainerSetup.Insert(false);
        end;

        if not BETFNNotificationUseSetup.Get() then begin
            BETFNNotificationUseSetup.Init();
            BETFNNotificationUseSetup.Insert(false);
        end;
    end;
}
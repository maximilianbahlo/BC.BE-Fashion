codeunit 5079499 "BET FN OnInstall"
{
    Access = Internal;
    Subtype = Install;
    Permissions = tabledata "BET FN BE Warehouse Setup" = ri,
                      tabledata "BET FN Commission Setup" = ri,
                      tabledata "BET FN Control Line Co Setup" = ri,
                      tabledata "BET FN Document Footer Setup" = ri,
                      tabledata "BET FN EDI Error Codes Setup" = ri,
                      tabledata "BET FN EDI Setup" = ri,
                      tabledata "BET FN Fashion Setup" = rmi,
                      tabledata "BET FN IN EDI Message Setup" = ri,
                      tabledata "BET FN Intercompany Setup" = ri,
                      tabledata "BET FN Item Request Setup" = ri,
                      tabledata "BET FN Mob Storemanager Setup" = ri,
                      tabledata "BET FN Notification Use Setup" = ri,
                      tabledata "BET FN OLAP Setup" = ri,
                      tabledata "BET FN Package Pre. Setup" = ri,
                      tabledata "BET FN PDM Setup" = ri,
                      tabledata "BET FN Picking Prpsl Bat Setup" = ri,
                      tabledata "BET FN Planning Setup" = ri,
                      tabledata "BET FN Print Container Setup" = ri,
                      tabledata "BET FN Providing Setup" = ri,
                      tabledata "BET FN Quality Check Setup" = ri,
                      tabledata "BET FN Store Mgt Cue" = r,
                      tabledata "Purchases & Payables Setup" = ri,
                      tabledata "Report Selections" = rid,
                      tabledata "Sales & Receivables Setup" = ri;

    trigger OnInstallAppPerCompany()
    begin
        this.FirstInsertAllSetups(); // Add new setups here
        this.AddFashionFeatureKeys();
        this.InsertCueSetup();
        this.SetupReports();
        this.SetAutoTestMode();
    end;

    procedure FirstInsertAllSetups()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        BETFNQualityCheckSetup: Record "BET FN Quality Check Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        INEDIMessageSetup: Record "BET FN IN EDI Message Setup";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNPlanningSetup: Record "BET FN Planning Setup";
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
        BETFNControlLineCoSetup: Record "BET FN Control Line Co Setup";
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        BETFNPickingPrpslBatSetup: Record "BET FN Picking Prpsl Bat Setup";
        BETFNDocumentFooterSetup: Record "BET FN Document Footer Setup";
        BETFNPrintContainerSetup: Record "BET FN Print Container Setup";
        BETFNNotificationUseSetup: Record "BET FN Notification Use Setup";
    begin
        if not BETFNBEWarehouseSetup.Get() then begin
            BETFNBEWarehouseSetup.Init();
            BETFNBEWarehouseSetup.Insert();
        end;

        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Insert();
        end;

        if not BETFNFashionSetup.Get() then begin
            BETFNFashionSetup.Init();
            BETFNFashionSetup.Insert();
        end;

        if not BETFNIntercompanySetup.Get() then begin
            BETFNIntercompanySetup.Init();
            BETFNIntercompanySetup.Insert();
        end;

        if not BETFNItemRequestSetup.Get() then begin
            BETFNItemRequestSetup.Init();
            BETFNItemRequestSetup.Insert();
        end;

        if not BETFNPDMSetup.Get() then begin
            BETFNPDMSetup.Init();
            BETFNPDMSetup.Insert();
        end;

        if not BETFNProvidingSetup.Get() then begin
            BETFNProvidingSetup.Init();
            BETFNProvidingSetup.Insert();
        end;

        if not BETFNQualityCheckSetup.Get() then begin
            BETFNQualityCheckSetup.Init();
            BETFNQualityCheckSetup.Insert();
        end;

        if not BETFNEDISetup.Get() then begin
            BETFNEDISetup.Init();
            BETFNEDISetup.Insert();
        end;

        if not BETFNEDIErrorCodesSetup.Get() then begin
            BETFNEDIErrorCodesSetup.Init();
            BETFNEDIErrorCodesSetup.Insert();
        end;

        if not INEDIMessageSetup.Get() then begin
            INEDIMessageSetup.Init();
            INEDIMessageSetup.Insert();
        end;

        if not PurchasesPayablesSetup.Get() then begin
            PurchasesPayablesSetup.Init();
            PurchasesPayablesSetup.Insert();
        end;

        if not BETFNPackagePreSetup.Get() then begin
            BETFNPackagePreSetup.Init();
            BETFNPackagePreSetup.Insert();
        end;

        if not SalesReceivablesSetup.Get() then begin
            SalesReceivablesSetup.Init();
            SalesReceivablesSetup.Insert();
        end;

        if not BETFNOLAPSetup.Get() then begin
            BETFNOLAPSetup.Init();
            BETFNOLAPSetup.Insert();
        end;

        if not BETFNPlanningSetup.Get() then begin
            BETFNPlanningSetup.Init();
            BETFNPlanningSetup.Insert();
        end;

        if not BETFNControlLineCoSetup.Get() then begin
            BETFNControlLineCoSetup.Init();
            BETFNControlLineCoSetup.Insert();
        end;

        if not BETFNMobStoremanagerSetup.Get() then begin
            BETFNMobStoremanagerSetup.Init();
            BETFNMobStoremanagerSetup.Insert();
        end;

        if not BETFNPickingPrpslBatSetup.Get() then begin
            BETFNPickingPrpslBatSetup.Init();
            BETFNPickingPrpslBatSetup.Insert();
        end;

        if not BETFNDocumentFooterSetup.Get() then begin
            BETFNDocumentFooterSetup.Init();
            BETFNDocumentFooterSetup.Insert();
        end;

        if not BETFNPrintContainerSetup.Get() then begin
            BETFNPrintContainerSetup.Init();
            BETFNPrintContainerSetup.Insert();
        end;

        if not BETFNNotificationUseSetup.Get() then begin
            BETFNNotificationUseSetup.Init();
            BETFNNotificationUseSetup.Insert();
        end;
    end;


    local procedure AddFashionFeatureKeys()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateCronusWhseShipmentPostingFeatureKey();
        BETFNFeatureKeyMgt.CreateCronusEDIFieldLengthFeatureKey();
        BETFNFeatureKeyMgt.CreateIngredientContentFibreFeatureKey();
        BETFNFeatureKeyMgt.CreatePurchasingBlockedFeatureKey();
        BETFNFeatureKeyMgt.CreateShippingStationFeatureKey();
        BETFNFeatureKeyMgt.CreateCancelEntryFeatureKey();
        BETFNFeatureKeyMgt.CreateEDIPtnrAllocTypeEnumFeatureKey();
        BETFNFeatureKeyMgt.CreateModernEDIGeneralFeatureKey();
    end;

    local procedure InsertCueSetup()
    var
        BETFNStoreMgtCue: Record "BET FN Store Mgt Cue";
        CuesAndKPIs: Codeunit "Cues And KPIs";
    begin
        // [storemanager]
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Whse. Rcpt. from Purch. Orders"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Whse. Rcpt. from Trans. Orders"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Whse. Rcpt. from Item Requests"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Item Request To Ship"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Rest. No of L Scan not starte"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Rest. No of L Scan start nfin"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("No. of Loc. Scan not started"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("No. of Loc. Scan startnot fin"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Price Management - Open"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Open Price Notifications"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Trans. Ords. from Item Rqsts"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Scan Checks WR from PurchOrd"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Scan Checks WR from TransOrd"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Scan Checks WR from Item Rqst"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
        CuesAndKPIs.InsertData(Database::"BET FN Store Mgt Cue", BETFNStoreMgtCue.FieldNo("Scan Checks TO from Item Rqst"), Enum::"Cues And KPIs Style"::None, 0, Enum::"Cues And KPIs Style"::None, 1, Enum::"Cues And KPIs Style"::Unfavorable);
    end;

    local procedure SetupReports()
    var
    begin
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Ret.Rcpt.", 5079231);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Order", 5079320);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Return", 5079321);
        SetupSingleReport(Enum::"Report Selection Usage"::Inv1, 5079397);
        SetupSingleReport(Enum::"Report Selection Usage"::Inv2, 5079398);
        SetupSingleReport(Enum::"Report Selection Usage"::Inv3, 5079399);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Order", 5079400);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Invoice", 5079401);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Shipment", 5079402);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Cr.Memo", 5079403);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Return", 5079404);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Invoice", 5079405);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Cr.Memo", 5079406);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Ret.Shpt.", 5079407);
    end;

    local procedure SetupSingleReport(Usage: Enum "Report Selection Usage"; ReportID: Integer)
    var
        ReportSelections: Record "Report Selections";
    begin
        ReportSelections.Reset();
        ReportSelections.SetRange(Usage, Usage);
        ReportSelections.SetRange(Sequence, '1');
        ReportSelections.SetFilter("Report ID", '<>%1&<49999', ReportID); // #27324 only replace cronus reports
        if ReportSelections.FindFirst() then begin
            ReportSelections.Delete(true);

            ReportSelections.Init();
            ReportSelections.Usage := Usage;
            ReportSelections.Sequence := '1';
            ReportSelections.Validate("Report ID", ReportID);
            ReportSelections.Insert(true);
        end;
    end;

    procedure SetAutoTestMode()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        EnvironmentInformation: Codeunit "Environment Information";
    begin
        if not BETFNFashionSetup.Get() then
            exit;

        if EnvironmentInformation.IsSandbox() then begin
            BETFNFashionSetup."Test Database" := true;
            BETFNFashionSetup.Modify();
        end
    end;
}
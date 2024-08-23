/// <summary>
/// [fn-core] [install]
/// This codeunit initializes BE-terna Fashion when the extensions is installed. 
/// Modules: [be-code] [be-warehouse] [commission] [component-providing] [file-transfer] [fn-core] 
///          [helper] [pdm] [quality-check] [shipping-agent-label] [storemanager] [item-request]
/// </summary>
codeunit 5079258 "BET FN Install"
{
    Subtype = Install;

    trigger OnInstallAppPerDatabase();
    var
        myAppInfo: ModuleInfo;
    begin
        // Get info about the currently executing module
        NavApp.GetCurrentModuleInfo(myAppInfo);

        // A 'DataVersion' of 0.0.0.0 indicates a 'fresh/new' install
        if myAppInfo.DataVersion = Version.Create(0, 0, 0, 0) then
            HandleFreshInstall()
        else
            // If not a fresh install, then we are Re-installing the same version of the extension
            HandleReinstall();
    end;

    trigger OnInstallAppPerCompany()
    begin
        InsertCueSetup();
        SetupReports();
        // InsertJobQueues();  //hotfix 26759
        AddFashionFeatureKeys();
    end;

    local procedure HandleFreshInstall();
    begin
        // Do work needed the first time this extension is ever installed for this tenant.
        InsertSetups();
    end;

    local procedure HandleReinstall();
    begin
        // Do work needed when reinstalling the same version of this extension back on this tenant.
    end;

    local procedure InsertSetups()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        BETFNQualityCheckSetup: Record "BET FN Quality Check Setup";
        Company: Record Company;
    begin

        Company.Reset();
        if Company.FindSet() then
            repeat
                // [be-warehouse]
                if BETFNBEWarehouseSetup.ChangeCompany(Company.Name) then
                    if not BETFNBEWarehouseSetup.Get() then begin
                        BETFNBEWarehouseSetup.Init();
                        BETFNBEWarehouseSetup.Insert();
                    end;

                // [commission]
                if BETFNCommissionSetup.ChangeCompany(Company.Name) then
                    if not BETFNCommissionSetup.Get() then begin
                        BETFNCommissionSetup.Init();
                        BETFNCommissionSetup.Insert();
                    end;

                // [component-providing]
                if BETFNProvidingSetup.ChangeCompany(Company.Name) then
                    if not BETFNProvidingSetup.Get() then begin
                        BETFNProvidingSetup.Init();
                        BETFNProvidingSetup.Insert();
                    end;

                // [fn-core]
                if BETFNFashionSetup.ChangeCompany(Company.Name) then
                    if not BETFNFashionSetup.Get() then begin
                        BETFNFashionSetup.Init();
                        BETFNFashionSetup.Insert();
                    end;

                // [helper]
                if BETFNIntercompanySetup.ChangeCompany(Company.Name) then
                    if not BETFNIntercompanySetup.Get() then begin
                        BETFNIntercompanySetup.Init();
                        BETFNIntercompanySetup.Insert();
                    end;

                // [pdm]
                if BETFNPDMSetup.ChangeCompany(Company.Name) then
                    if not BETFNPDMSetup.Get() then begin
                        BETFNPDMSetup.Init();
                        BETFNPDMSetup.Insert();
                    end;

                // [quality-check]
                if BETFNQualityCheckSetup.ChangeCompany(Company.Name) then
                    if not BETFNQualityCheckSetup.Get() then begin
                        BETFNQualityCheckSetup.Init();
                        BETFNQualityCheckSetup.Insert();
                    end;

                // [item-request]
                if BETFNItemRequestSetup.ChangeCompany(Company.Name) then
                    if not BETFNItemRequestSetup.Get() then begin
                        BETFNItemRequestSetup.Init();
                        BETFNItemRequestSetup.Insert();
                    end;

            until Company.Next() = 0;
    end;


    local procedure InsertJobQueues()
    var
        Company: Record Company;
        JobQueueEntry: Record "Job Queue Entry";
    begin
        Company.Reset();
        if Company.FindSet() then
            repeat
                if JobQueueEntry.ChangeCompany(Company.Name) then begin
                    // [item-request]
                    if not JobQueueEntry.FindJobQueueEntry(JobQueueEntry."Object Type to Run"::Codeunit, Codeunit::"BET FN Del Rec Item Requests") then begin
                        JobQueueEntry.Init();
                        JobQueueEntry.Validate("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
                        JobQueueEntry.Validate("Object ID to Run", Codeunit::"BET FN Del Rec Item Requests");
                        JobQueueEntry.Insert(true);
                    end;
                    // [store-manager]
                    if not JobQueueEntry.FindJobQueueEntry(JobQueueEntry."Object Type to Run"::Codeunit, Codeunit::"BET FN Del Old Docs With No Ln") then begin
                        JobQueueEntry.Init();
                        JobQueueEntry.Validate("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
                        JobQueueEntry.Validate("Object ID to Run", Codeunit::"BET FN Del Old Docs With No Ln");
                        JobQueueEntry.Insert(true);
                    end;
                end;
            until Company.Next() = 0;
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

    procedure SetupReports()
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

    /// <summary>
    /// Cronus warehouse shipment posting
    /// </summary>
    local procedure AddFashionFeatureKeys()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNFeatureKeyMgt.CreateCronusWhseShipmentPostingFeatureKey();
        BETFNFeatureKeyMgt.CreateCronusOverReceiptHandlingFeatureKey();
    end;
}

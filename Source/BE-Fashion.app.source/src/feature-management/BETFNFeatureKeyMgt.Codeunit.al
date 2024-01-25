codeunit 5079386 "BET FN Feature Key Mgt"
{

    var
        CronusWhseShipmentPostingLbl: Label 'Be-Fashion-20742-CronusWhseShipPosting-20240108', Locked = true;
        BETFNFeatureMgtFacade: Codeunit "BET FN Feature Mgt Facade";

    procedure IsCronusWhseShipmentPostingEnabled(): Boolean
    begin
        exit(BETFNFeatureMgtFacade.IsEnabled(GetCronusWhseShipmentPostingFeatureKey()));
    end;

    internal procedure CreateCronusWhseShipmentPostingFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        EnvironmentInformation: Codeunit "Environment Information";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        FeatureKeyLbl: Text[50];
    begin
        // #dev.. enable feature in testsystems only
        if EnvironmentInformation.IsProduction() then
            exit;

        if BETFNFashionSetup.Get() then
            if not BETFNFashionSetup."Test Database" then
                exit;
        // .. #dev

        FeatureKeyLbl := GetCronusWhseShipmentPostingFeatureKey();
        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;

        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use cronus codeunit 5763 "Whse.-Post Shipment" to post warehouse shipments';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/20742';
        BETFNFeatureKey."Is One Way" := false;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure GetCronusWhseShipmentPostingFeatureKey(): Text[50]
    begin
        exit(CronusWhseShipmentPostingLbl);
    end;

    internal procedure HandleOnAfterFeatureDisableConfirmed(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
        case BETFNFeatureKey.ID of
            CronusWhseShipmentPostingLbl:
                DisableCronusWhseShipmentPosting();
        end;
    end;

    /// <summary>
    /// Delete Feature Data Update Status. Table stores feature data update status per company.
    /// </summary>
    local procedure DisableCronusWhseShipmentPosting()
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.Reset();
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", GetCronusWhseShipmentPostingFeatureKey());
        BETFNFeatureDataUpdateSts.DeleteAll();
    end;

}

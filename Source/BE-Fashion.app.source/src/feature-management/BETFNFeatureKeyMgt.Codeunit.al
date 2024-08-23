codeunit 5079386 "BET FN Feature Key Mgt"
{

    var

        BETFNFeatureMgtFacade: Codeunit "BET FN Feature Mgt Facade";
        CronusWhseShipmentPostingLbl: Label 'Be-Fashion-20742-CronusWhseShipPosting-20240108', Locked = true;
        CronusOverReceiptHandlingLbl: Label 'Be-Fashion-32384-CronusOverReceipt-20240726', Locked = true;

    procedure IsCronusWhseShipmentPostingEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetCronusWhseShipmentPostingFeatureKey());
        OnIsCronusWhseShipmentPostingEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    procedure IsCronusOverReceiptHandlingEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetCronusOverReceiptHandlingFeatureKey());
        OnIsCronusOverReceiptHandlingEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure CreateCronusWhseShipmentPostingFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := GetCronusWhseShipmentPostingFeatureKey();
        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;

        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := '[BETA] Use cronus codeunit 5763 "Whse.-Post Shipment" to post warehouse shipments';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/20742';
        BETFNFeatureKey."Is One Way" := false;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure CreateCronusOverReceiptHandlingFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := GetCronusOverReceiptHandlingFeatureKey();

        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;

        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use cronus over receipt handling in whse. receipts';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/32384';
        BETFNFeatureKey."Is One Way" := false;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure GetCronusWhseShipmentPostingFeatureKey(): Text[50]
    begin
        exit(CronusWhseShipmentPostingLbl);
    end;

    internal procedure GetCronusOverReceiptHandlingFeatureKey(): Text[50]
    begin
        exit(CronusOverReceiptHandlingLbl);
    end;

    internal procedure HandleOnAfterFeatureDisableConfirmed(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
        case BETFNFeatureKey.ID of
            CronusWhseShipmentPostingLbl:
                DisableCronusWhseShipmentPosting();

            CronusOverReceiptHandlingLbl:
                DisableCronusOverReceiptHandling();
        end;
    end;

    internal procedure HandleOnAfterFeatureEnableConfirmed(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
        case BETFNFeatureKey.ID of
            CronusOverReceiptHandlingLbl:
                ShowOverReceiptBIMessage();
        end;
    end;

    local procedure ShowOverReceiptBIMessage()
    var
        OverReceiptBIMsg: Label 'Please check if any BI reports must be changed to use the cronus Over-Receipt Quantity field in the purchase line tables.';
    begin
        if GuiAllowed() then
            Message(OverReceiptBIMsg);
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

    local procedure DisableCronusOverReceiptHandling()
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.Reset();
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", GetCronusOverReceiptHandlingFeatureKey());
        BETFNFeatureDataUpdateSts.DeleteAll();
    end;


    [IntegrationEvent(false, false)]
    local procedure OnIsCronusWhseShipmentPostingEnabled(var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsCronusOverReceiptHandlingEnabled(var Result: Boolean)
    begin
    end;
}

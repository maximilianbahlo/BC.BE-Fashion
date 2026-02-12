#pragma warning disable AA0228
codeunit 5079386 "BET FN Feature Key Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Item Category Con" = ri,
                      tabledata "BET FN EDI Ptnr ItemHrchyConv" = rid,
                      tabledata "BET FN EDI Ptnr ProdGrConv" = rid,
#pragma warning disable AL0432
                      tabledata "BET FN EDI Ptnr ItemHrchy Conv" = r,
                      tabledata "BET FN EDI Ptnr Prod Gr Conv" = r,
                      tabledata "BET FN EDI Item Category Conv" = r,
#pragma warning restore AL0432
                      tabledata "BET FN Feature Data Update Sts" = rd,
                      tabledata "BET FN Feature Key" = ri,
                      tabledata "BET FN Purch. Canc. Entry Ar." = rid,
                      tabledata "BET FN Purchase Cancel Entry" = rid,
                      tabledata "BET FN Sales Canc. Entry Ar." = rid,
                      tabledata "BET FN Sales Cancel Entry" = rid,
                      tabledata "Item Variant" = rm,
                      tabledata "Purchase Line" = rm,
                      tabledata "Purchase Line Archive" = rm,
                      tabledata "Sales Line" = rm,
                      tabledata "Sales Line Archive" = rm;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    var
        BETFNFeatureMgtFacade: Codeunit "BET FN Feature Mgt Facade";
        CronusWhseShipmentPostingLbl: Label 'Be-Fashion-20742-CronusWhseShipPosting-20240108', Locked = true;
        CronusEDIFieldLengthLbl: Label 'Be-Fashion-32422-EDIFieldLength-20241108', Locked = true;
        IngredientContentFibreLbl: Label 'Be-Fashion-34007-IngredientContentFibre-20241210', Locked = true;
        CancelEntryLbl: Label 'Be-Fashion-21730-CancelEntry-20250110', Locked = true;
        PurchasingBlockedLbl: Label 'Be-Fashion-32748-PurchasingBlocked-20250204', Locked = true;
        ShippingStationLbl: Label 'Be-Fashion-5407509-ShippingStation-20250214', Locked = true;
        EDIPartnerAllocationTypeEnumLbl: Label 'Be-Fashion-37881-EDIPtnrAllocTypeEnum-20250409', Locked = true;
        ModernEDIGeneralLbl: Label 'Be-Fashion-38743-ModernEDIGeneral-20250703', Locked = true;

    #region [enabled functions]
    procedure IsCronusWhseShipmentPostingEnabled() FeatureEnabled: Boolean;
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        // FeatureEnabled := this.BETFNFeatureMgtFacade.IsEnabled(this.GetCronusWhseShipmentPostingFeatureKey());

        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Cronus Warehouse Posting");
        this.OnIsCronusWhseShipmentPostingEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    [Obsolete('#37755 Pending removal - will be removed (29.0)', '26.0')]
    procedure IsCronusOverReceiptHandlingEnabled() FeatureEnabled: Boolean;
    begin
    end;

    procedure IsCronusEDIFieldLengthEnabled() FeatureEnabled: Boolean;
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        // FeatureEnabled := this.BETFNFeatureMgtFacade.IsEnabled(this.GetCronusEDIFieldLengthFeatureKey());

        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN EDI ItemConversion FieldLength");
        this.OnIsCronusEDIFieldLengthEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    procedure IsIngredientContentFibreEnabled() FeatureEnabled: Boolean;
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        // FeatureEnabled := this.BETFNFeatureMgtFacade.IsEnabled(this.GetIngredientContentFibreFeatureKey());

        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Ingredient Content Fibre");
        this.OnIsIngredientContentFibreEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure IsPurchasingBlockedEnabled() FeatureEnabled: Boolean;
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin

        // FeatureEnabled := this.BETFNFeatureMgtFacade.IsEnabled(this.GetPurchasingBlockedFeatureKey());

        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Purchasing Blocked");
        this.OnIsPurchasingBlockedEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure IsShippingStationEnabled() FeatureEnabled: Boolean;
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        // FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetShippingStationFeatureKey());

        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Shipping Station");
        OnIsShippingStationEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure IsEDIPtnrAllocTypeEnumEnabled() FeatureEnabled: Boolean;
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        // FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled (GetEDIPtnrAllocTypeEnumFeatureKey());

        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN EDI Partner Allocation Type");
        OnIsEDIPtnrAllocTypeEnumEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure IsModernEDIGeneralEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetModernEDIGeneralFeatureKey());
        OnIsModernEDIGeneralEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    #endregion [enabled functions]

    procedure IsCancelEntryEnabled() FeatureEnabled: Boolean;
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        // FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetCancelEntryFeatureKey());

        FeatureEnabled := FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Cancel Entries");
        OnIsCancelEntryEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    #region [create feature key functions]
    internal procedure CreateCronusWhseShipmentPostingFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := this.GetCronusWhseShipmentPostingFeatureKey();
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

    internal procedure CreateCronusEDIFieldLengthFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := this.GetCronusEDIFieldLengthFeatureKey();

        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;

        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use new EDI field length: [10] to [35].';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/32422/';
        BETFNFeatureKey."Is One Way" := true;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure CreateIngredientContentFibreFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := this.GetIngredientContentFibreFeatureKey();

        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;

        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use Fibre Assignement in Ingrediet Content.';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/34007/';
        BETFNFeatureKey."Is One Way" := true;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure CreateCancelEntryFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := GetCancelEntryFeatureKey();

        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;

        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use Cancel Entries.';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/21730/';
        BETFNFeatureKey."Is One Way" := true;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure CreatePurchasingBlockedFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := this.GetPurchasingBlockedFeatureKey();
        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;
        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use Purchasing Blocked instead of BET FN Blocked for Purchase.';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/32748';
        BETFNFeatureKey."Is One Way" := true;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure CreateShippingStationFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := GetShippingStationFeatureKey();
        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;
        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use Shipping Station Scan to assign correct printers';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/36039';
        BETFNFeatureKey."Is One Way" := false;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure CreateEDIPtnrAllocTypeEnumFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := GetEDIPtnrAllocTypeEnumFeatureKey();
        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;
        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use new Allocation Type Enum for EDI Partner Conversion Tables.';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/37881/';
        BETFNFeatureKey."Is One Way" := true;
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    internal procedure CreateModernEDIGeneralFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := GetModernEDIGeneralFeatureKey();
        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;
        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Activate Modern EDI General implementation.';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/38743/';
        BETFNFeatureKey."Is One Way" := false; //TODO: Change to true when upgrade is implemented
        BETFNFeatureKey."Data Update Required" := false;
        BETFNFeatureKey.Insert();
    end;

    #endregion

    #region [get feature key functions]
    internal procedure GetCronusWhseShipmentPostingFeatureKey(): Text[50]
    begin
        exit(this.CronusWhseShipmentPostingLbl);
    end;

    internal procedure GetCronusEDIFieldLengthFeatureKey(): Text[50]
    begin
        exit(this.CronusEDIFieldLengthLbl);
    end;

    internal procedure GetIngredientContentFibreFeatureKey(): Text[50]
    begin
        exit(this.IngredientContentFibreLbl);
    end;

    internal procedure GetCancelEntryFeatureKey(): Text[50]
    begin
        exit(CancelEntryLbl);
    end;

    internal procedure GetShippingStationFeatureKey(): Text[50]
    begin
        exit(ShippingStationLbl);
    end;

    internal procedure GetPurchasingBlockedFeatureKey(): Text[50]
    begin
        exit(this.PurchasingBlockedLbl);
    end;

    internal procedure GetEDIPtnrAllocTypeEnumFeatureKey(): Text[50]
    begin
        exit(this.EDIPartnerAllocationTypeEnumLbl);
    end;

    internal procedure GetModernEDIGeneralFeatureKey(): Text[50]
    begin
        exit(this.ModernEDIGeneralLbl);
    end;

    #endregion [get feature key functions]

    #region [handle feature enable/disable confirmed]
    internal procedure HandleOnAfterFeatureDisableConfirmed(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
        case BETFNFeatureKey.ID of
            this.CronusWhseShipmentPostingLbl:
                this.DisableCronusWhseShipmentPosting();
            this.CancelEntryLbl:
                this.DisableCancelEntry();
            this.ShippingStationLbl:
                this.DisableShippingStation();
            this.IngredientContentFibreLbl:
                this.DisableIngredientContentFibre();
        end;
    end;

    internal procedure HandleOnAfterFeatureEnableConfirmed(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
        case BETFNFeatureKey.ID of
            this.ShippingStationLbl:
                this.ShowShippingStationHint();
            this.ModernEDIGeneralLbl:
                this.ModernEDIGeneralUpgrade();
        end;
    end;

    #endregion [handle feature enable/disable confirmed]

    local procedure ShowShippingStationHint()
    var
        ShipingStationEnabledTxt: Label 'Before Scanning, please define Shipping Stations and assign printers on pages ''Shipping Stations'' and ''Shpg Stat Rel Rpts''.';
    begin
        if GuiAllowed() then
            Message(ShipingStationEnabledTxt);
    end;

    #region [remove feature key from list]
    /// <summary>
    /// Delete Feature Data Update Status. Table stores feature data update status per company.
    /// </summary>
    local procedure DisableCronusWhseShipmentPosting()
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.Reset();
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", this.GetCronusWhseShipmentPostingFeatureKey());
        BETFNFeatureDataUpdateSts.DeleteAll();
    end;

    local procedure DisableIngredientContentFibre()
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.Reset();
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", this.GetIngredientContentFibreFeatureKey());
        BETFNFeatureDataUpdateSts.DeleteAll();
    end;
    #endregion [remove feature key from list]

    local procedure DisableShippingStation()
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.Reset();
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", GetShippingStationFeatureKey());
        BETFNFeatureDataUpdateSts.DeleteAll();
    end;

    local procedure DisableCancelEntry()
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.Reset();
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", GetCancelEntryFeatureKey());
        BETFNFeatureDataUpdateSts.DeleteAll();
    end;

    local procedure ModernEDIGeneralUpgrade()
    var
    begin
        //TODO: Implement Modern EDI General Upgrade
        // This is a placeholder for the upgrade logic.
        LogMessage('ModernEDIGeneralUpgrade', 'Modern EDI General Upgrade is not yet implemented.', Verbosity::Normal, DataClassification::SystemMetadata, TelemetryScope::All, '', '', '', '');
    end;

    #region [publisher]
    [IntegrationEvent(false, false)]
    local procedure OnIsCronusWhseShipmentPostingEnabled(var Result: Boolean)
    begin
    end;

    [Obsolete('#37755 Pending removal - will be removed (29.0)', '26.0')]
    [IntegrationEvent(false, false)]
    local procedure OnIsCronusOverReceiptHandlingEnabled(var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsCronusEDIFieldLengthEnabled(var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsIngredientContentFibreEnabled(var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsPurchasingBlockedEnabled(var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsShippingStationEnabled(var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsCancelEntryEnabled(var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnBeforeBETFNCancelEntryConversion(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure OnIsEDIPtnrAllocTypeEnumEnabled(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsModernEDIGeneralEnabled(var IsHandled: Boolean)
    begin
    end;
    #endregion [publisher]
#pragma warning restore AA0228
}

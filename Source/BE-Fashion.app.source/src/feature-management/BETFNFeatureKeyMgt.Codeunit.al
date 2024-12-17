codeunit 5079386 "BET FN Feature Key Mgt"
{

    var

        BETFNFeatureMgtFacade: Codeunit "BET FN Feature Mgt Facade";
        CronusWhseShipmentPostingLbl: Label 'Be-Fashion-20742-CronusWhseShipPosting-20240108', Locked = true;
        CronusOverReceiptHandlingLbl: Label 'Be-Fashion-32384-CronusOverReceipt-20240726', Locked = true;
        CronusEDIFieldLengthLbl: Label 'Be-Fashion-32422-EDIFieldLength-20241108', Locked = true;
        IngredientContentFibreLbl: Label 'Be-Fashion-34007-IngredientContentFibre-20241210', Locked = true;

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

    procedure IsCronusEDIFieldLengthEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetCronusEDIFieldLengthFeatureKey());
        OnIsCronusEDIFieldLengthEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    procedure IsIngredientContentFibreEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetIngredientContentFibreFeatureKey());
        OnIsIngredientContentFibreEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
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

    internal procedure CreateCronusEDIFieldLengthFeatureKey()
    var
        BETFNFeatureKey: Record "BET FN Feature Key";
        FeatureKeyLbl: Text[50];
    begin
        FeatureKeyLbl := GetCronusEDIFieldLengthFeatureKey();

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
        FeatureKeyLbl := GetIngredientContentFibreFeatureKey();

        if BETFNFeatureKey.Get(FeatureKeyLbl) then
            exit;

        BETFNFeatureKey.Init();
        BETFNFeatureKey.ID := FeatureKeyLbl;
        BETFNFeatureKey.Enabled := Enum::"BET FN Feature Key Status"::Disabled;
        BETFNFeatureKey.Description := 'Use Fibre Assignement in Ingrediet Content.';
        BETFNFeatureKey."Learn More Link" := 'https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/34007/';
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

    internal procedure GetCronusEDIFieldLengthFeatureKey(): Text[50]
    begin
        exit(CronusEDIFieldLengthLbl);
    end;

    internal procedure GetIngredientContentFibreFeatureKey(): Text[50]
    begin
        exit(IngredientContentFibreLbl);
    end;

    internal procedure HandleOnAfterFeatureDisableConfirmed(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
        case BETFNFeatureKey.ID of
            CronusWhseShipmentPostingLbl:
                DisableCronusWhseShipmentPosting();

            CronusOverReceiptHandlingLbl:
                DisableCronusOverReceiptHandling();

            IngredientContentFibreLbl:
                DisableIngredientContentFibre();
        end;
    end;

    internal procedure HandleOnAfterFeatureEnableConfirmed(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
        case BETFNFeatureKey.ID of
            CronusOverReceiptHandlingLbl:
                ShowOverReceiptBIMessage();
            CronusEDIFieldLengthLbl:
                BETFNEDIItemCategoryConvUpgrade();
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

    local procedure DisableIngredientContentFibre()
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.Reset();
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", GetIngredientContentFibreFeatureKey());
        BETFNFeatureDataUpdateSts.DeleteAll();
    end;

    local procedure BETFNEDIItemCategoryConvUpgrade()
    var
#pragma warning disable AL0432
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        BETFNEDIItemCtgryConvUpd: Record "BET FN EDI Item Category Con";
    begin
        if not IsCronusEDIFieldLengthEnabled() then
            exit;

        BETFNEDIItemCategoryConv.Reset();
        BETFNEDIItemCtgryConvUpd.Reset();

        if BETFNEDIItemCategoryConv.FindSet(true) then
            repeat
                if not BETFNEDIItemCtgryConvUpd.Get(BETFNEDIItemCategoryConv."Vendor No. internal", BETFNEDIItemCategoryConv."Vendor Item Category Code", BETFNEDIItemCategoryConv."BTE Item Category Code", BETFNEDIItemCategoryConv."MODA Item Category Code") then begin
                    BETFNEDIItemCtgryConvUpd.Init();
                    BETFNEDIItemCtgryConvUpd."Vendor No. internal" := BETFNEDIItemCategoryConv."Vendor No. internal";
                    BETFNEDIItemCtgryConvUpd."Vendor Item Category Code" := BETFNEDIItemCategoryConv."Vendor Item Category Code";
                    BETFNEDIItemCtgryConvUpd."BTE Item Category Code" := BETFNEDIItemCategoryConv."BTE Item Category Code";
                    BETFNEDIItemCtgryConvUpd."MODA Item Category Code" := BETFNEDIItemCategoryConv."MODA Item Category Code";
                    BETFNEDIItemCtgryConvUpd."Item Category Code" := BETFNEDIItemCategoryConv."Item Category Code";
                    BETFNEDIItemCtgryConvUpd."BTE Item Category Text" := BETFNEDIItemCategoryConv."BTE Item Category Text";
                    BETFNEDIItemCtgryConvUpd."BTE Standard Item Category" := BETFNEDIItemCategoryConv."BTE Standard Item Category";
                    BETFNEDIItemCtgryConvUpd."Vendor Name" := BETFNEDIItemCategoryConv."Vendor Name";
                    BETFNEDIItemCtgryConvUpd."Creation Date" := BETFNEDIItemCategoryConv."Creation Date";
                    BETFNEDIItemCtgryConvUpd."EDI Partner Code" := BETFNEDIItemCategoryConv."EDI Partner Code";
                    BETFNEDIItemCtgryConvUpd.Insert(true);
                end
            until BETFNEDIItemCategoryConv.Next() = 0;
    end;


    [IntegrationEvent(false, false)]
    local procedure OnIsCronusWhseShipmentPostingEnabled(var Result: Boolean)
    begin
    end;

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

}

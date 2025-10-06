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
    begin
        FeatureEnabled := this.BETFNFeatureMgtFacade.IsEnabled(this.GetCronusWhseShipmentPostingFeatureKey());
        this.OnIsCronusWhseShipmentPostingEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    [Obsolete('#37755 Pending removal - will be removed (29.0)', '26.0')]
    procedure IsCronusOverReceiptHandlingEnabled() FeatureEnabled: Boolean;
    begin
    end;

    procedure IsCronusEDIFieldLengthEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := this.BETFNFeatureMgtFacade.IsEnabled(this.GetCronusEDIFieldLengthFeatureKey());
        this.OnIsCronusEDIFieldLengthEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    procedure IsIngredientContentFibreEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := this.BETFNFeatureMgtFacade.IsEnabled(this.GetIngredientContentFibreFeatureKey());
        this.OnIsIngredientContentFibreEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure IsPurchasingBlockedEnabled() FeatureEnabled: Boolean;
    begin

        FeatureEnabled := this.BETFNFeatureMgtFacade.IsEnabled(this.GetPurchasingBlockedFeatureKey());
        this.OnIsPurchasingBlockedEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure IsShippingStationEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetShippingStationFeatureKey());
        OnIsShippingStationEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure IsEDIPtnrAllocTypeEnumEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetEDIPtnrAllocTypeEnumFeatureKey());
        OnIsEDIPtnrAllocTypeEnumEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    internal procedure IsModernEDIGeneralEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetModernEDIGeneralFeatureKey());
        OnIsModernEDIGeneralEnabled(FeatureEnabled); // publisher is used to enable feature in test codeunits
    end;

    #endregion [enabled functions]

    procedure IsCancelEntryEnabled() FeatureEnabled: Boolean;
    begin
        FeatureEnabled := BETFNFeatureMgtFacade.IsEnabled(GetCancelEntryFeatureKey());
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
            this.CancelEntryLbl:
                this.BETFNCancelEntryConversion();
            this.CronusEDIFieldLengthLbl:
                this.BETFNEDIItemCategoryConvUpgrade();
            this.PurchasingBlockedLbl:
                this.UsePurchasingBlockedOnVariant();
            this.ShippingStationLbl:
                this.ShowShippingStationHint();
            this.EDIPartnerAllocationTypeEnumLbl:
                this.EDIPtnrAllocTypeEnumUpgrade();
            this.ModernEDIGeneralLbl:
                this.ModernEDIGeneralUpgrade();
        end;
    end;

    internal procedure UsePurchasingBlockedOnVariant()
    ItemVariant: Record "Item Variant";
    begin
#pragma warning disable AL0432
        ItemVariant.SetRange("BET FN Blocked For Purchase", true);
#pragma warning restore AL0432
        if ItemVariant.FindSet(true) then
            ItemVariant.ModifyAll("Purchasing Blocked", true);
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

    local procedure BETFNEDIItemCategoryConvUpgrade()
    var
#pragma warning disable AL0432
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        BETFNEDIItemCtgryConvUpd: Record "BET FN EDI Item Category Con";
    begin
        if not this.IsCronusEDIFieldLengthEnabled() then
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

    local procedure BETFNCancelEntryConversion()
    var
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        BETFNSalesCancEntryAr: Record "BET FN Sales Canc. Entry Ar.";
        SalesLine: Record "Sales Line";
        SalesLineArchive: Record "Sales Line Archive";
        BETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
        BETFNPurchCancEntryAr: Record "BET FN Purch. Canc. Entry Ar.";
        PurchaseLine: Record "Purchase Line";
        PurchaseLineArchive: Record "Purchase Line Archive";
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        IsHandled: Boolean;
    begin
        OnBeforeBETFNCancelEntryConversion(IsHandled);
        if IsHandled then
            exit;

        BETFNSalesCancelEntry.Reset();
        if not BETFNSalesCancelEntry.IsEmpty() then
            BETFNSalesCancelEntry.DeleteAll();

        BETFNSalesCancEntryAr.Reset();
        if not BETFNSalesCancEntryAr.IsEmpty() then
            BETFNSalesCancEntryAr.DeleteAll();

        BETFNPurchaseCancelEntry.Reset();
        if not BETFNPurchaseCancelEntry.IsEmpty() then
            BETFNPurchaseCancelEntry.DeleteAll();

        BETFNPurchCancEntryAr.Reset();
        if not BETFNPurchCancEntryAr.IsEmpty() then
            BETFNPurchCancEntryAr.DeleteAll();

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet() then
            repeat
                if SalesLine."BET FN Canceled Quantity" <> 0 then begin
                    Clear(BETFNSalesCancelEntry);
                    BETFNSalesCancelEntry.Init();
                    BETFNSalesCancelEntry."Document Type" := SalesLine."Document Type";
                    BETFNSalesCancelEntry."Document No." := SalesLine."Document No.";
                    BETFNSalesCancelEntry."Document Line No." := SalesLine."Line No.";
                    BETFNSalesCancelEntry."Quantity" := Abs(SalesLine."BET FN Canceled Quantity");
                    BETFNSalesCancelEntry."Cancel Reason Code" := SalesLine."BET FN Cancel Reason Code";
                    BETFNSalesCancelEntry."Cancel (User)" := CopyStr(UserId(), 1, MaxStrLen(BETFNSalesCancelEntry."Cancel (User)"));
                    BETFNSalesCancelEntry."Cancel (Date)" := SalesLine."BET FN Cancel Date";
                    BETFNSalesCancelEntry."Cancel (Time)" := Time;
                    BETFNSalesCancelEntry.Insert();

                    SalesLine."BET FN Quantity Canceled" := SalesLine."BET FN Canceled Quantity";
                    SalesLine."BET FN Canceled Quantity" := 0;
                    SalesLine."BET FN Cancel Date" := 0D;
                    SalesLine."BET FN Cancel Reason Code" := '';
                    SalesLine."BET FN Canceled" := true;
                    BETFNSalesLineFunctions.UpdateCanceledAmounts(SalesLine);
                end else begin
                    SalesLine."BET FN Canceled Quantity" := 0;
                    SalesLine."BET FN Cancel Date" := 0D;
                    SalesLine."BET FN Cancel Reason Code" := '';
                    SalesLine."BET FN Canceled" := false;
                    BETFNSalesLineFunctions.UpdateCanceledAmounts(SalesLine);
                end;
                SalesLine.Modify();
            until SalesLine.Next() = 0;


        SalesLineArchive.Reset();
        SalesLineArchive.SetRange("Document Type", SalesLineArchive."Document Type"::Order);
        SalesLineArchive.SetRange(Type, SalesLineArchive.Type::Item);
        if SalesLineArchive.FindSet() then
            repeat
                if SalesLineArchive."BET FN Canceled Quantity" <> 0 then begin
                    Clear(BETFNSalesCancEntryAr);
                    BETFNSalesCancEntryAr.Init();
                    BETFNSalesCancEntryAr."Document Type" := SalesLineArchive."Document Type";
                    BETFNSalesCancEntryAr."Document No." := SalesLineArchive."Document No.";
                    BETFNSalesCancEntryAr."Document Line No." := SalesLineArchive."Line No.";
                    BETFNSalesCancEntryAr."Doc. No. Occurrence" := SalesLineArchive."Doc. No. Occurrence";
                    BETFNSalesCancEntryAr."Version No." := SalesLineArchive."Version No.";
                    BETFNSalesCancEntryAr."Quantity" := Abs(SalesLineArchive."BET FN Canceled Quantity");
                    BETFNSalesCancEntryAr."Cancel Reason Code" := SalesLineArchive."BET FN Cancel Reason Code";
                    BETFNSalesCancEntryAr."Cancel (User)" := CopyStr(UserId(), 1, MaxStrLen(BETFNSalesCancEntryAr."Cancel (User)"));
                    BETFNSalesCancEntryAr."Cancel (Date)" := Today;
                    BETFNSalesCancEntryAr."Cancel (Time)" := Time;
                    BETFNSalesCancEntryAr.Insert();

                    SalesLineArchive."BET FN Quantity Canceled" := SalesLineArchive."BET FN Canceled Quantity";
                    SalesLineArchive."BET FN Canceled Quantity" := 0;
                    SalesLineArchive."BET FN Cancel Date" := 0D;
                    SalesLineArchive."BET FN Cancel Reason Code" := '';
                    SalesLineArchive."BET FN Canceled" := true;
                end else begin
                    SalesLineArchive."BET FN Canceled Quantity" := 0;
                    SalesLineArchive."BET FN Cancel Date" := 0D;
                    SalesLineArchive."BET FN Cancel Reason Code" := '';
                    SalesLineArchive."BET FN Canceled" := false;
                end;
                SalesLineArchive.Modify();
            until SalesLineArchive.Next() = 0;

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindSet() then
            repeat
                if PurchaseLine."BET FN Canceled Quantity" <> 0 then begin
                    Clear(BETFNPurchaseCancelEntry);
                    BETFNPurchaseCancelEntry.Init();
                    BETFNPurchaseCancelEntry."Document Type" := PurchaseLine."Document Type";
                    BETFNPurchaseCancelEntry."Document No." := PurchaseLine."Document No.";
                    BETFNPurchaseCancelEntry."Document Line No." := PurchaseLine."Line No.";
                    BETFNPurchaseCancelEntry."Quantity" := Abs(PurchaseLine."BET FN Canceled Quantity");
                    BETFNPurchaseCancelEntry."Cancel Reason Code" := PurchaseLine."BET FN Cancel Reason Code";
                    BETFNPurchaseCancelEntry."Cancel (User)" := PurchaseLine."BET FN Cancel User";
                    BETFNPurchaseCancelEntry."Cancel (Date)" := PurchaseLine."BET FN Cancel Date";
                    BETFNPurchaseCancelEntry."Cancel (Time)" := Time;
                    BETFNPurchaseCancelEntry.Insert();

                    PurchaseLine."BET FN Quantity Canceled" := PurchaseLine."BET FN Canceled Quantity";
                    PurchaseLine."BET FN Canceled Quantity" := 0;
                    PurchaseLine."BET FN Cancel Date" := 0D;
                    PurchaseLine."BET FN Cancel Reason Code" := '';
                    PurchaseLine."BET FN Cancel User" := '';
                    PurchaseLine."BET FN Canceled" := true;
                    BETFNPurchaseLineFunctions.UpdateCanceledAmounts(PurchaseLine);
                end else begin
                    PurchaseLine."BET FN Canceled Quantity" := 0;
                    PurchaseLine."BET FN Cancel Date" := 0D;
                    PurchaseLine."BET FN Cancel Reason Code" := '';
                    PurchaseLine."BET FN Cancel User" := '';
                    PurchaseLine."BET FN Canceled" := false;
                    BETFNPurchaseLineFunctions.UpdateCanceledAmounts(PurchaseLine);
                end;
                PurchaseLine.Modify();
            until PurchaseLine.Next() = 0;

        PurchaseLineArchive.Reset();
        PurchaseLineArchive.SetRange("Document Type", PurchaseLineArchive."Document Type"::Order);
        PurchaseLineArchive.SetRange(Type, PurchaseLineArchive.Type::Item);
        if PurchaseLineArchive.FindSet() then
            repeat
                if PurchaseLineArchive."BET FN Canceled Quantity" <> 0 then begin
                    Clear(BETFNPurchCancEntryAr);
                    BETFNPurchCancEntryAr.Init();
                    BETFNPurchCancEntryAr."Document Type" := PurchaseLineArchive."Document Type";
                    BETFNPurchCancEntryAr."Document No." := PurchaseLineArchive."Document No.";
                    BETFNPurchCancEntryAr."Document Line No." := PurchaseLineArchive."Line No.";
                    BETFNPurchCancEntryAr."Doc. No. Occurrence" := PurchaseLineArchive."Doc. No. Occurrence";
                    BETFNPurchCancEntryAr."Version No." := PurchaseLineArchive."Version No.";
                    BETFNPurchCancEntryAr."Quantity" := Abs(PurchaseLineArchive."BET FN Canceled Quantity");
                    BETFNPurchCancEntryAr."Cancel Reason Code" := PurchaseLineArchive."BET FN Cancel Reason Code";
                    BETFNPurchCancEntryAr."Cancel (User)" := PurchaseLineArchive."BET FN Cancel User";
                    BETFNPurchCancEntryAr."Cancel (Date)" := Today;
                    BETFNPurchCancEntryAr."Cancel (Time)" := Time;
                    BETFNPurchCancEntryAr.Insert();

                    PurchaseLineArchive."BET FN Quantity Canceled" := PurchaseLineArchive."BET FN Canceled Quantity";
                    PurchaseLineArchive."BET FN Canceled Quantity" := 0;
                    PurchaseLineArchive."BET FN Cancel Date" := 0D;
                    PurchaseLineArchive."BET FN Cancel Reason Code" := '';
                    PurchaseLineArchive."BET FN Cancel User" := '';
                    PurchaseLineArchive."BET FN Canceled" := true;
                end else begin
                    PurchaseLineArchive."BET FN Canceled Quantity" := 0;
                    PurchaseLineArchive."BET FN Cancel Date" := 0D;
                    PurchaseLineArchive."BET FN Cancel Reason Code" := '';
                    PurchaseLineArchive."BET FN Cancel User" := '';
                    PurchaseLineArchive."BET FN Canceled" := false;
                end;
                PurchaseLineArchive.Modify();
            until PurchaseLineArchive.Next() = 0;
    end;

    local procedure EDIPtnrAllocTypeEnumUpgrade()
    var
#pragma warning disable AL0432
        BETFNEDIPtnrItemHrchyConvOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
        BETFNEDIPtnrProdGrConvOld: Record "BET FN EDI Ptnr Prod Gr Conv";
#pragma warning restore AL0432
        BETFNEDIPtnrItemHrchyConvNew: Record "BET FN EDI Ptnr ItemHrchyConv";
        BETFNEDIPtnrProdGrConvNew: Record "BET FN EDI Ptnr ProdGrConv";
        OldOptionValue: Integer;
        IsHandled: Boolean;
    begin
        // Update Code for BETFNEDIPtnrItemHrchyConv
        OnIsEDIPtnrAllocTypeEnumEnabled(IsHandled);
        if IsHandled then
            exit;

        BETFNEDIPtnrItemHrchyConvNew.DeleteAll();

        if not BETFNEDIPtnrItemHrchyConvOld.FindSet(true) then
            exit;

        repeat
            BETFNEDIPtnrItemHrchyConvNew.TransferFields(BETFNEDIPtnrItemHrchyConvOld);
            BETFNEDIPtnrItemHrchyConvNew.Reset();
            OldOptionValue := BETFNEDIPtnrItemHrchyConvOld."Allocation Type";

            case OldOptionValue of
                0:
                    BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"All Items";
                1:
                    BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::" ";
                2:
                    BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Division";
                3:
                    BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Main Waregroup";
                4:
                    BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Item Category";
                5:
                    BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Item";
                else
                    Error('Unexpected Option Value: %1', OldOptionValue);
            end;

            BETFNEDIPtnrItemHrchyConvNew.Insert();
        until BETFNEDIPtnrItemHrchyConvOld.Next() = 0;

        // Update Code for BETFNEDIPtnrItemHrchyConv
        BETFNEDIPtnrProdGrConvNew.DeleteAll();

        if not BETFNEDIPtnrProdGrConvOld.FindSet(true) then
            exit;

        repeat
            BETFNEDIPtnrProdGrConvNew.TransferFields(BETFNEDIPtnrProdGrConvOld);

            BETFNEDIPtnrProdGrConvNew.Reset();
            OldOptionValue := BETFNEDIPtnrProdGrConvOld."Allocation Type";

            case OldOptionValue of
                0:
                    BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"All Items";
                1:
                    BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::" ";
                2:
                    BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Division";
                3:
                    BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Main Waregroup";
                4:
                    BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Item Category";
                5:
                    BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Item";
                else
                    Error('Unexpected Option Value: %1', OldOptionValue);
            end;

            BETFNEDIPtnrProdGrConvNew.Insert();
        until BETFNEDIPtnrProdGrConvOld.Next() = 0;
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
    local procedure OnBeforeBETFNCancelEntryConversion(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsEDIPtnrAllocTypeEnumEnabled(var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsModernEDIGeneralEnabled(var IsHandled: Boolean)
    begin
    end;
    #endregion [publisher]

}

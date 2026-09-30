namespace BeTerna.Fashion.Demo.Sales;

codeunit 5399178 "VAS Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // VAS CODES
        // ========================================
        VASB001Tok: Label 'VASB001', Locked = true, MaxLength = 20;
        VASB002Tok: Label 'VASB002', Locked = true, MaxLength = 20;
        VASB003Tok: Label 'VASB003', Locked = true, MaxLength = 20;
        VASB004Tok: Label 'VASB004', Locked = true, MaxLength = 20;
        VASB005Tok: Label 'VASB005', Locked = true, MaxLength = 20;
        VASB006Tok: Label 'VASB006', Locked = true, MaxLength = 20;
        VASB007Tok: Label 'VASB007', Locked = true, MaxLength = 20;
        VASP001Tok: Label 'VASP001', Locked = true, MaxLength = 20;
        VASP002Tok: Label 'VASP002', Locked = true, MaxLength = 20;
        VASP003Tok: Label 'VASP003', Locked = true, MaxLength = 20;
        VASP004Tok: Label 'VASP004', Locked = true, MaxLength = 20;
        VASP005Tok: Label 'VASP005', Locked = true, MaxLength = 20;
        VASP006Tok: Label 'VASP006', Locked = true, MaxLength = 20;
        VASP007Tok: Label 'VASP007', Locked = true, MaxLength = 20;
        VASP008Tok: Label 'VASP008', Locked = true, MaxLength = 20;
        VASP009Tok: Label 'VASP009', Locked = true, MaxLength = 20;
        VASP010Tok: Label 'VASP010', Locked = true, MaxLength = 20;

        // ========================================
        // VAS GROUP CODES
        // ========================================
        VASGroupBaseTok: Label 'BASE', Locked = true, MaxLength = 20;
        VASGroupPremiumTok: Label 'PREMIUM', Locked = true, MaxLength = 20;
        VASGroupLabelTok: Label 'ETIKETT', Locked = true, MaxLength = 20;
        VASGroupShippingTok: Label 'VERSAND', Locked = true, MaxLength = 20;
        VASGroupCustomerTok: Label 'KUNDE', Locked = true, MaxLength = 20;

        // ========================================
        // VAS DESCRIPTIONS
        // ========================================
        UseSewnInLabelLbl: Label 'Use sewn-in label', MaxLength = 100;
        AttachPackingSlipOutsideLbl: Label 'Attach packing slip outside', MaxLength = 100;
        AttachDeliveryNoteOutsideLbl: Label 'Attach delivery note outside', MaxLength = 100;
        NotifyCustomerRecipientLbl: Label 'Notify customer / recipient', MaxLength = 100;
        AttachCustomerSpecificPalletLabelLbl: Label 'Attach customer-specific pallet label', MaxLength = 100;
        SkuOnlyPackagingLbl: Label 'SKU-only packaging', MaxLength = 100;
        AttachDispatchNoteToEachPackageLbl: Label 'Attach dispatch note to each package', MaxLength = 100;
        DeburrLbl: Label 'Deburr', MaxLength = 100;
        RemoveOwnLabelsLbl: Label 'Remove own labels', MaxLength = 100;
        AttachCustomerOwnedAdhesiveLabelLbl: Label 'Attach customer-owned adhesive label', MaxLength = 100;
        AttachSecurityLabelsLbl: Label 'Attach security labels', MaxLength = 100;
        AttachPricesLbl: Label 'Attach prices', MaxLength = 100;
        IndividualPackagingLbl: Label 'Individual packaging', MaxLength = 100;
        ShipHangingOnlyLbl: Label 'Ship hanging only', MaxLength = 100;
        ShipLyingOnlyLbl: Label 'Ship lying only', MaxLength = 100;
        CutProtectionLbl: Label 'Cut protection', MaxLength = 100;
        BioPolybagLbl: Label 'Bio polybag', MaxLength = 100;

        // ========================================
        // VAS GROUP DESCRIPTIONS
        // ========================================
        BasePackageValueAddedServiceGroupLbl: Label 'Basic package', MaxLength = 100;
        PremiumPackageValueAddedServiceGroupLbl: Label 'Premium package', MaxLength = 100;
        LabelValueAddedServiceGroupLbl: Label 'Label', MaxLength = 100;
        ShippingTasksValueAddedServiceGroupLbl: Label 'Shipping tasks', MaxLength = 100;
        CustomerValueAddedServiceGroupLbl: Label 'VAS for specific customers', MaxLength = 100;

    // ========================================
    // GETTERS: VAS CODES
    // ========================================

    procedure GetVASB003Tok(): Code[20]
    begin
        exit(VASB003Tok);
    end;

    procedure GetVASB001Tok(): Code[20]
    begin
        exit(VASB001Tok);
    end;

    procedure GetVASB002Tok(): Code[20]
    begin
        exit(VASB002Tok);
    end;

    procedure GetVASB004Tok(): Code[20]
    begin
        exit(VASB004Tok);
    end;

    procedure GetVASB005Tok(): Code[20]
    begin
        exit(VASB005Tok);
    end;

    procedure GetVASB006Tok(): Code[20]
    begin
        exit(VASB006Tok);
    end;

    procedure GetVASB007Tok(): Code[20]
    begin
        exit(VASB007Tok);
    end;

    procedure GetVASP001Tok(): Code[20]
    begin
        exit(VASP001Tok);
    end;

    procedure GetVASP002Tok(): Code[20]
    begin
        exit(VASP002Tok);
    end;

    procedure GetVASP003Tok(): Code[20]
    begin
        exit(VASP003Tok);
    end;

    procedure GetVASP004Tok(): Code[20]
    begin
        exit(VASP004Tok);
    end;

    procedure GetVASP005Tok(): Code[20]
    begin
        exit(VASP005Tok);
    end;

    procedure GetVASP006Tok(): Code[20]
    begin
        exit(VASP006Tok);
    end;

    procedure GetVASP007Tok(): Code[20]
    begin
        exit(VASP007Tok);
    end;

    procedure GetVASP008Tok(): Code[20]
    begin
        exit(VASP008Tok);
    end;

    procedure GetVASP009Tok(): Code[20]
    begin
        exit(VASP009Tok);
    end;

    procedure GetVASP010Tok(): Code[20]
    begin
        exit(VASP010Tok);
    end;

    // ========================================
    // GETTERS: VAS GROUP CODES
    // ========================================

    procedure GetVASGroupBaseTok(): Code[20]
    begin
        exit(VASGroupBaseTok);
    end;

    procedure GetVASGroupPremiumTok(): Code[20]
    begin
        exit(VASGroupPremiumTok);
    end;

    procedure GetVASGroupLabelTok(): Code[20]
    begin
        exit(VASGroupLabelTok);
    end;

    procedure GetVASGroupShippingTok(): Code[20]
    begin
        exit(VASGroupShippingTok);
    end;

    procedure GetVASGroupCustomerTok(): Code[20]
    begin
        exit(VASGroupCustomerTok);
    end;

    // ========================================
    // GETTERS: VAS DESCRIPTIONS
    // ========================================

    procedure GetUseSewnInLabelLbl(): Text[100]
    begin
        exit(UseSewnInLabelLbl);
    end;

    procedure GetAttachPackingSlipOutsideLbl(): Text[100]
    begin
        exit(AttachPackingSlipOutsideLbl);
    end;

    procedure GetAttachDeliveryNoteOutsideLbl(): Text[100]
    begin
        exit(AttachDeliveryNoteOutsideLbl);
    end;

    procedure GetNotifyCustomerRecipientLbl(): Text[100]
    begin
        exit(NotifyCustomerRecipientLbl);
    end;

    procedure GetAttachCustomerSpecificPalletLabelLbl(): Text[100]
    begin
        exit(AttachCustomerSpecificPalletLabelLbl);
    end;

    procedure GetSkuOnlyPackagingLbl(): Text[100]
    begin
        exit(SkuOnlyPackagingLbl);
    end;

    procedure GetAttachDispatchNoteToEachPackageLbl(): Text[100]
    begin
        exit(AttachDispatchNoteToEachPackageLbl);
    end;

    procedure GetDeburrLbl(): Text[100]
    begin
        exit(DeburrLbl);
    end;

    procedure GetRemoveOwnLabelsLbl(): Text[100]
    begin
        exit(RemoveOwnLabelsLbl);
    end;

    procedure GetAttachCustomerOwnedAdhesiveLabelLbl(): Text[100]
    begin
        exit(AttachCustomerOwnedAdhesiveLabelLbl);
    end;

    procedure GetAttachSecurityLabelsLbl(): Text[100]
    begin
        exit(AttachSecurityLabelsLbl);
    end;

    procedure GetAttachPricesLbl(): Text[100]
    begin
        exit(AttachPricesLbl);
    end;

    procedure GetIndividualPackagingLbl(): Text[100]
    begin
        exit(IndividualPackagingLbl);
    end;

    procedure GetShipHangingOnlyLbl(): Text[100]
    begin
        exit(ShipHangingOnlyLbl);
    end;

    procedure GetShipLyingOnlyLbl(): Text[100]
    begin
        exit(ShipLyingOnlyLbl);
    end;

    procedure GetCutProtectionLbl(): Text[100]
    begin
        exit(CutProtectionLbl);
    end;

    procedure GetBioPolybagLbl(): Text[100]
    begin
        exit(BioPolybagLbl);
    end;

    // ========================================
    // GETTERS: VAS GROUP DESCRIPTIONS
    // ========================================

    procedure GetBasePackageValueAddedServiceGroupLbl(): Text[100]
    begin
        exit(BasePackageValueAddedServiceGroupLbl);
    end;

    procedure GetPremiumPackageValueAddedServiceGroupLbl(): Text[100]
    begin
        exit(PremiumPackageValueAddedServiceGroupLbl);
    end;

    procedure GetLabelValueAddedServiceGroupLbl(): Text[100]
    begin
        exit(LabelValueAddedServiceGroupLbl);
    end;

    procedure GetShippingTasksValueAddedServiceGroupLbl(): Text[100]
    begin
        exit(ShippingTasksValueAddedServiceGroupLbl);
    end;

    procedure GetCustomerValueAddedServiceGroupLbl(): Text[100]
    begin
        exit(CustomerValueAddedServiceGroupLbl);
    end;
}


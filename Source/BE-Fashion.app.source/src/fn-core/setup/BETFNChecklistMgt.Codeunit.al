/// <summary>
/// Codeunits registers all manual setups and wizards.
/// [fn-core]
/// Modules: [item-request]
/// </summary>
codeunit 5079291 "BET FN Checklist Mgt"
{

    var
        ManualSetupCategory: Enum "Manual Setup Category";
        WarehouseSetupShortTitleTxt: Label 'Warehouse';
        WarehouseSetupTitleTxt: Label 'Warehouse Setup';
        WarehouseSetupDescriptionTxt: Label 'Make general warehouse settings.';
        WarehouseSetupKeywordsTxt: Label 'Warehouse';

        CommissionSetupShortTitleTxt: Label 'Commission';
        CommissionSetupTitleTxt: Label 'Commission Setup';
        CommissionSetupDescriptionTxt: Label 'Make general commission settings.';
        CommissionSetupKeywordsTxt: Label 'Commission';

        ProvidingSetupShortTitleTxt: Label 'Providing';
        ProvidingSetupTitleTxt: Label 'Providing Setup';
        ProvidingSetupDescriptionTxt: Label 'Make general providing settings.';
        ProvidingSetupKeywordsTxt: Label 'Providing';

        ControlLineCoShortTitleTxt: Label 'Control Lines';
        ControlLineCoTitleTxt: Label 'Control Line Setup';
        ControlLineCoDescriptionTxt: Label 'Make general control lines settings.';
        ControlLineCoKeywordsTxt: Label 'Control Lines';

        EDIErrorCodesSetupShortTitleTxt: Label 'EDI Error Codes';
        EDIErrorCodesSetupTitleTxt: Label 'EDI Error Codes Setup';
        EDIErrorCodesSetupDescriptionTxt: Label 'Setup EDI error codes.';
        EDIErrorCodesSetupKeywordsTxt: Label 'EDI Error Codes';

        EDISetupShortTitleTxt: Label 'EDI';
        EDISetupTitleTxt: Label 'EDI Setup';
        EDISetupDescriptionTxt: Label 'Make general EDI settings.';
        EDISetupKeywordsTxt: Label 'EDI';

        DocumentFooterSetupShortTitleTxt: Label 'Document Footer';
        DocumentFooterSetupTitleTxt: Label 'Document Footer Setup';
        DocumentFooterSetupDescriptionTxt: Label 'Definde report footers.';
        DocumentFooterSetupKeywordsTxt: Label 'Document Footer';

        FashionSetupShortTitleTxt: Label 'BE-Fashion';
        FashionSetupTitleTxt: Label 'BE-Fashion Setup';
        FashionSetupDescriptionTxt: Label 'Make general BE-Fashion settings.';
        FashionSetupKeywordsTxt: Label 'BE-Fashion';

        PrintContainerSetupShortTitleTxt: Label 'Print Container';
        PrintContainerSetupTitleTxt: Label 'Print Container Setup';
        PrintContainerSetupDescriptionTxt: Label 'Make general print container settings.';
        PrintContainerSetupKeywordsTxt: Label 'Print Container';

        IntercompanySetupShortTitleTxt: Label 'Intercompany';
        IntercompanySetupTitleTxt: Label 'Intercompany Setup';
        IntercompanySetupDescriptionTxt: Label 'Make general intercompany settings.';
        IntercompanySetupKeywordsTxt: Label 'Intercompany';

        NotificationUseSetupShortTitleTxt: Label 'Notification Usage';
        NotificationUseSetupTitleTxt: Label 'Notification Usage Setup';
        NotificationUseSetupDescriptionTxt: Label 'Make general notification settings.';
        NotificationUseSetupKeywordsTxt: Label 'Notification Usage';

        PDMSetupShortTitleTxt: Label 'PDM';
        PDMSetupTitleTxt: Label 'PDM Setup';
        PDMSetupDescriptionTxt: Label 'Make general PDM settings.';
        PDMSetupKeywordsTxt: Label 'PDM';

        PickingPrpslBatSetupShortTitleTxt: Label 'Picking Proposal Batch';
        PickingPrpslBatSetupTitleTxt: Label 'Picking Proposal Batch Setup';
        PickingPrpslBatSetupDescriptionTxt: Label 'Make picking proposal batch processing settings.';
        PickingPrpslBatSetupKeywordsTxt: Label 'Picking Proposal Batch';

        PlanningSetupShortTitleTxt: Label 'Planning';
        PlanningSetupTitleTxt: Label 'Planning Setup';
        PlanningSetupDescriptionTxt: Label 'Make general planning settings.';
        PlanningSetupKeywordsTxt: Label 'Planning';

        QualityCheckSetupShortTitleTxt: Label 'Quality Check';
        QualityCheckSetupTitleTxt: Label 'Quality Check Setup';
        QualityCheckSetupDescriptionTxt: Label 'Make general quality check settings.';
        QualityCheckSetupKeywordsTxt: Label 'Quality Check';

        ItemRequestSetupShortTitleTxt: Label 'Item Request';
        ItemRequestSetupTitleTxt: Label 'Item Request Setup';
        ItemRequestSetupDescriptionTxt: Label 'Make general item request settings.';
        ItemRequestSetupKeywordsTxt: Label 'Item Request';

        #region [store-manager]
        StoremanagerSetupShortTitleTxt: Label 'Mobile Storemanager';
        StoremanagerSetupTitleTxt: Label 'Mobile Storemanager Setup';
        StoremanagerSetupDescriptionTxt: Label 'Make general mobile storemanager settings.';
        StoremanagerSetupKeywordsTxt: Label 'Mobile Storemanager';
    #endregion [store-manager]


    procedure RegisterManualSetups()
    var
        GuidedExperience: Codeunit "Guided Experience";
    begin
        // Warehouse Setup
        GuidedExperience.InsertManualSetup(WarehouseSetupTitleTxt, WarehouseSetupShortTitleTxt, WarehouseSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN BE Warehouse Setup", ManualSetupCategory::"BET FN BE-Fashion", WarehouseSetupKeywordsTxt);

        // User Chart Period Setup - has no page
        //     GuidedExperience.InsertManualSetup(CompanyTitleTxt, CompanyShortTitleTxt, CompanyDescriptionTxt, 3, ObjectType::Page,
        //   Page::, ManualSetupCategory::"BE-Fashion", CompanyKeywordsTxt);

        // Commission Setup
        GuidedExperience.InsertManualSetup(CommissionSetupTitleTxt, CommissionSetupShortTitleTxt, CommissionSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Commission Setup", ManualSetupCategory::"BET FN BE-Fashion", CommissionSetupKeywordsTxt);

        // Providing Setup
        GuidedExperience.InsertManualSetup(ProvidingSetupTitleTxt, ProvidingSetupShortTitleTxt, ProvidingSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Providing Setup", ManualSetupCategory::"BET FN BE-Fashion", ProvidingSetupKeywordsTxt);

        // Control Line Co Setup
        GuidedExperience.InsertManualSetup(ControlLineCoTitleTxt, ControlLineCoShortTitleTxt, ControlLineCoDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Control Line Co Setup", ManualSetupCategory::"BET FN BE-Fashion", ControlLineCoKeywordsTxt);

        // EDI Error Codes Setup
        GuidedExperience.InsertManualSetup(EDIErrorCodesSetupTitleTxt, EDIErrorCodesSetupShortTitleTxt, EDIErrorCodesSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN EDI Error Codes Setup", ManualSetupCategory::"BET FN BE-Fashion", EDIErrorCodesSetupKeywordsTxt);

        // EDI Setup
        GuidedExperience.InsertManualSetup(EDISetupTitleTxt, EDISetupShortTitleTxt, EDISetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN EDI Setup", ManualSetupCategory::"BET FN BE-Fashion", EDISetupKeywordsTxt);

        // Document Footer Setup
        GuidedExperience.InsertManualSetup(DocumentFooterSetupTitleTxt, DocumentFooterSetupShortTitleTxt, DocumentFooterSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Document Foo Setup Lt", ManualSetupCategory::"BET FN BE-Fashion", DocumentFooterSetupKeywordsTxt);

        // Fashion Setup
        GuidedExperience.InsertManualSetup(FashionSetupTitleTxt, FashionSetupShortTitleTxt, FashionSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Fashion Setup", ManualSetupCategory::"BET FN BE-Fashion", FashionSetupKeywordsTxt);

        // Print Container Setup
        GuidedExperience.InsertManualSetup(PrintContainerSetupTitleTxt, PrintContainerSetupShortTitleTxt, PrintContainerSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Print Container Setup", ManualSetupCategory::"BET FN BE-Fashion", PrintContainerSetupKeywordsTxt);

        // Intercompany Setup
        GuidedExperience.InsertManualSetup(IntercompanySetupTitleTxt, IntercompanySetupShortTitleTxt, IntercompanySetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Intercompany Setup FN", ManualSetupCategory::"BET FN BE-Fashion", IntercompanySetupKeywordsTxt);

        // Notification Use Setup
        GuidedExperience.InsertManualSetup(NotificationUseSetupTitleTxt, NotificationUseSetupTitleTxt, NotificationUseSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Notif Use Setup View", ManualSetupCategory::"BET FN BE-Fashion", NotificationUseSetupKeywordsTxt);

        // PDM Setup
        GuidedExperience.InsertManualSetup(PDMSetupTitleTxt, PDMSetupShortTitleTxt, PDMSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN PDM Setup", ManualSetupCategory::"BET FN BE-Fashion", PDMSetupKeywordsTxt);

        // Picking Prpsl Bat Setup
        GuidedExperience.InsertManualSetup(PickingPrpslBatSetupTitleTxt, PickingPrpslBatSetupShortTitleTxt, PickingPrpslBatSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN PickgPrpsl Bat Setup Lt", ManualSetupCategory::"BET FN BE-Fashion", PickingPrpslBatSetupKeywordsTxt);

        // Planning Setup
        GuidedExperience.InsertManualSetup(PlanningSetupTitleTxt, PlanningSetupShortTitleTxt, PlanningSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Planning Setup", ManualSetupCategory::"BET FN BE-Fashion", PlanningSetupKeywordsTxt);

        // Quality Check Setup
        GuidedExperience.InsertManualSetup(QualityCheckSetupTitleTxt, QualityCheckSetupShortTitleTxt, QualityCheckSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Quality Check Setup", ManualSetupCategory::"BET FN BE-Fashion", QualityCheckSetupKeywordsTxt);

        // [item-request] Item Request Setup
        GuidedExperience.InsertManualSetup(ItemRequestSetupTitleTxt, ItemRequestSetupShortTitleTxt, ItemRequestSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Item Request Setup", ManualSetupCategory::"BET FN BE-Fashion", ItemRequestSetupKeywordsTxt);

        // [store-manager] Store Manager Setup
        GuidedExperience.InsertManualSetup(ItemRequestSetupTitleTxt, StoremanagerSetupShortTitleTxt, StoremanagerSetupDescriptionTxt, 3, ObjectType::Page,
      Page::"BET FN Mob Storemanager Setup", ManualSetupCategory::"BET FN BE-Fashion", StoremanagerSetupKeywordsTxt);
    end;
}

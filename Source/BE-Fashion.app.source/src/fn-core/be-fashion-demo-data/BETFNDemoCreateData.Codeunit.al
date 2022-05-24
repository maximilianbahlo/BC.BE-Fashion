codeunit 5079287 "BET FN Demo Create Data"
{

    var
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
        LibraryERM: Codeunit "BET FN Lib. ERM";

    trigger OnRun()
    begin
    end;

    procedure CreateFNDemoData(CheckStatus: Boolean)
    var
        Dialog: Dialog;
        CreateFNDemoData_Lbl: label 'Create BE-Fashion Demo Data';
    begin
        if not CheckStatus then
            exit;

        Dialog.open(CreateFNDemoData_Lbl);
        // insert empty setup tables
        CheckNewSalePriceFeatureEnabled();

        // insert empty setup tables
        InsertSetupTables();

        // Set Barcode Creation with BE-Code to false
        DisableBarcodeCreationWithBECode();

        // unit of measure codes
        CreateUnitOfMeasureCodes();

        // posting groups        
        CreatePostingGroupSetup();

        // price groups
        CreateCustomerPriceGroups();

        // no. series
        CreateNoSeries();

        // order types
        CreateOrderTypes();

        // locations
        CreateLocations();
        CreateLocationGroups();
        AssignLocationsToLocationGroups();

        // inventory posting setup
        CreateInventoryPostingSetup();

        // general ledger setup
        CreateGeneralLedgerSetupSettings();

        // company information demo data
        SetCompanyInformationDemoData();

        //
        // Process Setups
        //

        // Advice
        SetupAdviceProcess();

        // Setup reports
        SetupReports();

        // sizes
        CreateSizes();

        // size runs
        CreateSizeRunGroups();

        // size runs
        CreateSizeRuns();

        // add sizes to size runs
        CreateSizesAssigned();

        // country size translations
        CreateCountrySizeTranslations();

        // colours
        CreateColours();

        // statistic colours
        CreateStatisticColours();

        // brands
        CreateBrands();

        // seasons
        CreateSeasons();

        // divisions
        CreateDivisions();

        // main waregroups
        CreateMainWaregroups();

        // item categories
        CreateItemCategories();

        // Preislagen
        CreatePriceClassRanges();

        // Eckpreise
        CreateRoundedPrices();

        // Verkaufsprämien
        CreateSalesBonus();

        // Etikettentypen
        CreateLabelType();

        // Fashion-Eigenschaften
        CreateFashionDimensions();

        // Branch Ranking
        CreateBranchRankings();

        // Transport Methods
        CreateTransportMethods();

        // Sanction Task
        CreateSanctionTasks();

        // Sanction Templates
        CreateSanctionTemplates();

        // Comissions
        CreateCommissions();

        // Agents
        CreateAgents();

        // Cancel Reason
        CreateCancelReasons();

        // create demo items
        CreateDemoItems();

        Dialog.Close();
    end;

    local procedure CheckNewSalePriceFeatureEnabled()
    var
        FeatureKey: Record "Feature Key";
        FeatureManagement: Page "Feature Management";
        FeatureSalesPriceNotEnabledErr: Label 'The function "%1" is not activated. In order to be able to create fashion demo data, you must activate the function on the page "%2".', Comment = '%1 = FeatureKey.ID, %2 = FeatureManagement.Caption';
    begin
        if FeatureKey.Get('SalesPrices') then
            if FeatureKey.Enabled <> FeatureKey.Enabled::"All Users" then
                error(FeatureSalesPriceNotEnabledErr, FeatureKey.Description, FeatureManagement.Caption);
    end;

    local procedure DisableBarcodeCreationWithBECode()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Create Barcodes with BE-Code" then begin
            BETFNFashionSetup."Create Barcodes with BE-Code" := false;
            BETFNFashionSetup.Modify();
        end;
    end;

    local procedure InsertSetupTables()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        WarehouseSetup: Record "Warehouse Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        BETFNQualityCheckSetup: Record "BET FN Quality Check Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        InventorySetup: Record "Inventory Setup";
        CompanyInformation: Record "Company Information";
    begin
        // beterna SKe 18.12.2019
        // Creates initial empty setup records
        // FN
        if not BETFNFashionSetup.Get() then
            BETFNFashionSetup.Insert();

        if not BETFNBEWarehouseSetup.Get() then
            BETFNBEWarehouseSetup.Insert();

        if not BETFNEDISetup.Get() then
            BETFNEDISetup.Insert();

        if not BETFNQualityCheckSetup.Get() then
            BETFNQualityCheckSetup.Insert();

        // [edi]
        if not BETFNEDIErrorCodesSetup.Get() then
            BETFNEDIErrorCodesSetup.Insert();

        // CRONUS
        if not SalesReceivablesSetup.Get() then
            SalesReceivablesSetup.Insert();

        if not PurchasesPayablesSetup.Get() then
            PurchasesPayablesSetup.Insert();

        if not BETFNIntercompanySetup.Get() then
            BETFNIntercompanySetup.Insert();

        if not WarehouseSetup.Get() then
            WarehouseSetup.Insert();

        if not GeneralLedgerSetup.Get() then
            GeneralLedgerSetup.Insert();

        if not InventorySetup.Get() then
            InventorySetup.Insert();

        if not CompanyInformation.Get() then
            CompanyInformation.Insert();
    end;

    local procedure CreateUnitOfMeasureCodes()
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        // beterna SKe 18.12.2019
        // Creates FN Unit of Measure codes
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'DOSE', 'Dose', '');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'GR', 'Gramm', 'GRM');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'KG', 'Kilogramm', 'KGM');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'KILOMETER', 'Kilometer', 'KMT');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'L', 'Liter', 'LTR');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'METER', 'Meter', 'MTR');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'PAAR', 'Paar', 'PR');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'PAKET', 'Paket', 'PA');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'PALETTE', 'Palette', 'PF');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'SCHACHTEL', 'Schachtel', '');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'STK/10', '10 Stück', '');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'STK/100', '100 Stück', '');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'STÜCK', 'Stück', 'PCE');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'STUNDE', 'Stunde', 'HUR');
        clear(UnitOfMeasure);
        BETFNDemoLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'TAG', 'Tag', 'DAY');
    end;

    procedure CreatePostingGroupSetup()
    var
        CustomerPostingGroup: Record "Customer Posting Group";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        GLAccount: Record "G/L Account";
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
        GenProductPostingGroup: Record "Gen. Product Posting Group";
        GeneralPostingSetup: Record "General Posting Setup";
        InventoryPostingGroup: Record "Inventory Posting Group";
        VATBusinessPostingGroup: Record "VAT Business Posting Group";
        VATPostingSetup: Record "VAT Posting Setup";
        VATProductPostingGroup: Record "VAT Product Posting Group";
    begin
        // beterna SKe 18.12.2019
        // Creates FN Posting Group Setup

        // update Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."PostWithemptGen.Bus.PosGr.allo" := true;
        BETFNFashionSetup.Modify();

        // Create VAT Product Posting Groups
        // clear(VATProductPostingGroup);
        // BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'EUST', 'Einfuhrumsatzsteuer');
        // clear(VATProductPostingGroup);
        // BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'OHNE MWST', 'Diverse ohne MwSt.');
        // clear(VATProductPostingGroup);
        // BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'MWST.19', 'Diverse mit 19 % MwSt.');
        // clear(VATProductPostingGroup);
        // BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'MWST.7', 'Diverse mit 7 % MwSt.');

        // Create Gen. Product Posting Groups
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'BET FN HANDEL', 'BET FN HANDEL', 'VAT19', true);
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'OHNE MWST', 'Diverse ohne MwSt.', 'OHNE MWST', true);
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'PRODUKTION', 'Bearbeitungen', '', true);
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'ROHMAT', 'Rohmaterialien', 'VAT19', true);
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'SERVICES', 'Ressourcen usw.', 'VAT19', true);
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'SONST', 'Diverse mit MwSt.', 'VAT19', true);

        // Create VAT Business Posting Groups
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateVATBusinessPostingGroup(VATBusinessPostingGroup, 'EU', 'Debitoren und Kreditoren in EU');
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateVATBusinessPostingGroup(VATBusinessPostingGroup, 'EXPORT', 'Sonstige Debitoren und Kreditoren (nicht EU)');
        // clear(GenProductPostingGroup);
        // BETFNLibraryInventory.CreateVATBusinessPostingGroup(VATBusinessPostingGroup, 'INLAND', 'Inländ. Debitoren und Kreditoren');

        // Create Inventory Posting Groups
        clear(InventoryPostingGroup);
        BETFNDemoLibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup, '1', 'Handelsware');
        clear(InventoryPostingGroup);
        BETFNDemoLibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup, '2', 'Eigenproduktion');
        clear(InventoryPostingGroup);
        BETFNDemoLibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup, '3', 'Rohmaterial');

        // Create VAT Product Posting Groups
        // Clear(VATProductPostingGroup);
        // BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'EUST', 'Einfuhrumsatzsteuer');
        // Clear(VATProductPostingGroup);
        // BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'OHNE MWST', 'Diverse ohne MwSt.');
        // Clear(VATProductPostingGroup);
        // BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'MWST.19', 'Diverse mit MwSt. 19 %');
        // Clear(VATProductPostingGroup);
        // BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'MWST.7', 'Diverse mit MwSt. 7 %');

        // Create Gen. Business Posting Group
        // Clear(GenBusinessPostingGroup);
        // BETFNLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'EU', 'Debitoren und Kreditoren in EU', 'EU');
        // Clear(GenBusinessPostingGroup);
        // BETFNLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'EXPORT', 'Sonstige Debitoren und Kreditoren (nicht EU)', 'EXPORT');
        Clear(GenBusinessPostingGroup);
        BETFNDemoLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'INNERBETR', 'Intercompany', '');
        Clear(GenBusinessPostingGroup);
        BETFNDemoLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'KBS', 'Komponentenbeistellung', '');
        // Clear(GenBusinessPostingGroup);
        // BETFNLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'INLAND', 'Inländ. Debitoren und Kreditoren', 'INLAND');

        // Create G/L Accounts #todo SKR03
        clear(GLAccount);
        // LibraryERM.CreateGLAccount(GLAccount);

        // // Create VAT Posting Setup
        // // "" - OHNE MWST
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, '', 'OHNE MWST', 0, 'OHNE MWST');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup.Modify();

        // // "" - VAT19
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, '', 'MWST.19', 0, 'OHNE MWST');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup.Modify();

        // // "" - VAT7
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, '', 'MWST.7', 0, 'OHNE MWST');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup.Modify();

        // // EU - OHNE MWST
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EU', 'OHNE MWST', 0, 'OHNE MWST');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        // VATPostingSetup.Modify();

        // // EU - VAT19
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EU', 'MWST.19', 0, 'MWST.19');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := GLAccount."No.";
        // VATPostingSetup.Modify();

        // // EU - VAT7
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EU', 'MWST.7', 0, 'MWST.7');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := GLAccount."No.";
        // VATPostingSetup.Modify();

        // // EXPORT - OHNE MWST
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EXPORT', 'OHNE MWST', 0, 'OHNE MWST');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        // VATPostingSetup.Modify();

        // // EXPORT - VAT19
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EXPORT', 'MWST.19', 0, 'MWST.19');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        // VATPostingSetup.Modify();

        // // EXPORT - VAT7
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EXPORT', 'MWST.7', 0, 'MWST.7');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        // VATPostingSetup.Modify();

        // // INLAND - EUST
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'INLAND', 'EUST', 0, 'EUST');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        // VATPostingSetup.Modify();

        // // INLAND - OHNE MWST
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'INLAND', 'OHNE MWST', 0, 'OHNE MWST');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        // VATPostingSetup.Modify();

        // // INLAND - VAT19
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'INLAND', 'MWST.19', 19, 'MWST.19');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        // VATPostingSetup.Modify();

        // // INLAND - VAT7
        // Clear(VATPostingSetup);
        // BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'INLAND', 'MWST.7', 7, 'MWST.7');
        // VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        // VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        // VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        // VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        // VATPostingSetup.Modify();

        // // General Posting Setup
        // // "" - HANDEL
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'HANDEL');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "" - OHNE MWST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'OHNE MWST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "" - PRODUKTION
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'PRODUKTION');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "" - ROHMAT
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'ROHMAT');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "" - SONST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'SONST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EU" - HANDEL
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'HANDEL');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EU" - OHNE MWST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'OHNE MWST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EU" - PRODUKTION
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'PRODUKTION');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EU" - ROHMAT
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'ROHMAT');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EU" - SERVICES
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'SERVICES');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EU" - SONST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'SONST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EXPORT" - HANDEL
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'HANDEL');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EXPORT" - OHNE MWST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'OHNE MWST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EXPORT" - PRODUKTION
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'PRODUKTION');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EXPORT" - ROHMAT
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'ROHMAT');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EXPORT" - SERVICES
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'SERVICES');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "EXPORT" - SONST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'SONST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INNERBETR" - HANDEL
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INNERBETR', 'HANDEL');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INNERBETR" - OHNE MWST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INNERBETR', 'OHNE MWST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INNERBETR" - ROHMAT
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INNERBETR', 'ROHMAT');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INNERBETR" - SONST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INNERBETR', 'SONST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "KBS" - HANDEL
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'KBS', 'HANDEL');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "KBS" - ROHMAT
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'KBS', 'ROHMAT');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INLAND" - HANDEL
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INLAND', 'HANDEL');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INLAND" - OHNE MWST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INLAND', 'OHNE MWST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INLAND" - PRODUKTION
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INLAND', 'PRODUKTION');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INLAND" - ROHMAT
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INLAND', 'ROHMAT');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INLAND" - SERVICES
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INLAND', 'SERVICES');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // "INLAND" - SONST
        // Clear(GeneralPostingSetup);
        // BETFNDemoLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INLAND', 'SONST');
        // GeneralPostingSetup."Sales Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        // GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account" := GLAccount."No.";
        // GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        // GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        // GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        // GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        // GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        // GeneralPostingSetup.Modify();

        // // Create Customer Posting Groups
        // Clear(CustomerPostingGroup);
        // BETFNDemoLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'AUSLAND', 'Ausland');
        // CustomerPostingGroup."Receivables Account" := GLAccount."No.";
        // CustomerPostingGroup.Modify();

        // Clear(CustomerPostingGroup);
        // BETFNDemoLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'EU', 'EU');
        // CustomerPostingGroup."Receivables Account" := GLAccount."No.";
        // CustomerPostingGroup.Modify();

        // Clear(CustomerPostingGroup);
        // BETFNDemoLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'INLAND', 'Inland');
        // CustomerPostingGroup."Receivables Account" := GLAccount."No.";
        // CustomerPostingGroup.Modify();

        // TODO:
        // eigene Funktion für CreateGeneralPostingSetup verwenden, die mit if..get arbeitet.
    end;

    local procedure CreateCustomerPriceGroups()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 18.12.2019
        // Create FN Customer Price Groups
        // Code: Description_P: CurrencyCode: VATProdPostGrPrice_P:  AllowInvoiceDisc_P:AllowLineDisc_P: PriceInclVAT_P:
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_AT', 'Online Shop Österreich', '', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_CH', 'Online Shop Schweiz', 'CHF', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_DE', 'Online Shop Deutschland ', '', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_AT', 'Outlet AT', '', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_CH', 'Outlet CH', 'CHF', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_DE', ' Outlet DE', '', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL', 'Einzelhandel Deutschland', '', 'INLAND', false, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_AT', 'Retail AT', '', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_CH', 'Retail CH', 'CHF', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_DE', 'Retail DE', '', '', true, true, true);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS', 'Großhandel Deutschland', '', '', true, true, false);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-AT', 'Großhandel Österreich', '', '', true, true, false);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-CH', 'Großhandel Schweiz', 'CHF', '', true, true, false);
        BETFNDemoLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-GB', 'Großhandel Großbritannien', '', '', true, true, false);

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Retail Price Group" := 'RETAIL';
        BETFNFashionSetup."Whole Sale Price List" := 'PRICELIST';
        BETFNFashionSetup.Modify();
    end;

    local procedure CreateNoSeries()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InventorySetup: Record "Inventory Setup";
        NoSeries: Record "No. Series";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        WarehouseSetup: Record "Warehouse Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
    begin
        // Sales & Receivables Setup
        SalesReceivablesSetup.Get();

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'DEB', 'Debitor', true, true, 'D00010', 'D99990');
        SalesReceivablesSetup."Customer Nos." := 'DEB';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-ANGEB', 'Verkaufsangebot', true, false, '1001', '1999');
        SalesReceivablesSetup."Quote Nos." := 'V-ANGEB';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-RAHMEN', 'Rahmenauftrag', true, false, '1001', '1999');
        SalesReceivablesSetup."Blanket Order Nos." := 'V-RAHMEN';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-AUFTR-1', 'Verkaufsauftrag', true, false, '1001', '1999');
        SalesReceivablesSetup."Order Nos." := 'V-AUFTR-1';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'S-RETORD', 'Verkaufsreklamation', true, false, '1001', '1999');
        SalesReceivablesSetup."Return Order Nos." := 'S-RETORD';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-RG', 'Verkaufsrechnung', true, false, '1001', '1999');
        SalesReceivablesSetup."Invoice Nos." := 'V-RG';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-RG+', 'Geb. Verkaufsrechnung', true, false, '103001', '103999');
        SalesReceivablesSetup."Posted Invoice Nos." := 'V-RG+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-GS', 'Verkaufsgutschrift', true, false, '1001', '1999');
        SalesReceivablesSetup."Credit Memo Nos." := 'V-GS';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-GS+', 'Geb. Verkaufsgutschrift', true, false, '104001', '104999');
        SalesReceivablesSetup."Posted Credit Memo Nos." := 'V-GS+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-LIEF', 'Verkaufslieferung', true, false, '102001', '102999');
        SalesReceivablesSetup."Posted Shipment Nos." := 'V-LIEF';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-EING', 'Geb. Verkaufseingang', true, false, '107001', '107999');
        SalesReceivablesSetup."Posted Return Receipt Nos." := 'V-EING';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-MAHN', 'Mahnung', true, false, '1001', '1999');
        SalesReceivablesSetup."Reminder Nos." := 'V-MAHN';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-MAHN+', 'Registrierte Mahnung', true, false, '105001', '105999');
        SalesReceivablesSetup."Issued Reminder Nos." := 'V-MAHN+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-ZINSRG', 'Zinsrechnung', true, false, '1001', '1999');
        SalesReceivablesSetup."Fin. Chrg. Memo Nos." := 'V-ZINSRG';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-ZINSRG+', 'Registrierte Zinsrechnungen', true, false, '106001', '106999');
        SalesReceivablesSetup."Issued Fin. Chrg. M. Nos." := 'V-ZINSRG+';

        SalesReceivablesSetup."Posted Prepmt. Inv. Nos." := 'V-RG+';
        SalesReceivablesSetup."Posted Prepmt. Cr. Memo Nos." := 'V-GS+';
        SalesReceivablesSetup.Modify();

        // Warehouse Setup
        WarehouseSetup.Get();

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EING', 'Wareneingang', true, false, 'EING000001', 'EING999999');
        WarehouseSetup."Whse. Receipt Nos." := 'LOG-EING';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-AUSG', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup."Whse. Ship Nos." := 'LOG-AUSG';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EANF', 'Einlagerung', true, false, 'EINL000001', 'EINL999999');
        WarehouseSetup."Whse. Internal Put-away Nos." := 'LOG-EANF';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-KANF', 'Interne Kommiss.-Anforderung', true, false, 'KA000001', 'KA999999');
        WarehouseSetup."Whse. Pick Nos." := 'LOG-KANF';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EINL', 'Einlagerung', true, false, 'EINL000001', 'EINL999999');
        WarehouseSetup."Whse. Put-away Nos." := 'LOG-EINL';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-KOMM', 'Kommissionierung', true, false, 'KOMM000001', 'KOMM999999');
        WarehouseSetup."Whse. Pick Nos." := 'LOG-KOMM';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EING+', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup."Posted Whse. Receipt Nos." := 'LOG-EING+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-AUSG+', 'Gebuchter Warenausgang', true, false, 'GEWA000001', 'GEWA999999');
        WarehouseSetup."Posted Whse. Shipment Nos." := 'LOG-AUSG+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EINL+', 'Reg Einlagerung', true, false, 'REINL00001', 'REINL99999');
        WarehouseSetup."Registered Whse. Pick Nos." := 'LOG-EINL+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-KOMM+', 'Registr. Kommissionierung', true, false, 'REGK000001', 'REGK999999');
        WarehouseSetup."Whse. Movement Nos." := 'LOG-KOMM+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-LPUML', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup."Registered Whse. Movement Nos." := 'LOG-LPUML';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-LPUML+', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup."Whse. Receipt Nos." := 'LOG-LPUML+';

        WarehouseSetup.Modify();

        // Purchases & Payables Setup
        PurchasesPayablesSetup.Get();

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'KRED', 'Kreditor', true, false, '70300', '70500');
        PurchasesPayablesSetup."Vendor Nos." := 'KRED';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-ANFR', 'Einkaufsanfrage', true, false, '70300', '70500');
        PurchasesPayablesSetup."Quote Nos." := 'E-ANFR';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-RAHMEN', 'Rahmenbestellung', true, false, '70300', '70500');
        PurchasesPayablesSetup."Blanket Order Nos." := 'E-RAHMEN';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-BEST', 'Bestellung', true, false, '70300', '70500');
        PurchasesPayablesSetup."Order Nos." := 'E-BEST';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'EK-REKL', 'Einkaufsreklamation', true, false, '70300', '70500');
        PurchasesPayablesSetup."Return Order Nos." := 'EK-REKL';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-RG', 'Einkaufsrechnung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Invoice Nos." := 'E-RG';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-RG+', 'Geb. Einkaufsrechnung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Posted Invoice Nos." := 'E-RG+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-GS', 'Einkaufsgutschrift', true, false, '1001', '1999');
        PurchasesPayablesSetup."Credit Memo Nos." := 'E-GS';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-GS+', 'Geb. Einkaufsgutschrift', true, false, '1001', '1999');
        PurchasesPayablesSetup."Posted Credit Memo Nos." := 'E-GS+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-LIEF', 'Einkaufslieferung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Posted Receipt Nos." := 'E-LIEF';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-AUSG', 'Geb. Einkaufsausgang', true, false, '1001', '1999');
        PurchasesPayablesSetup."Posted Return Shpt. Nos." := 'E-AUSG';

        PurchasesPayablesSetup."Posted Prepmt. Inv. Nos." := 'E-RG+';
        PurchasesPayablesSetup."Posted Prepmt. Cr. Memo Nos." := 'E-GS+';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'EKLIEFANM', 'Einkaufslieferanmahnung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Delivery Reminder Nos." := 'EKLIEFANM';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'EKLIEFANM+', 'Reg. Einkaufslieferanmahnung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Issued Delivery Reminder Nos." := 'EKLIEFANM+';

        PurchasesPayablesSetup.Modify();

        // Inventory Setup
        InventorySetup.Get();

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ARTIKEL', 'Fashion Artikel', true, false, '5000000', '');
        InventorySetup."Item Nos." := NoSeries.Code;
        InventorySetup."Nonstock Item Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'U-AUFTR', 'Umlagerungsauftrag', true, false, '1001', '1999');
        InventorySetup."Transfer Order Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'U-AUSG', 'Umlagerungsausgang', true, false, '1001', '1999');
        InventorySetup."Posted Transfer Shpt. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'U-EING', 'Umlagerungseingang', true, false, '1001', '1999');
        InventorySetup."Posted Transfer Rcpt. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-EINLAG', 'Lagereinlagerung', true, false, 'LEIN000001', 'LEIN999999');
        InventorySetup."Inventory Put-away Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-EINL+', 'Gebuchte Lagereinlagerung', true, false, 'GLEI000001', 'GLEI999999');
        InventorySetup."Posted Invt. Put-away Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KOMM', 'Lagerkommissionierung', true, false, 'LKOM000001', 'LKOM999999');
        InventorySetup."Inventory Pick Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KOMM+', 'Gebuchte Lagerkommissionierung', true, false, 'GLKO000001', 'GLKO999999');
        InventorySetup."Posted Invt. Pick Nos." := NoSeries.Code;

        InventorySetup.Modify();

        // Fashion Setup;
        BETFNFashionSetup.Get();

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'G-IDNR', 'Nummernserie Gruppenidentnummern', true, false, '1000000', '');
        BETFNFashionSetup."Tracking Code Group Ident" := NoSeries.Code;
        BETFNFashionSetup."Group Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-IDNR', 'Nummernserie Einzelidentnummern', true, false, '20000000', '');
        BETFNFashionSetup."Tracking Code Single Ident" := NoSeries.Code;
        BETFNFashionSetup."Single Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'EAN', 'Nummernserie EAN-Codes', true, false, '200000000000', '');
        BETFNFashionSetup."EAN Codes" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'PRODPLAN', 'Nummernserie PRODPLAN', true, false, 'PP00000', '');
        BETFNFashionSetup.Productplanning := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'KOMMRECH', 'Nummernserie KOMMRECH', true, false, 'KR00000', '');
        BETFNFashionSetup."Consignment Invoices" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'PRICELIST', 'Nummernserie PRICELIST', true, false, 'PL00000', '');
        BETFNFashionSetup."Whole Sale Price List" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORD_PROP', 'Nummernserie ORD_PROP', true, false, 'OP00000', '');
        BETFNFashionSetup.Replenishments := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'PACKAGE', 'Nummernserie PACKAGE', true, false, 'P000001', '');
        BETFNFashionSetup.Packages := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'NOS', 'NOS Vorschläge', true, false, 'NOSV00001', '');
        BETFNFashionSetup."NOS Proposal" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'WGV600', 'Sortimente', true, false, '600-0000', '600-9999');
        BETFNFashionSetup.Bundle := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'AVIS', 'Avis', true, false, 'ADV00001', '');
        BETFNFashionSetup.Advices := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'AVIS+', 'Avis gebucht', true, false, 'ADVP00001', '');
        BETFNFashionSetup."Posted Advice Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'WE_BUCH', 'Nummernserie WE_BUCH', true, false, 'RB00000', '');
        BETFNFashionSetup."Receipt Book" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'VERTEILUNG', 'Verteilung', true, false, 'VT00000', '');
        BETFNFashionSetup.Distributions := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ABSCHRIFT', 'Abschriften', true, false, 'AS00000', '');
        BETFNFashionSetup."Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ABSCHRIFT+', 'Gebuchte Abschriften', true, false, 'GAS000000', '');
        BETFNFashionSetup."Posted Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'BONI', 'BONI', true, false, 'BO00000', '');
        BETFNFashionSetup.Gratifications := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'GBO', 'Geb. Bonusbelege', true, false, 'GBO00001', 'GBO99999');
        BETFNFashionSetup."Posted Gratifications" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INVABSCH', 'Nummernserie INVABSCH', true, false, 'PP00000', '');
        BETFNFashionSetup.Stocktakings := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INVFACHKON', 'Nummernserie INVFACHKON', true, false, 'FK00000', '');
        BETFNFashionSetup."Stocktaking Bin Check" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ETIKETTEN', 'Etikettendruckauftrag', true, false, 'PJ00000001', '');
        BETFNFashionSetup."Label Print Job Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ZUTEILUNG', 'Nummernserie ZUTEILUNG', true, false, 'ZT00000', '');
        BETFNFashionSetup.Allocations := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'KORRSTORNO', 'Korrekturbelege', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'KORRSTO+', 'Geb. Korrekturbelege', true, false, 'GKS00001', '');
        BETFNFashionSetup."Posted Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'VKVERTEILE', 'Verkaufsverteiler', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Distribution" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'UMSCHICHT', 'Umschichtungsbelege', true, false, 'UMSCHICHT00001', '');
        BETFNFashionSetup."Restacking Nos." := NoSeries.Code;
        BETFNFashionSetup.Redistribution := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LIEFERKETT', '', true, false, 'L000001', '');
        BETFNFashionSetup."Process Chain Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORDERVORSC', 'Ordervorschlag', true, false, 'OV000001', '');
        BETFNFashionSetup."Order Proposal Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORDSPLIT', 'Order Split', true, false, 'OS000001', '');
        BETFNFashionSetup."Delivery Distribution Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KORR', 'Lagerkorrektur', true, false, 'LK000001', '');
        BETFNFashionSetup."Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KORR+', 'Lagerkorrektur gebucht', true, false, 'LKG00001', '');
        BETFNFashionSetup."Posted Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'L - FREIGHT', 'Ladeliste Logistik', true, false, 'LL0000001', '');
        BETFNFashionSetup."Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'L - FREIGHT+', 'Ladeliste Registriert Logistik', true, false, 'RLL0000001', '');
        BETFNFashionSetup."Registered Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'COLLINVOIC', 'Sammelrechnungsliste', true, false, 'CI000001', '');
        BETFNFashionSetup."Collective Invoice Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'SCANNBELEG', 'Scannbeleg (WE etc.)', true, false, 'SB000001', '');
        BETFNFashionSetup."Scan Check Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'UMSSCAN', 'Nummernserie UMSSCAN', true, false, 'UMSSCAN00001', '');
        BETFNFashionSetup."Restacking Scan Nos." := NoSeries.Code;

        BETFNFashionSetup.Modify();

        // [edi]
        BETFNEDISetup.Get();

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INPRICAT', 'INPRICAT', true, true, 'INPR00010', 'INPR99990');
        BETFNEDISetup."IN PRICAT-Nos." := 'INPRICAT';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTPRICAT', 'OUTPRICAT', true, true, 'D00010', 'D99990');
        BETFNEDISetup."OUT PRICAT-Nos." := 'OUTPRICAT';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTORDERS', 'OUTORDERS', true, true, 'D00010', 'D99990');
        BETFNEDISetup."OUT ORDERS-Nos." := 'OUTORDERS';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'EVENT', 'EVENT', true, true, 'D00010', 'D99990');
        BETFNEDISetup."Event Nos." := 'EVENT';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INORDER', 'INORDER', true, true, '00010', '99990');
        BETFNEDISetup."IN ORDERS-Nos." := 'INORDER';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INSLSRPT', 'INSLSRPT', true, true, '00010', '99990');
        BETFNEDISetup."IN SLSRPT-Nos." := 'INSLSRPT';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INORDRSP', 'INORDRSP', true, true, '00010', '99990');
        BETFNEDISetup."IN ORDRSP-Nos." := 'INORDRSP';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ININVRPT', 'ININVRPT', true, true, '00010', '99990');
        BETFNEDISetup."IN INVRPT-Nos." := 'ININVRPT';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTORDRSP', 'OUTORDRSP', true, true, '00010', '99990');
        BETFNEDISetup."OUT ORDRSP-Nos." := 'OUTORDRSP';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTDESADV', 'OUTDESADV', true, true, '00010', '99990');
        BETFNEDISetup."OUT DESADV-Nos." := 'OUTDESADV';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'DESADV', 'DESADV', true, true, '00010', '99990');
        BETFNEDISetup."DESADV Message name" := 'DESADV';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTINVOIC', 'OUTINVOIC', true, true, '00010', '99990');
        BETFNEDISetup."OUT INVOIC-Nos." := 'OUTINVOIC';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INPRICAT', 'INPRICAT', true, true, '00010', '99990');
        BETFNEDISetup."IN PRICAT-Nos." := 'INPRICAT';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INDESADV', 'INDESADV', true, true, '00010', '99990');
        BETFNEDISetup."IN DESADV-Nos." := 'INDESADV';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTSLSRPT', 'OUTSLSRPT', true, true, '00010', '99990');
        BETFNEDISetup."OUT SLSRPT-Nos." := 'OUTSLSRPT';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ININVOIC', 'ININVOIC', true, true, '00010', '99990');
        BETFNEDISetup."IN INVOIC-Nos." := 'ININVOIC';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTINVRPT', 'OUTINVRPT', true, true, '00010', '99990');
        BETFNEDISetup."OUT INVRPT-Nos." := 'OUTINVRPT';

        BETFNEDISetup.Modify();

        // [commission]
        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'PROV', 'Provision', true, false, 'P000001', '');
        BETFNCommissionSetup."Commission Nos." := 'PROV';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'PROVABR', 'Provisionsabrechnung', true, false, 'PA000001', '');
        BETFNCommissionSetup."Account Document Nos." := 'PROVABR';

        BETFNCommissionSetup.Modify();

        // [pdm]
        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'PDMCALC', 'PDM Kalkulationen', true, true, 'PDMC00001', '');
        BETFNPDMSetup.Calculations := 'PDMCALC';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'EBESTM', 'EK-Bestellung Muster', true, false, 'EKM00001', '');
        BETFNPDMSetup."Sample Orders" := 'EBESTM';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'KOLL', 'Kollektionen', true, true, '22/1-0001', '22/1-9999');
        BETFNPDMSetup.Collections := 'KOLL';

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'MASSTAB', 'Maßtabellennr.', true, false, 'MA-0001', '');
        BETFNPDMSetup."Admeasurement Scale Nos." := 'MASSTAB';
        BETFNPDMSetup."Prod. Admeasurement Scale Nos." := 'MASSTAB';

        BETFNPDMSetup.Modify()
    end;

    procedure SetupAdviceProcess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 20.12.2019
        // Setup Advice Process
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Dif. AdviceGenB. Posting Group" := 'INLAND';
        BETFNFashionSetup."Dif. Advice Reason Code" := 'AVISDIFF';
        BETFNFashionSetup.Modify();
    end;

    local procedure CreateOrderTypes()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNOrderType: Record "BET FN Order Type";
    begin
        // beterna SKe 20.12.2019
        // Create FN Order Types
        BETFNDemoLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);
        Clear(BETFNOrderType);
        BETFNDemoLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'REORDER', 'Nachorder', false, false);
        Clear(BETFNOrderType);
        BETFNDemoLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'ROH', 'Rohmaterial', false, false);
        Clear(BETFNOrderType);
        BETFNDemoLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'SAMPLE', 'Mustereinkauf', false, false);
        Clear(BETFNOrderType);
        BETFNDemoLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SAMPLE', 'Musterlieferung an Kunden', false, false);
        Clear(BETFNOrderType);
        BETFNDemoLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SOFORT', 'Sofortauftrag', true, false);
        Clear(BETFNOrderType);
        BETFNDemoLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'VORORDER', 'Vororder', false, true);

        // use order types in test data
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Sal." := true;
        BETFNFashionSetup."Sales Preorder Order Type" := 'VORORDER';
        BETFNFashionSetup."Sales Reorder Order Type" := 'SOFORT';
        BETFNFashionSetup."Use Order Type (Variable) Pur." := true;
        BETFNFashionSetup."Purch. Preorder Order Type" := 'PREORDER';
        BETFNFashionSetup."Purch. Reorder Order Type" := 'REORDER';
        BETFNFashionSetup.Modify();
    end;

    local procedure CreateLocations()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
    begin
        // beterna SKe 20.12.2019
        // Create FN Locations

        BETFNFashionSetup.Get();

        // 01
        BETFNDemoLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, true); //WE/WA
        Location.Address := 'Bornaer Str. 19';
        Location.Validate("Post Code", '04229');
        Location.Validate(City, 'Leipzig');
        Location."Country/Region Code" := 'DE';
        Location.Contact := 'Herr Mueller';
        Location."Phone No." := '034297 6480';
        Location."E-Mail" := 'info@be-terna.com';
        // FN
        Location."BET FN Type" := Location."BET FN Type"::"Whole Sale";
        Location.Validate("BET FN Active", true);
        Location.Validate("BET FN Main Warehouse", true);
        Location.Validate("BET FN Location Price Group", 'RETAIL');
        Location.Modify();
        BETFNFashionSetup."Central Warehouse Whole Sale" := Location.Code;
        BETFNFashionSetup.Modify();

        // 02
        clear(Location);
        BETFNDemoLibraryInventory.CreateLocation(Location, '02', 'Zentrallager Einzelhandel', false, false, false, true, true); //WE/WA
        Location.Address := 'Bornaer Str. 19';
        Location.Validate("Post Code", '04229');
        Location.Validate(City, 'Leipzig');
        Location."Country/Region Code" := 'DE';
        Location.Contact := 'Herr Mueller';
        Location."Phone No." := '034297 6480';
        Location."E-Mail" := 'info@be-terna.com';
        // FN
        Location."BET FN Type" := Location."BET FN Type"::Retail;
        Location.Validate("BET FN Active", true);
        Location.Validate("BET FN Main Warehouse", true);
        Location.Modify();
        BETFNFashionSetup."Central Warehouse Retail" := Location.Code;
        BETFNFashionSetup.Modify();

        // 101
        clear(Location);
        BETFNDemoLibraryInventory.CreateLocation(Location, '101', 'Leipzig', false, false, false, true, true);
        Location.Address := 'Bornaische Str. 5';
        Location.Validate("Post Code", '04229');
        Location.Validate(City, 'Leipzig');
        Location."Country/Region Code" := 'DE';
        // FN
        Location."BET FN Type" := Location."BET FN Type"::Retail;
        Location.Validate("BET FN Active", true);
        Location.Validate("BET FN Location Price Group", 'RETAIL_DE');
        Location.Validate("BET FN Main Warehouse", false);
        Location.Validate("BET FN Shop", true);
        Location."BET FN Deliver With IN Transt" := true;
        Location.Modify();
        CreateTransitLocations(Location);

        // 102
        clear(Location);
        BETFNDemoLibraryInventory.CreateLocation(Location, '102', 'Wien', false, false, false, false, false);
        Location.Validate("Post Code", '1100');
        Location.Validate(City, 'Wien');
        Location."Country/Region Code" := 'AT';
        // FN
        Location."BET FN Type" := Location."BET FN Type"::Retail;
        Location.Validate("BET FN Active", true);
        Location.Validate("BET FN Location Price Group", 'RETAIL_AT');
        Location.Validate("BET FN Main Warehouse", false);
        Location.Validate("BET FN Shop", true);
        Location."BET FN Deliver With IN Transt" := true;
        Location.Modify();
        CreateTransitLocations(Location);

        // 103
        clear(Location);
        BETFNDemoLibraryInventory.CreateLocation(Location, '103', 'München', false, true, false, false, false);
        Location.Validate("Post Code", '80997');
        Location.Validate(City, 'München');
        Location."Country/Region Code" := 'DE';
        // FN
        Location."BET FN Type" := Location."BET FN Type"::Retail;
        Location.Validate("BET FN Active", true);
        Location.Validate("BET FN Location Price Group", 'OUTLET_DE');
        Location.Validate("BET FN Main Warehouse", false);
        Location.Validate("BET FN Shop", true);
        Location."BET FN Deliver With IN Transt" := true;
        Location.Modify();
        CreateTransitLocations(Location);

        //01A
        clear(Location);
        BETFNDemoLibraryInventory.CreateLocation(Location, '01A', 'Schwimmende Ware Zentrallager', false, false, false, true, true);
        // FN
        Location."BET FN Type" := Location."BET FN Type"::Retail;
        Location.Validate("BET FN Active", true);
        Location.Validate("BET FN Main Warehouse", true);
        Location.Validate("BET FN Chk PJ Exist Whse Shpt", true);
        Location.Validate("BET FN Advice Def Target Loc", '01');
        Location.Modify();
    end;

    procedure CreateTransitLocations(var Location: Record Location)
    var
        TransLocation: Record Location;
        NoTransitLocation: Record Location;
        Route: Record "Transfer Route";
        TransLocationString: Code[10];
    begin
        if Location."BET FN Deliver With IN Transt" then begin
            Location.TestField("Use As In-Transit", false);
            TransLocationString := '#' + CopyStr(Location.Code, 1, 9);
            if TransLocation.Get(TransLocationString) then
                TransLocation.TestField("Use As In-Transit")
            else
                TransLocation.Reset();
            TransLocation.Init();
            TransLocation := Location;
            TransLocation.Code := TransLocationString;
            TransLocation.Name := 'TRANSIT ' + CopyStr(Location.Name, 1, 22);
            TransLocation."Use As In-Transit" := true;
            TransLocation."BET FN Deliver With IN Transt" := false;
            TransLocation."BET FN Shop" := false;
            TransLocation."BET FN Ranking Base" := 0;
            TransLocation."BET FN Ranking" := 0;
            TransLocation.Insert();
            Route.Reset();
            Route.SetRange("Transfer-to Code", Location.Code);
            Route.DeleteAll();
            Route.Reset();

            NoTransitLocation.Reset();
            NoTransitLocation.SetRange("Use As In-Transit", false);
            NoTransitLocation.SetFilter(Code, '<>%1', Location.Code);
            if NoTransitLocation.Find('-') then
                repeat
                    Route.Reset();
                    Route.Init();
                    Route."Transfer-from Code" := NoTransitLocation.Code;
                    Route."Transfer-to Code" := Location.Code;
                    Route."In-Transit Code" := TransLocation.Code;
                    Route.Insert();
                until NoTransitLocation.Next() = 0;
        end else begin
            Route.Reset();
            Route.SetRange("Transfer-to Code", Location.Code);
            Route.DeleteAll();
            Route.Reset();
        end;
    end;

    procedure CreateLocationGroups()
    var
        BETFNLocationGroup: Record "BET FN Location Group";
    begin
        BETFNDemoLibraryInventory.CreatetLocationGroup(BETFNLocationGroup, 'NOS', 'NOS Filialen');
        clear(BETFNLocationGroup);
        BETFNDemoLibraryInventory.CreatetLocationGroup(BETFNLocationGroup, 'V-BS', 'Verfügbarkeit Bestand');
        clear(BETFNLocationGroup);
        BETFNDemoLibraryInventory.CreatetLocationGroup(BETFNLocationGroup, 'V-EK', 'Verfügbarkeit Einkauf');
        clear(BETFNLocationGroup);
        BETFNDemoLibraryInventory.CreatetLocationGroup(BETFNLocationGroup, 'V-VK', 'Verfügbarkeit Verkauf');
    end;

    procedure AssignLocationsToLocationGroups()
    var
        BETFNLocationAssigned: Record "BET FN Location Assigned";
        Location: Record Location;
    begin
        BETFNDemoLibraryInventory.AssignLocationToLocationGroup(BETFNLocationAssigned, 'NOS', '101');
        clear(BETFNLocationAssigned);
        BETFNDemoLibraryInventory.AssignLocationToLocationGroup(BETFNLocationAssigned, 'NOS', '102');
        clear(BETFNLocationAssigned);
        BETFNDemoLibraryInventory.AssignLocationToLocationGroup(BETFNLocationAssigned, 'NOS', '103');
        clear(BETFNLocationAssigned);
        BETFNDemoLibraryInventory.AssignLocationToLocationGroup(BETFNLocationAssigned, 'V-BS', '01');
        clear(BETFNLocationAssigned);
        BETFNDemoLibraryInventory.AssignLocationToLocationGroup(BETFNLocationAssigned, 'V-EK', '01');
        clear(BETFNLocationAssigned);
        BETFNDemoLibraryInventory.AssignLocationToLocationGroup(BETFNLocationAssigned, 'V-EK', '01A');
        clear(BETFNLocationAssigned);
        BETFNDemoLibraryInventory.AssignLocationToLocationGroup(BETFNLocationAssigned, 'V-VK', '01');

        if Location.get('01') then begin
            Location."BET FN Available Loc Gr Purch" := 'V-EK';
            Location."BET FN Available Loc Gr Sales" := 'V-VK';
            Location."BET FN Available Loc Gr Invt" := 'V-BS';
            Location.Modify(true);
        end;
    end;

    procedure CreateInventoryPostingSetup()
    var
        InventoryPostingSetup: Record "Inventory Posting Setup";
    begin
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '01', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '01', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '01', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '01A', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '01A', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '01A', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '02', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '02', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '02', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '101', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '101', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '101', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '102', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '102', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '102', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '103', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '103', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '103', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#101', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#101', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#101', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#102', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#102', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#102', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#103', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#103', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        clear(InventoryPostingSetup);
        BETFNDemoLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, '#103', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
    end;

    local procedure CreateGeneralLedgerSetupSettings()
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        GeneralLedgerSetup."Allow Posting From" := 0D;
        GeneralLedgerSetup."Allow Posting To" := 0D;
        GeneralLedgerSetup."Local Address Format" := GeneralLedgerSetup."Local Address Format"::"Blank Line+Post Code+City";
        GeneralLedgerSetup."Inv. Rounding Precision (LCY)" := 0.01;
        GeneralLedgerSetup."Inv. Rounding Type (LCY)" := GeneralLedgerSetup."Inv. Rounding Type (LCY)"::Nearest;
        GeneralLedgerSetup."Amount Decimal Places" := '2:2';
        GeneralLedgerSetup."Unit-Amount Rounding Precision" := 0.00001;
        GeneralLedgerSetup."Unit-Amount Decimal Places" := '2:5';
        GeneralLedgerSetup."LCY Code" := 'EUR';
        GeneralLedgerSetup."Local Currency Symbol" := '';
        GeneralLedgerSetup."Local Currency Description" := '';
        GeneralLedgerSetup.Modify();
    end;

    local procedure SetCompanyInformationDemoData()
    var
        CompanyInformation: Record "Company Information";
    begin
        if not CompanyInformation.Get() then
            CompanyInformation.Init();

        // General
        CompanyInformation.Name := 'BE-terna GmbH';
        CompanyInformation.Address := 'Bornaer Strasse 19';
        CompanyInformation.City := 'Leipzig';
        CompanyInformation."Post Code" := '04288';
        CompanyInformation."Country/Region Code" := 'DE';
        CompanyInformation."VAT Registration No." := 'DE777777777';
        CompanyInformation."VAT Representative" := '12345';
        // Communication
        CompanyInformation."E-Mail" := 'info@be-terna.com';
        CompanyInformation."Home Page" := 'www.be-terna.com';
        // Payments
        CompanyInformation."Bank Name" := 'Sparkasse';
        CompanyInformation."Bank Branch No." := '800800800';
        CompanyInformation."Bank Account No." := '081599879';
        CompanyInformation."Payment Routing No." := '';
        CompanyInformation."Giro No." := '';
        CompanyInformation."SWIFT Code" := '';
        CompanyInformation.IBAN := '11111111111111111111111';
        // Tax Office
        CompanyInformation."Tax Office Number" := '1546';
        CompanyInformation."Registration No." := '12345678912';
        CompanyInformation."Tax Office Name" := 'Finanzamt Leipzig';
        CompanyInformation."Tax Office Address" := 'Wilhelm-Liebknecht-Platz 3/4';
        CompanyInformation."Tax Office Post Code" := '04105';
        CompanyInformation."Tax Office City" := 'Leipzig';
        CompanyInformation."Tax Office Country/Region Code" := 'DE';
        CompanyInformation."Tax Office Area" := CompanyInformation."Tax Office Area"::Sachsen;

        CompanyInformation.Modify();

    end;

    /// <summary>
    /// Adds the FN reports as default in the report selection.
    /// </summary>
    procedure SetupReports()
    var
    begin
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Ret.Rcpt.", 5079231);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Order", 5079320);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Return", 5079321);
        SetupSingleReport(Enum::"Report Selection Usage"::"Inv1", 5079397);
        SetupSingleReport(Enum::"Report Selection Usage"::"Inv2", 5079398);
        SetupSingleReport(Enum::"Report Selection Usage"::"Inv3", 5079399);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Order", 5079400);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Invoice", 5079401);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Shipment", 5079402);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Cr.Memo", 5079403);
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Return", 5079404);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Invoice", 5079405);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Cr.Memo", 5079406);
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Ret.Shpt.", 5079407);
    end;

    /// <summary>
    /// Adds a specific report as default in the report selection.
    /// </summary>
    local procedure SetupSingleReport(Usage: Enum "Report Selection Usage"; ReportID: Integer)
    var
        ReportSelections: Record "Report Selections";
    begin
        ReportSelections.Reset();
        ReportSelections.SetRange(Usage, Usage);
        ReportSelections.SetRange(Sequence, '1');
        ReportSelections.SetFilter("Report ID", '<>%1', ReportID);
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
    /// Create Sizes
    /// </summary>
    procedure CreateSizes()
    var
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '-', 'No Size');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '10', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '10,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '100', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '100ML', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '102', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '104', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '105', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '106', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '11', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '11,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '110', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '110/116', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '114', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '115', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '116', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '12', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '12,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '120', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '122', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '122/128', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '125', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '128', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '13', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '130', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '134', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '134/140', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '140', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '146', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '146/152', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '15', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '152', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '158', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '164', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '170', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '176', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '200ML', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '23', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '24', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '25', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '250ML', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '26', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '27', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '28', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '29', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '3', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '3,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '30', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '300ML', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '31', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '32', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '33', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '34', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '35', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '36', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '36,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '37', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '37,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '38', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '38,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '39', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '39,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '4', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '4,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '40', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '40,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '41', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '41,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '42', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '43', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '44', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '45', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '46', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '47', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '48', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '5,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '50', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '52', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '54', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '55', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '56', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '58', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '6', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '6,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '60', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '62', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '64', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '65', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '66', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '7', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '7,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '70', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '75', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '8', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '8,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '80', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '85', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '86', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '9', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '9,5', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '90', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '92', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '94', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '95', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '98', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, '98/104', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'L', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'L/XL', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'M', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'S', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'W28', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'W30', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'W32', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'W34', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'W36', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'W38', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'W40', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'W42', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'XL', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'XS', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'XXL', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'XXS', '');
        clear(BETFNSizesTotal);
        BETFNDemoLibraryInventory.CreateSizesFNDemo(BETFNSizesTotal, 'XXXL', '');
    end;

    /// <summary>
    /// Create Size Runs
    /// </summary>
    procedure CreateSizeRunGroups()
    var
        BETFNSizeRunGroup: Record "BET FN Size Run Group";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNSizeRunGroup);
        BETFNDemoLibraryInventory.CreateSizeRunGroupFNDemo(BETFNSizeRunGroup, 'CUP', 'CUP Größen');
        clear(BETFNSizeRunGroup);
        BETFNDemoLibraryInventory.CreateSizeRunGroupFNDemo(BETFNSizeRunGroup, 'DOB', 'DOB Größen');
        clear(BETFNSizeRunGroup);
        BETFNDemoLibraryInventory.CreateSizeRunGroupFNDemo(BETFNSizeRunGroup, 'HAKA', 'HAKA Größen');
        clear(BETFNSizeRunGroup);
        BETFNDemoLibraryInventory.CreateSizeRunGroupFNDemo(BETFNSizeRunGroup, 'INCH', 'INCH Größen');
        clear(BETFNSizeRunGroup);
        BETFNDemoLibraryInventory.CreateSizeRunGroupFNDemo(BETFNSizeRunGroup, 'UNI', 'UNI Größen');
    end;

    /// <summary>
    /// Create Size Runs
    /// </summary>
    procedure CreateSizeRuns()
    var
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'CUP A', 'Mieder', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'CUP B', 'Mieder', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'CUP C', 'Mieder', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'CUP D', 'Mieder', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'CUP E', 'Mieder', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'CUP F', 'Mieder', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'CUP G', 'Mieder', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'CUP H', 'Mieder', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'DG', 'Damen (34-56)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'DSD', 'Damenschuhe (dt. 36-42)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'DSE', 'Damenschuhe (engl. 3-8,5)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'EG', 'Einheitsgröße', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'HG', 'Herren (44-66)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'HSD', 'Herrenschuhe (dt. 39-47)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'HSE', 'Herrenschuhe (engl. 6-13)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'KG1', 'Kinder (86-176)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'KG4', 'Kinder (DS)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'KS', 'Kinderschuhe (23-35)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'KW', 'Kragenweite Herrenhemd', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L28', 'Jeans Länge 28', '', 10);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L29', 'Jeans Länge 29', '', 20);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L30', 'Jeans Länge 30', '', 30);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L31', 'Jeans Länge 30', '', 40);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L32', 'Jeans Länge 32', '', 50);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L34', 'Jeans Länge 34', '', 60);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L36', 'Jeans Länge 36', '', 70);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L38', 'Jeans Länge 38', '', 80);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L40', 'Jeans Länge 40', '', 90);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'L42', 'Jeans Länge 42', '', 100);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'NS', 'No size', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'SOD', 'Socken (dt. 36-46)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'SOE', 'Socken (engl. 9-13)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'TUBE', 'Pflegemittel (100-300ml)', '', 0);
        clear(BETFNSizeRunsTotal);
        BETFNDemoLibraryInventory.CreateSizeRunsFNDemo(BETFNSizeRunsTotal, 'US', 'Unisex (XXS-XXXL)', '', 0);
    end;

    /// <summary>
    /// Create Sizes Assigned
    /// </summary>
    procedure CreateSizesAssigned()
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        // Assign sizes
        if BETFNSizeRunsTotal.FindSet() then
            repeat
                case BETFNSizeRunsTotal.Code of
                    'CUP A', 'CUP B', 'CUP C', 'CUP D', 'CUP E', 'CUP F', 'CUP G', 'CUP H':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '65', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '70', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '75', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '80', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '85', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '90', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '95', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '100', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '105', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '110', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '115', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '120', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '125', 13);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '130', 14);
                        end;
                    'DG':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '34', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '36', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '38', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '42', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '44', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '46', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '48', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '50', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '52', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '54', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '56', 12);
                        end;
                    'DG2':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '17', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '18', 20);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '19', 30);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '20', 40);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '21', 50);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '22', 60);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '23', 70);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '24', 80);
                        end;
                    'DSD':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '36', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '36,5', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '37', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '37,5', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '38', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '38,5', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '39', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '39,5', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40,5', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '41', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '41,5', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '42', 13);
                        end;
                    'DSE':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '3', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '3,5', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '4', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '4,5', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '5', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '5,5', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '6', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '6,5', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '7', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '7,5', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '8', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '8,5', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '9', 13);
                        end;
                    'EG':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '-', 0);
                        end;
                    'GÜ':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '65', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '70', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '75', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '80', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '85', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '90', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '95', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '100', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '105', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '110', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '115', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '120', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '125', 13);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '130', 14);
                        end;
                    'HG':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '44', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '46', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '48', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '50', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '52', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '54', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '56', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '58', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '60', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '62', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '64', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '66', 12);
                        end;
                    'HS', 'HSE':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '6', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '6,5', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '7', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '7,5', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '8', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '8,5', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '9', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '9,5', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '10', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '10,5', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '11', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '11,5', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '12', 13);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '12,5', 14);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '13', 15);
                        end;
                    'HSD':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '39', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '41', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '42', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '43', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '44', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '45', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '46', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '47', 9);
                        end;
                    'HÜ':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '50', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '51', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '52', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '53', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '54', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '55', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '56', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '57', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '58', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '59', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '60', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '61', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '62', 13);
                        end;
                    'HZ':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '90', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '94', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '98', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '102', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '106', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '110', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '114', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '24', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '25', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '26', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '27', 13);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '28', 14);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '29', 15);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '30', 16);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '31', 17);
                        end;
                    'IG':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '26', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '27', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '28', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '29', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '30', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '31', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '32', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '33', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '34', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '35', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '36', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '38', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40', 13);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '42', 14);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '44', 15);
                        end;
                    'KETTEN':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '19', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '21', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '25', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '30', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '35', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '41', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '42', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '45', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '50', 0);
                        end;
                    'KG1':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '86', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '92', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '98', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '104', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '110', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '116', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '122', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '128', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '134', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '140', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '146', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '152', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '158', 13);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '164', 14);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '170', 15);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '176', 16);
                        end;
                    'KG2':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '1', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '2', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '3', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '4', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '5', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '6', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '7', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '8', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '9', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '10', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '11', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '12', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '13', 13);
                        end;
                    'KG3':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '50', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '55', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '60', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '65', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '70', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '75', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '80', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '85', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '90', 9);
                        end;
                    'KG4':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '98/104', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '110/116', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '122/128', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '134/140', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '146/152', 5);
                        end;
                    'KS':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '23', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '24', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '25', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '26', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '27', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '28', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '29', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '30', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '31', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '32', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '33', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '34', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '35', 13);
                        end;
                    'KST':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '35-38', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '39-42', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '43-46', 0);
                        end;
                    'KW':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '36', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '37', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '38', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '39', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '41', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '42', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '43', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '44', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '45', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '46', 11);
                        end;
                    'L28', 'L29', 'L30', 'L31', 'L32', 'L34', 'L36', 'L38', 'L40', 'L42':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'W28', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'W30', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'W32', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'W34', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'W36', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'W38', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'W40', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'W42', 0);
                        end;
                    'LÄNGEN':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '10', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '12', 20);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '14', 30);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '16', 40);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '18', 50);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '20', 60);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '22', 70);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '24', 80);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '26', 90);
                        end;
                    'NS':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '-', 0);
                        end;
                    'RG':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '15', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '16', 20);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '17', 30);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '17 1/2', 40);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '18', 50);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '18 1/2', 60);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '19', 70);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '20', 80);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '21', 90);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '22', 100);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '23', 110);
                        end;
                    'RV MITTE':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '64', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '66', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '68', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '70', 0);
                        end;
                    'SOD':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '36', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '37', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '38', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '39', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '41', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '42', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '43', 8);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '44', 9);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '45', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '46', 11);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '47', 12);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '48', 13);
                        end;
                    'SOE':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '9', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '10', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '11', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '12', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '13', 5);
                        end;
                    'SOK':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '43/45', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '45/47', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '47/49', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '49/51', 0);
                        end;
                    'SON':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '36/38', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '38/40', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '40/42', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '42/44', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '44/46', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '48/50', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '52/54', 0);
                        end;
                    'SPORT':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '152', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '155', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '157', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '159', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '162', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '165', 6);
                        end;
                    'TUBE':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '100ML', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '200ML', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '250ML', 0);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '300ML', 0);
                        end;
                    'US':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'XXS', 1);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'XS', 2);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'S', 3);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'M', 4);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'L', 5);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'XL', 6);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'XXL', 7);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, 'XXXL', 8);
                        end;
                    'ZIPPER':
                        begin
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '10', 10);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '12', 20);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '14', 30);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '16', 40);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '18', 50);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '20', 60);
                            clear(BETFNSizesAssigned);
                            BETFNDemoLibraryInventory.AssignSizeToSizeRunFNDemo(BETFNSizesAssigned, BETFNSizeRunsTotal.Code, '22', 70);
                        end;
                end;
            until BETFNSizeRunsTotal.next = 0;
    end;

    /// <summary>
    /// Create Size Runs
    /// </summary>
    procedure CreateCountrySizeTranslations()
    var
        BETFNCountrySizeTranln: Record "BET FN Country Size Tranln";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '34', 'FR', '36', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '36', 'FR', '38', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '38', 'FR', '40', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '40', 'FR', '42', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '42', 'FR', '44', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '44', 'FR', '46', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '46', 'FR', '48', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '48', 'FR', '50', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '50', 'FR', '52', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '52', 'FR', '54', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '54', 'FR', '56', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '56', 'FR', '58', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '34', 'IT', '40', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '36', 'IT', '42', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '38', 'IT', '44', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '40', 'IT', '46', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '42', 'IT', '48', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '44', 'IT', '50', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '46', 'IT', '52', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '48', 'IT', '54', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '50', 'IT', '56', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '52', 'IT', '58', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '54', 'IT', '60', '');
        clear(BETFNCountrySizeTranln);
        BETFNDemoLibraryInventory.CreateCountrySizeTranlationsFNDemo(BETFNCountrySizeTranln, 'DG', '56', 'IT', '62', '');
    end;

    /// <summary>
    /// Create Colours
    /// </summary>
    procedure CreateColours()
    var
        BETFNColour: Record "BET FN Colour";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '000', 'ohne Farbangabe', 255, 255, 255);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '001', 'WEISS', 255, 255, 255);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '002', 'GELB', 255, 255, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '003', 'BEIGE', 253, 210, 147);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '004', 'LINDGRÜN', 200, 230, 175);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '005', 'ERBSE', 210, 242, 178);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '006', 'GRÜN', 0, 102, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '007', 'TURQUOISE', 122, 172, 172);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '008', 'ROSE', 255, 140, 198);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '009', 'ROT', 255, 0, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '010', 'WEINROT', 180, 22, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '011', 'BLEU', 217, 236, 255);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '012', 'BLAU', 0, 0, 255);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '013', 'MARINE', 0, 0, 76);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '014', 'CAKAO', 204, 121, 38);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '015', 'BRAUN', 153, 83, 13);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '016', 'PETROL', 0, 128, 128);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '017', 'GRAU', 140, 140, 127);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '018', 'ANTHRAZIT', 64, 64, 51);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '019', 'SCHWARZ', 0, 0, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '020', 'GOLD', 235, 228, 101);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '021', 'CHAMPAGNER', 201, 166, 126);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '022', 'BRONZE', 255, 159, 64);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '023', 'SCHILF', 115, 178, 115);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '024', 'HEU', 210, 242, 178);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '025', 'OLIV', 76, 54, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '026', 'CREME', 255, 251, 202);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '027', 'KUPFER', 204, 96, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '028', 'TEINT', 215, 191, 155);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '029', 'COGNAC', 191, 86, 51);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '030', 'LILA', 70, 13, 127);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '031', 'BAHAMA', 167, 131, 71);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '032', 'ACAPULCO', 112, 88, 44);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '033', 'ESPRESSO', 85, 79, 64);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '034', 'PLATIN', 128, 128, 128);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '035', 'GRAPHIT', 173, 168, 165);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '036', 'CANDY', 189, 142, 117);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '037', 'TERRA', 176, 57, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '038', 'ORANGE', 255, 128, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '039', 'FLIEDER', 185, 127, 242);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '040', 'PINK', 255, 140, 198);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '041', 'SAND', 242, 233, 204);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '042', 'MOCCA', 75, 51, 35);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '043', 'CASHMERE', 231, 222, 180);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '044', 'NAVY', 0, 0, 128);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '045', 'DARKBROWN', 128, 64, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '046', 'MERLOT', 128, 0, 64);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '047', 'FOREST', 0, 128, 0);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '048', 'FIGEROA', 64, 0, 128);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '049', 'TEAL', 64, 128, 128);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '050', 'MUSTARD', 216, 170, 31);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '100', 'stoned', 150, 200, 250);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '101', 'dark stoned', 100, 113, 140);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '102', 'bleached', 170, 200, 210);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '103', 'used', 100, 100, 250);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '104', 'original', 0, 0, 200);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '105', 'blue black', 50, 100, 150);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '106', 'black stoned', 32, 65, 98);
        clear(BETFNColour);
        BETFNDemoLibraryInventory.CreateColoursRGBFNDemo(BETFNColour, '111', 'SILBER', 217, 217, 204);
    end;

    /// <summary>
    /// Create Statistic Colour.
    /// </summary>
    /// <param name="BETFNStatisticColour"></param>
    procedure CreateStatisticColours()
    var
        BETFNStatisticColour: Record "BET FN Statistic Colour";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '--', 'ohne Farbe');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '00', 'weiß');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '10', 'gelb');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '15', 'orange');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '20', 'rot');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '30', 'lila');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '40', 'blau');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '50', 'grün');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '60', 'braun');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '70', 'grau');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '80', 'beige');
        clear(BETFNStatisticColour);
        BETFNDemoLibraryInventory.CreateStatisticColoursFNDemo(BETFNStatisticColour, '90', 'schwarz');
    end;

    /// <summary>
    /// Create brands
    /// </summary>
    /// <param name="BETFNBrand"></param>
    procedure CreateBrands()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
        PictureText: Text;
    begin
        clear(BETFNBrand);
        BETFNDemoLibraryInventory.CreateBrandsFNDemo(BETFNBrand, 'BE-FASHION', 'BE-Fashion');

        PictureText := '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';
        PictureText += 'W08ruIvf4nHZ4kAAAAAAAAA0GYvLVrZNhCARixn40U8zoLpVgAAAAAAAAC0mIlWALRCPd3qH/H4Kg0AAAAAAAAA2ubZRassLwZxOREdAE1bzsY3cSmnW9lKEAAAAAAAAIBWeclEK9sGArAzy9l4FarJiR+lAQAAAAAAAEBbvKRoNRQbALu0nI1v41EWe/+QBgAAAAAAAABtoGgFQGstZ+NRXP4pCQAAAAAAAAAO7VlFqywvzuJyJDYA9mU5G0/i8pskAAAAAAAAADik5060GooMgH1bzsbTYLIVAAAAAAAAAAekaAVAEurJVn9IAgAAAAAAAIBDULQCIBnL2XgUl0+SAAAAAAAAAGDfnly0yvLiLC5HIgPgwC7i8VUMAAAAAAAAAOzTcyZaDcUFwKEtZ+PbUJWtAAAAAAAAAGBvFK0ASM5yNp7H5Z+SAAAAAAAAAGBfFK0ASNJyNp7E5YskAAAAAAAAANiHJxWtsrw4i8uRuABomZEIAAAAAAAAANiHp060GooKgLaptxD8KAkAAAAAAAAAdu3nJ/5zZ6ICoKWu4vFWDAAk7HM8bsVAD/m6BwAAAACS8tSi1VBUALTRcjZeZXnxR/zlpTQASNRVPaURAAAAAABosUe3DszyYhCXE1EB0GITEQAAAAAAAACwSz894Z+xbSAArVZOtYrLR0kAAAAAAAAAsCtPKVoNxQRAAqYiAAAAAAAAAGBXTLQCoBOWs/FNXL5IAgAAAAAAAIBdeErR6lxMACRiKgIAAAAAAAAAduHnh34zywvTrABIyTQe78UAAAAAANApiz3/ebciBwDu8/Mjv69oBUAylrPxKsuLz/GXp9IAAAAAAOiG5Wx8JQUAoA0e2zpQ0QqA1NyIAAAAAAAAAICmPVa0GooIgMQoWgEAAAAAAADQuMeKVrZeAiApy9l4EZevkgAAAAAAAACgST8sWmV5YdtAAFI1FwEAAAAAAAAATXpoopWiFQCpmosAAAAAAAAAgCYpWgHQRQsRAAAAAAAAANAkRSsAOmc5G8+lAAAAAAAAAECTHipanYsHgIR9FgEAAAAAAAAATbm3aJXlxUA0ACTO9oEAAAAAAAAANOZHE61sGwhA6lYiAAAAAAAAAKApilYAdNVcBAAAAAAAAAA0RdEKgK66FQEAAAAAAAAATflR0WogGgBStpyNF1IAAAAAAAAAoCk/KlqdigaADvgqAgAAAAAAAACa8D9FqywvbBsIQFeYagUAAAAAAABAI+6baDUQCwAAAAAAAAAAwDc/3/P3TLSChmR5MZdCr92G+ycqLerfu13OxiYu7VaZ77kYcJ0mlWtWfF+4EgMAAAAAAEA7KVrBbil48Pah38zyolw+h6oQNC+P5Wy8EltjbkWA6zQJORYBAAAAAABAe923daAHPAD7dRqPy3h8iMd/ygk78RiJBaCX7wcAAAAAAAC01H1FK5MdAA6rvA5/yPJiFY+hOF5lJQIgJfG6b7osAAAAAABAS31XtMryYiASgNY4icef8dp8HQ/TBl9mJQIgMa73AAAAAAAALXV3otVAJACt8y4ec2UrgF4YigAAAAAAAKCd7hatbFUC0E6nQdkKoA9c5wEAAAAAAFrqbtHKgx2A9vq7bCUGgE7zgw8AAAAAAAAtZaIVQFpOs7yYiAGgswYiAAAAAAAAaCcTrQDSc2ULQYDOOhEBAAAAAABAO90tWp2LBKD1juJxJYYnWYgASE2WF6bMAgAAAAAAtNBPIgBIkqLVEyxn41spAAkytRAAAAAAAKCF/lu0yvJiKA6AZBzF6/ZIDACdZKIVAAAAAABAC5loBZCuoQgAOslEKwAAAAAAgBbaLloNxQGQlAsRPCzLi4EUgASZaAUAAAAAANBCJloBpOtIkehR8gFSZKIVAAAAAABAC5loBZC2gQgAXNsBAAAAAADYvZ9FAJC0YTzmYgDolBMRAPBa9fTbwQP/SLlVbVenKD76GWk5G/scRRfP+6ec18eh+1tVr+rjR27jNWDhK4YeXyuGP/itx+4dUj33nfNA0/dUXfosVV4fbx/6/XgNvfVVAY1fS1K97/rhZ62+fZ/l5ztvCgAAwOE/hB37JgYAd94bBqH6Jtx2SWL7m3bl7ynrVt4/Ic+7f+trqB4ybGw/cJjX6yq+P6/Ey57O9bvn+N1v0p9L61U53/1bn+45/2831wXlTBK6dtx3v9D7e4Q75/znu+d4/V6vkAXdPP+3r4fDer1bPHdf9fRr6JfwrWSx2vr1f++fXEvp8LkwvOez2dC1pJ/3W9tFqyOnBwAAtMJZMLEQoJfqb9xtvmk3rNdTyexc+X2x7W+Kbv/6/dbrUy6bUtbmG4ar+vDT3jzlHN8+v8PWehZ8f/aQfnT+b5/7pU93z30lLPZ8DRnU14vNMXCf8Gzbeb3dfq+vz/VNiWBen+sLRWtI4to42Pr8tLk++kGU5p1s5Xr+g9dj+zPTfz8rhapg4b6JFD6vbd9vHQdlzF3fb63q+62kClg/b70BAUDXeH8DAKC1tkpVm9WDgDRsl7Le3nlNNw8UNg8VFh4m9Pb8HgRliC76n3O/flDweevcd97T1HXkeOseYbMqZO7epkRwfs/7e3luz53jBzsn5mG/D7t/9Vq3+jPU5v5KAaLdn5nO77x+5fJl+74pKLS26fxa9+n6Wpeqtg/XE/dbT7aZaDXwWgLQQd7fgFQNg4lWAJ1TfxOvvMZfBN/A66r/eaBwp4RRvr/PPUjo3LmtDMFpfVxunfef6nP+xhY6PON6clFfR4ZBObOt7+/v63P849Y57n0ddnNNHGxdE89cFztjU7DYLq5/ufN5yb0Tu7ymbO63fGZzv/ViP3u9AAAAAHajfmC6+SaeiVX9dbeEUT5ImIdv3zC05WCa5/YwKEPwY9sPCcqfzr6pz/cb0bB1LTmu7xPK461EkvK2Pn6Pr2NZqJ4GpSto4po49Pmpl74rX9X3TpvPS4pXvOa6MojLlc9t7reatilaDb1GAHTQQASA6xcA+7b1jbxR8BOS3K98iHBZHx88oE3ivFaG4DWONuf8Vulqaksq1xPXk84oH9z+HqqHgJ+23tMVqeFpn50210RTf9m+d9oULDY/qFLeP82V1nnGvdZVUK7q6v1W+T2U60Peb5loBZA2Lf6HDUQAuH4BsC/1hJvyG3keEPBcd79hOA1KV206r0dBGYLmbJeuyoeGk3iuT8XSi+tJ+TlvEqoHf4rY3bWZZncdX/Py3L72fg73Xg8391hKEDxF+YMq78pDaZ1Hri1+6K0fyveOD/X91k39mWqv91ubotWx1wIgST6kP8z7GwAAO5flxShUD05tbUETtktXH0P1AMFPbe/3nC4/S26+Qe+8ZpfKr69yql3509hlGWMikk5eUwb1fcKlNHqlfMC7KQX8EQ7wABBaeD1UYKep6+t2aX1af2ZyjfX57b00en092Ov91qZodeY1AEjOV/tSP8pPwwCpcn8OkIAsL4ahGlXuvpNd+Xu7jM3Um2Abol2f04OgDMFhlA8I3tfF3Svlyk5dV8prylUwVaHvDvIAEFpyHVRgZ5fKr6n39X1U+UMq16Zc9e4ac1V/hnOvxV7vt2wdCJAuN4sP31wNpAAkzAdDgHbfa5YPCyahmlIA+/D31JtQjcXfTL5RuHJO081z/d/xa/JTXEfKGElfV8ofnpkGZWy+t3kA+E/v5fTgOjgItktlv777IRVbM/fiGlO+xufS4Af3W/+qrwU7ud/6qV5trQSQHj/d+LCBCAAAaFr94LScLKuQwSH8PfWm/BqsJ9/w+nO6zHHlnKZlzuvz/EIUSV5XyskKfwUlK37svXOcDl8Dj+Mxjb/8T6geditZsW+brZlXPjN1+jPcIihZ8bDyM/5qV/dbm6KVG36AtHwNilaPGYoASPwDo+0DAdp3bd48OLXlBYe2eXgwd8/w4vN5UOYXqklhHgDSRuXX5b/rKXakcV3ZlAt+lwZPfC8vz/FpPVkRunANnISqwG4bZtr0mUnhqlvXmqnPcLzgM9VN0/dbP8kWIEk3Rks/aiACIHG+0QrQIh6c0lLlT/D+VT/U4unnc/kTrX4CmlS828WDARq/rpSvzzwoF/B85dfMQnGajtxbldPalB9oGz+k0pF7rXgs3GvxQuXWomXpctjUf1DRCiBNExE8yg0zAACNqEtWvplHm72vHxwoYjx+Ppefp/8dPAQkLeWDAed4e68rm5KVnUN4qbIE8JeJK6R4/SvLwPW9lam/tN3mh1Su3VO516KXyu8B/FlPq3+1n5psbQGwF/9czsYrMTx60+WGC0jdQAQArbi3nAYlK9JQPjhY+SntR8/n95IgUeX3OZSt2ndd8eCPJn2o36sghevfMFTbBL6VBol5F6pJgkNRJHGtKT/fLtxr0aDfm7jfMtEKIC2fl7PxRAyP8mAB6IKBCAAOS8mKBJU/oTk3EcP5TGeVD5iuxdCa64qSFbtwqWxFAte/8r3oz2BCKOkqJ7D9WX8t0+57rZtgYh67ud961Q+xKFoBpONrPEZieJKhCAAAeI16ezGlDFJUPvD6oGz13fk8dT7TIZf1exSHNw9KVuzuPF+YYEcL76nKrQLLa987adAR/5+9O0Zv21gbho3ocm//KzBPrcI6KzCzAuutVZju2FlZgZkVRO7UhSpYH3kFoVbwSgXrj1rBK61A/0w0TBgd2aIoEDMA7vu6cCA7OQH0AAPMAA+e+ex6W+71JvW1JFmxK7Eq+NbJVjHRaiCGAMWLSVbDxWx8KRQbORQCAAC2tX90GvuTphej7SRbVZIm6awvprvJfm2ZVpKs2K14fp0LAwVd9+IsEvPq/sU0dO16awr28sz1tWio/W+VbCXRCqB8kqyeN+B7o/MFdITBPUC+/uRUJOiI31PiYF/bs6RJumyq+kK2a8uoksBJM96bRpBCrnurJCvP3ekqU7CXdc2Zut7QoHiuPbu/ZepAgLJdhGUgyepZVLMCusJLE4A8ptX9Q1bozDndx6+zw+88qCRN0m1xGpWJMDR+bYnX099FggbFaQRPhIHM1725MRI9YAr2Mq45x5WEdpr34bnJ7RKtAMp0HZZPi9k4VrK6EY5nkWgFAMBWUvWbDyJBx8QXBuc9rHwzrbwQpPs+p6RCmuknqHpJzrY+EgYyXPckWdFHkq3yXnN+Ewky+ficti/RCqAcMbnqa1j+vZiNYxWrqZA8uxMWH3h5MQYAwLZUC6CrYuWb3owxU9Lke4ednpgKQWMmlWlsyNhP7WOFSrL2p+Kz9nklyYp+kmyV55pzLhIU0PY36m+9CstQvAAadRWWWKVqmZY4WLlUuaoWOr5Al5g6EKBB6SHq2478OhdrP6/GHQ9dpnFJlx384H768J/1ISknlsIf9eSjni4lTd6m9vpUm+5Lu35p//rgO9eCuLQ1geZ9rGoV2vbSId5pP2EYVp87+KtdPPjzj64xm/zzuu/Xw4fne49Pw5jsMn3kOga7uOb1IclqvY9186C/tTJ3Njzaf1r/uzb3oZ4SEy5uQh9L8k8zJlV3nsk81d/63jVnl/2tH/Wvvtcn62u/K1YEP3jqvf0rbRZ26mchoJJE1aRjIcB1GgDY0qRF+xqr4S6r+wf/y9XiJft/mW/zf0pfL8aHi4O0rF4kxJ/b/uA3VsM47/IYtYVJk1epDa+SpP584B6O0VwT3onzDc6h4Vr7H6b2X/qL5ngPGzm8u71+tmQ/1xMHVteRVV+hKrS/sO39eph+fHi/7vJL/3fh956EYzjRJGngmteFdrTez1pdC72v2UH/6cF1ebh2TW5DP+pHpvH3CufMpdNgp2O4eM60LaH9omX9ra37Xin59mCtfa+38y72ud6m8dUP3zlLtIId8lAMGu+IvRUJXKcBgC36kqPC+5LxAV7st8z1XxrpI14+cb6skq7ieli16+VB3M/44mzU4UM4KXjfrlJbjufYpRc27RknpnYf23up01J+DPt47MXxzvoJ8SVLSS+RVslUqwTNeM7e9O2a8lSfaC1xenWvHlTdeBn4JfxuUwn27Pia97GFu36Vrotz/azs1+X5g3Pq4dipTVVy4vhpo+o2vMi0wH1a9beW1d8fuvXynVI69x9t32ttfLDWxuPS9ve1n9NHat893hKtAOiKiRAAALClUYH7dBaWc9MUlCe9tInLX8cmPVgcVn8nYpScePUxvaCdd+3YhN8rxr60B7rf0rky91K8E+3+JH3RHe8bx4Wdb/H8nzpatV9X4vGeZNyF6+rvpKp43VaJ5XnttqrWXgiuVWRY3bPbOiXOtPr+tD/wkmtebB+/tWR3b1d9rDRucm0s93oc+8DL1fgpXYvXx06lJ2S8TdfdQ0dzJ9edSQHnwMP+lorh27Xxh32u4drSxmT3k+oHUzZLtAKgCx2xeJN+LxIAAGzRlxwU1JeMLwvig5wTLwraJT1YnKZl9ZJqVJX74mBSdfMF7aiwtqziSDfb+83qWp2eR5QyvdJxJdFqV9fLJpNnV5Xv4nLpGrKT9ruK76ovOEz36za87F95H5OLJeSzA6XfR1bJVT5Iaf+1+Dwtx2tjp1FV7gcrH1L10BNHsD7pecxxhk1fr/UHfBCz+3a+/nFa7G99aMmvEadsHoXf5dF7Y0y0euNQA9ByEyEAAGBLpXyV+jX2ayVYdUOqohEfGB+nF7ijqqwpWOIL2mGXqlqlL2Y/aMs03NZjGzpI0yxNqrwvB+OLgDfOvVqvK4Ow+tzAplS+y9+O51V7XvavnFRr1TWhhmtevI+VWnHkanXOu891fuy0ugaX+GH9b2H/5qalrFWT/Wf9rbztPMZ8Gpc0dj8suK0/PEenj/2DV1U35qQGoL8DwMNKNSsAALY3yrz9+FX2yBfZ3bV6gZteXsWllISruC/DDoX6sIC2fNjFKRnZqJ3H6larL7bfZW4HU0ek1uvkrqxe9kkaKKstt+Vlf/T2R1UW4DlSYumXAnftorpPYNe/6s91OF7TpuljlUmB1+CTytStdV53dj021t8qs53fVH8nXQ1SW4/jmBKT3L/b39pzKAFocUfsTerYAgDAtv3JnC/EY2LGUJJVP8QvOMMyCj/+q7p/aZTb+1S5oyuGBbTluTO93208nYdXGXfjwJGorY8wqOp/+RenqfklLP9fOF9iYubUS7+i23Q8PrFN/1zIffsxx44UNSntGXu8l/4c26D+VW+vwfO1a/B1Qbv2PlUy5eWmO/rvxvPl1zju1t9qxxgqPScZpON2W+BuTh77S4lWALRZvLm9FQYAALY0zLjtVWKGaQd6Jj1IjOfeLwXsTpdeEhxqyxTQvm+qvMlWQ0ehNpMa/1sxSedTOD8GsfqZl32ta9elvuyP3qWqL7C1dA59KGR3Yr/ql9DmDiRYsXYNHlT3CRjF9BHSR1u8rM9ad7Wy67X+1sT0gO0bR8XjVt0nXJ0Vtntv0+xK/yDRCoA2DwA/iwQAAC+Qs/LHscSMfosv28Pq31XeLzYPu/CSIFWeyTXNwEhb5kHbjkk0h5na9jtHoBZvqnqSN+MLv1VFlqmwtr5tz1Pf8WthuzZydHihSSH7EZOUD1IfGR5egydp7FRCwmscd6hqVc69az3BSn+rA2OpVOHq56qs6lb/dc6+crgAaJv0IsD0KgB0xchXyHTUsgUPuXK1vW8eABLFBJ10D5hXeRKF4jZjMkHbz8eDjG3Z2JTH2vYytO1R+PE/TW87XlNUAXmxlyasxZdCE8kCnWzbMZHyOLSzebp3vi5gtz7GaaxUSmPbe0ZVf1WZbZylF+vw1Ngp9vvPCzhvv4R9maqatLU6ZqqJ/a2TlIRH99r7PH1QNa/K+JjkQ9yf9TYv0QqAtg3+3lT5XkIAwC58FAI6Kk6TMy18HweZtuvrV/5SQLKVRCttmd207fPQtuO9sOkXgaayyd//GXnx2ov2nfPe3cV7OXlMCtiHXySm8ozr75/TNMckpyr/87TYfkaOShaxAt6h/lYv2vtBIe191d/6635l6kAA2ibexJTCBwCgDm8zbPPMw0AeSlPPjTJt/kMHpg880JYp1KQn7YF7X9M0ga4N/bl3D6syprWR+MuzpcpAuasCfZJkxZbX4Dh2Osu8Gx+7MA17C8Vx2IH+lvaewWj9DxKtAGjT4G9aqfoBAEA9fcthpk1PRJ/HpCnovmba/GHLw5fjBcfUWcsG7Xpe3Vc4ovtisoBkl/618VKSrd552c8Wcl+zfjGdOi+8Bo/C6lvP21Ef+1sjYejtPeuqgP7WYPUHiVYAtIIkKwAAOuDKV5c8YRKW6wzbbXui1aDh7d2mBBrYxLTh7Q2FvHGfJAv0V+aqlF26l9OglJiX85w5U8mKmsTrb87kC4lW+ls009+6qcpIbv/r3inRCoDiB31hiQ8sJFkBAFAnFXAoTnp4OMmw6WHLQ9f0NKDnzlacLyRe+pG7KmVX7uU0K74ofp1p21cq0lDz+CmeT7mSL17vH506n/W3aK69504s/6u/JdEKgGKleeJjktU70QAAoGYHGbY5F3aekh4gN13V6nUaf7GZSyHgGW06vhAwfWA3eenHukmVpyrlytAh4BlyVeGJyTCqr1F3X+uyyltZyjm9W6YZZb29z8PqrIT+lkQrAIq0f3Q6Cav/rZr/MhkAAHYiPQCGTUwybHMo7BvTlnkuVa2658xLPx7081ZVVXJ5u390OnAkeEo6T3J92DwxlTo7ugbHe3KuxPYPrr877W+ZZpSHYmJlzip2f36kJtEKgNIGesM0VeAX0QAAoENUM2Fj6UVB0w8OVbTanEQrnDP9Ztorvnf/nmfu8w0dBTaQq/rOlYQJdmzUw3bV6f5WlbdSGeX2t2Jye877yZ/9LYlWABQhZvyHJX7h+UdlqkAAALrnRgh4pmnD25NotaH0YBeec87MRaFTRkLAD0wybnsg/GwgV0KIhAl23d9ahtWvPWtXne5vGXfxAzHRKldVKxWtAMgvVbCahh//X1g+iAgAAB2lmgnPNW14ez54gd26FoJO+NVUwPxI5qpWQ0eAH9k/On0TVu8zbPpC0jENyZV88T61L+rxVX+LJ/pbMQlvmmnzg/g/Eq0AyDKgC8txmiIwVrD6KCoAAAB/Sw+WG31JED+EEfknmQaUbS2FoPVispxpr9jENNN2VafkKbn6ehOhp6ExVM4pxYyl6nHrmsGGcrX1PxOWJVoB0Ij9o9ODlFw1D3/8v7D8VvliGgAA4EfmDW9vIOSwM77Kb7+JKWzYRDhPplWeiiqvRZ8nDDNs80o1KxqWK/nC9IH1ONbfYsP+1jLeY3Jse//odCDRCoAmbjij6n4O9ri8FxEAAICNzBve3kDIYWe8MGq365Q8A5s6z7FR1Sl5Qo7zQyVAGpWSdM560r70t+i7XOeLRCsAGunYTsMyCssg/PFfYfmUOrq3ogMAAPBdTVfAMeUQwOMmQsAznQsBJdk/On1T5ZlhQlsgh2mGbb5N7YztScykLfcYiVYANCuWclxLvIqdzn+H5WtYrkUHAADgH5pOtPJiAOC/3aquwHOFcybXiz9J05R0bnwzBRiZrsHzKs87p6Hob9/fqvJVJ6K9bX2Zqa1LtAIg+03wMizHqdrVKulKpSsAAMB46f7FVJPjIy9nYXfmQtBaUyFgS98ybFPSNN8zzLBN1azIKcf5Zzz1guMlMZM2jbMkWgFQjLWkq/hAIE4veCEqAABAzzVZ1eq1cAP8l6kQ0IJ7ODwlRwKIRCtyynH+DYV9a6YNZFvzHPfUV+IOQIlSSfbp/tFpHAAeh+WjqAAAUGN/cxJWE5EAoKH7zjysfhKJ1rmKHwYKA1uK7f5Lw9tUTYXvGTS8vQvVacjd99o/Oo3VgV93uJ11xbX+Fi+Q49x5o6IVAKV3hmOVq1H48V9VnnLbAAAAOTX60HD/6HQo5AB/mQsBbbmHJ6YO5HveuX7iPr5zb4V8K6rfsbVcSXoSrQBoy41yGZbD8OPPYbkSEQAAoCdUAgDIZyoEbCtV87kVCXJLs0Y0bS7yFG';
        PictureText += 'Ceob0Nhd31gsZdNL1BiVYAtEos9xqWODD8VTQAAABomCmZoD9uTWNDDZxDlOCNcx/X4E63t1YL/S0VrXipxj9Qk2gFQFs7XpOw+neluhUAAADNeS0E0BtzIaAGSyGgAMOGt3edKrpBVvHD/Qyb9WHG81wIATVoPKkyJlpdizsALe0kX6ZB4ploAAAA1MIX2E/YPzoVI+gH1Viow1IIcP2ErHysX7a5ENBGezp5ALRZ/DImLKPw4y+iAQAA8GJt/AL7VoyAHZgLATVQ1YcSDBvenkQrSrLseHtrO9cLWtlvN3UgAJ2wmI1PwuqTSAAAAPRO0w/nJVpBD2Sabgj3KOiCpRDgOozjQ5e9EgIAumIxG0/3j07jj7+LBgAtEqfAXQoDHeS8BrpqGJYTYYBOuxYCoEMGxoL0mMqCBVvMxq4XtJJEKwC61imTbAVA20x9LQ8ALxK/gn7f4PY+hHHnmziVvdBDZy2FAOiQt66h9Hys0KT3Qr6xCyGgrfcdUwcC0Dkx2SqsvooEAABAL+RIeDoUdug009gAbEmFGmBDrhW09r6zZ8AAQEdvqseVbHgAAIA+yPF8cyLs0Gkq1lGXpRAA5KOKvHsk7MKeAQMAHRa/ML4WBgAAgE5bZtjm2/2j02Ohh86aCwF1UNmH3EJ/5aDhTfr4GdiUPBVay9SBAHTWYjaOnTTTOQAAAHR77JerYv9k/+h04AgAAAV7IwRAocy8RmtJtAKg09ID919FAgAAoNNyVE94HZbz/aNTLzChe1RYAIDuMPMJUKuYaLUUBgC6bDEbT8LqSiQAAAA6K9fX0O/CMpdsBd2SsVIeAFC/pRA4LlCnV05gAHriOCx/CAMAAF22f3R6UJke5FGL2XguCp0Wj+/nTNteJVuNJGcAAABsNEZfigJt9UoIAOhJhy0+9P4WfvwgGgAAlCpVxTlIfxykJVr/+9Wf34nYs2L78K9WU83F6aFWyTHz1fhBxFo35jt/5Bg3KbbH/w37EKeuPwn7Y9oxAKCP9IEA6DyJVgD0SaxqJdEKAIBs9o9OB9V98tSq8tT6+rUINer92s+rccKXdJzi6ra6T8CKyzKuJWAVr4SPa+I5dBzOofPqPuFKhSsAoE/0fQDovFdueAD0RSxDun90ehZ+/CgaAADs0lplqtUyqP6Z2EP5Xqdj9n7tuMbVVXX/PG0eF9MdFCUmN30o5NyJ486P4Zy5TudK3LdL5wsAAAC026tYxjpzWW0AaNK0kmhFEvpAd6JAwX5WNQOgVf2KQVgN0xITq0zr113v0vIxHfuYSBOTaM7du7P7s4pUVVZ1uLfpXFk/X5bVffLVcrVIwAIAAIB2MHUg7JAX+GxoNR3Fupu1v5tXHrrWJr74CG0zfoHuxRcAAC8d8x1W94lVcf1WRHorHvvPcQnnRBzfmTIu33jvJk3Z97Hw8yUu7x9cT1Y/XqVnAtXaMwGac/kg/pFnMv1zJQQAAMD3rBKtrisPBAFyWU1H8dBquoMv8X/WHtjPq/svpW+EbmvTsPwmDEDhvJwFKFBKrlotr0WER8Z361PGxepKU+O3Rp1U7a5i/PCjIFOOlnHtX/24/rHc8uEiIaszXLMBAIDverU2KJRoBVC2vx7Yh+Vk/+h0GtYTD+y3EmMn0Qoomus7QDlC3/tNWB2HZVR5fsLm3qZxxyScQzH558T9vZE+1GWI90UlQYndWP9Y7v0j94u4iuffsvp7ishLbR8AAKA79oQAoJXig704NcVy/+j0WDieJz3g/CYSAAD8SEywSgkyy+q+0qwkK7Ydv31J47dJStxjtyZCQEYxAetjavd/hOX/QruP7X8allFYBkIEAADQXqtEq6VQALRSfGD/2/7R6dzD+mebCwFQsAshAMgrJsRU989LPlemCKS+8dsq4epQOHZnMRvH8Z6PayhJTNSNyVe/h+X/pcSrE9cCAACA9pFoBdAN8WtJyVbPcy4EAAA8FPrUB2G5rO4TYiRYsQvxvPpPOM/OjeF2KlZ/vhUGChUTrz6na8FNqnY1FBYAAIDymToQoDveVZKtNraYjZdhdS0SQKFuhACgeXFKp+q+8uk70aABH6r76lZDodjZmO9EJGiBmHwZq139kSpdHXu2AwAAUK5VotWlUAB0QnwhpFLT5uZCABRK/xygYXEKp+p+SidVrGhSPN/+SEl+1GwxG08qUzLTLrHS1W/VfRLmRMIVAABAeVaJVr6YB+iO9/FhnDBsZC4EAADEKZuq+ymcIJffJVvtTIyrKQRpm5iEGaewlXAFAABQGIlWAN10LAQbUTEGcH0C6LmUZPVRJCiAZKsdSFMIHooELbWecOU8BgAAKMCfiVaL2diLHIBuee0B/dPc/4CC+RACoAGpEqwkK0oi2Wo3Y795WH0SCVosJlz9J1wfzlW3AgAAyGtPCAA6y5eOm7kQAqBAEq0AdixVBvkiEhToJJyfB8JQr8VsPK0kW9F+H6r76lZDoQAAAMhjPdHKi2aAbvngK8eNLIUAKI2KewC7FfrJg7CaigSFipVrpsZzO+ljxXYv2YouXCP+UP0OAAAgDxWtALptKARPWgoBUJhbIQDYuWl1/6IaSvUuLMfCUL+UbPWzPhcdEKcanQoDAABAs9YTrXw1D9A9ppt4mvsf4LoE0CNpysD3IkELfEnV16jZYjaep/GyCv+03UfJVgAAAM1aT7S6EQ6AzhkKwZPc/wAA+uVECGiRiRDsxmI2XoYljpl/qVS3ot1ispVrBQAAQENUtALotoEQPGkpBEBh5kIAsBvpRfRbkaBFPhrX7dZiNo7Jl7G61Zlo0GKxAt5IGAAAAHZPRSuAbvMS6QnxK2ZRAADojZEQ0EKHQrD7cWFY4vXhX5WEK9rrZP/o9EAYAAAAduvV2s8qWgEAQH5zIQCoX6r00eUPEa6rf1ZrXVabV2+Nz4Ta+gFeTCp484x/f1D9d4WoQeHnxmstuBnpQ5xRqn43SosPmGiLeK04j8lW4Vz2UTUAAMCO/JVoFQdfYRAmIgD00UVY3gsDAECnHbd436+q+0Soefrzar1UobX+BOX9o9Ph2h9XP68SugaVxJvOS+1qEpdwPsSKYqtF0hule5vO3WOhAAAA2I1XD/4cH9y9ExYAAMhjMRvPRQGgXvtHp4OqPc874kcAscJUvB/ERCoVyPPei+ffOadWiVfD6j756qDyTK2r58N5WJ2vHffDdNx9rEOpPodzder+AQAAsBsPE62UFAYAgHxuhQBgJw4L3rc45d+fiRySbdtjLYHhH8csVcOKyTjDtKiA1L3jfvnI8Y7LoJJ8RTlOqr8r8gEAAFCjh4lW88oDAQAAyMVX5wC7MSpwn87CcqLiSLekZLm4xCSHVQWkeP7FZD9TDnb3eP8lVdCLy/p0k4P0j+PfSb6jCe/jtJepIhsAAAA1eiUEACDRGCjGUggA6lXgtIExwWqymI1d83sgJdIdxyUlXcWfY9KVZJvuHvNl6tPNN7w+DUQtu1VS3Mr6cWlzclxM+JRoBQAAULPHKlp9ERaAzjAFFUC7LIUAoHbDQvbjKiwjFaz6Kx370f7RaUzoOE6LhKt+nxNL/b8izJ/6Fx5UKlutS/9g622c3tK0tAAAAPV6mGhlYA/QLV7iALhuA/TdQQH78K26T7K6cThI58Fk/+g0VpuZhuWDqEDx7XZZPVKpLFWqG64tpSVPHlcbJJIBAACwuVcPB4xhcCgqAN3hhT1Au3gBD1C/Yebtny1m45HDwEMp4epw/+g0TiU4rVS3gja24/jcJS4xcbJK7TkuHwvZxQ+xGpfpagFo0IEQANB1e4/83ZWwAHSGRCuAFjGtB8BOvMu47StJVmxw/z+v7hMCPZODDrTndN3/V1h+LWS33IcAaNIbIQCg6x5LtPIVPUB3zIUAoDWuhQCgXmlKp1xuq/zVtGiJVBUnni+SraAbbXoZlkl1n3B1kXl3Ro4IAABAfR5LtJoLC0AnXCkND9AqrtkA9cv5NfVxmhoONpLOl2F1n6QHdKNdx4Sr2K5zVrd6G6cPdDQAAADq8Vii1VJYADphKgQArWK6V4D6DTNt92IxG+uP82wp2epQJKBzbXsSVp8y7oLrCgAAQE0kWgF0U/wCeioMAK2iHw7QHSdCwLYWs/E8rL6KBHSubU8ztm2JVgAAADXZe2TANxcWgNabmqYEoHVUtAKo30GGbV6Hvvi50PNCk8oUgtA54f5wHFZXGTb9XvQBaMhACCiQvhBQq73v/P210AC0VnwYPxEGgNaRaAVQvzcZtinJihdLH86ojAbddJxjo/tHpwdCD0AD3goBAF33vUSrpdAAtNZINSuA1rl17QbojKkQUBOJVtBBaUaJswybHoo+AADAy30v0WouNACtdGaakq28EQIgM9WsALohJs66plOLlIT9TSSgk3IkUqpoBUAj9o9OB6JAQeej9z9A7V595++XQgPQOjHJaiQMW/GwEchtLgQAnSDJirrFD2k+CMN/Sy9MGhnLpQpEUOc5dRnO4avw47sGNzsQeYBe3nPm4Z7T9GbjPWcp+hTC+x+gdt9LtPJgEKBdJFkBtNtSCAB24n3D25sLOc6pxsQXJn80tK2fhJsdiImUTSZavRdyABoyEAJ67FYIoPsenTpQmXuAVnXYPkmyAmg9/W+AblgKAXUKY71l5UE9dNV50xs0dQ4ADRkIAQUZNrw9z3mhB/Z+8M+uhAegWPFB+1kcsCxm46lwvJgHjUBWPnQA6IylELAD+glgDFAXU+cA9NN1w9sbCDkAXfbqB/8sDvTeCRFAMWJy1by6/+LxfDEb3whJbdzvgJx84ADQHfro7MKyMuUXdNWF9g1AQ/3Jtw1ubyDkFGTY8PY8F4AeeCrR6qMQATTqaq0TtkxLvB4vVTuB+oV29ZMoAAA19i302dmFpRBAZ8X7RpOJVsPq/iM+ANglScSUZJChfwd03CsXAdgdL/ChfPtHpwNRAAAAADJQ8QCAJsyrhpOf9o9OD3yIQm7hPHxTNVvNDeiJve/9g3DzmwsPAD0wEAIAAAAgAy+gAeiqAyGgp+fhXNih+/ae+OdXQgRAx70RAgAAACCDpitaDYQcoJfmGbYp0YoSDHvQvwMyeCrRyhc1AHSdAR8AAADQBwMhAOilZYZtDoWdAjR+HpoyE/pBohUAfTcQAgAAAAAAumgxGy8zbPbd/tGp2STI7X3D27sWcugHiVYA9N1ACAAAAAAA6LCLDNs8FHZy2T86zXH+ya2AnvhhotViNp4LEQAdZ+pAAAAAAAC6LEcCyFDYyUiiFbAzexv8O1fCBEAXpdLFr0UCAACAJ8aOAABtliMBREUrcspx/s2FHfphk0QrFwQAuko1KwCAbrsQAsDYEQAgS6LV60zTt9Fz6bx73ZN2BmSwSaKVCwIAXTUUAgAAgFZq8pmlilYAQKstZuPYd7rNsOmR6JPBcYZtXoV2diP00A8qWgHQZ75KBgCgNvtHpwNRgGY0/BLD2JFdcd8AoEnzDNv8YJxEhnH5+wybVrwGeuTJRKvFbLys8mQ4A8CueVgOAECdBkKAcYtjAAXfN5ZCDtBr55m2OxJ6GjTpWfsCMtjb8N+bCxUAXZK+angrEgAA1Mj0YuzCQAi+q6mPQyVa0ZX2vRRygF6bZ9ru8f7RqbESO5fe+3zsWfsCMtg00UqpOwC6ZigEAACdt2x4e5Ix2IV3QvBdTT2zfOvlIDsyEAIAmpJmMbrKsOnXYTl2BGjASabtXjQ8tTmQmYpWAPTVUAgAADpv2fD2JFpRq/2jU+OWchwKATvwvuP3RQDKM820XVWtaGLs9CHT5k0bCD2zUaLVYjaeCxUAHeMhOQAAdRsKAcYtjZpr37TV/tFpjuTcpcgD9F6uhJBY1Woi/OyoXxWT+KY9bFdAJnvP+HcvhAuAjnS6D9LADgCAbps3vL3XmV6c010jIfihJqfnOFSFgZoNM2xzKewA/ZZx+sDos4qt7EicMvBtpm1/S+0K6JHnJFrNhQuAjhgJAQAA+pqUbP/oNJ5LPhD5scsGtxWPhQpjtPp+4SUgAMlJxm1PJa+zg3HTx4y7oJoV9JBEKwD6yMNxAIAeWMzGc31NWmwiBE+6dExoo/2j00FYvWt4s1ciD0ASE0NuM207Vh06cQioqU8VK0r/nnEXbhez8dSRgP7ZONEq08NJANhFx/utSAAA9EbTLxDepi9q4SXjlolxy9MWs3GcOvBa+6aFcpxHl8IOwFofKmcVno+hT3XsSPDCMVN81zPPvBuSBqGn9p75718IGQAtZwAHANAvOV4sT4Sdbe0fnQ7D6otIFNvGtW9e2sbjdEnHPWgrAJQtd5/mNwnsvKA/tUqyyj3V+tTRgH56bqLVXMgAaHHnOz7MNJULAEC/zDNs822qSATPHbPEFwbnIlF0G9e+eamYZPW6B20FgIItZuNlWJ1l3o3fJVuxxZhpVJWRZHWW2hHQQxKtAOiTwwI63wAANCtXBY8vKWkGNlLQV9ltM8/UvodCzxbtfFDlqWZ1u5iNVbQC4KFJAfvwuyR2ntGXilP1/V7ImMl5Cz32rESrMBibCxkABo4AALRIzhfL81RVFX4oJe3MK0lWz5aSR24zbPpcMiXPbOfxfnCeqZ2rlAfAY/2oZZW/qlUUk9jPjZ34QT/qICyx3/+5kF1SzQp6bm+L/8+FsAHQwo54rGb1ViQAAPolPfy8zrT5+DJdshVPjVUmYfVHJcnqJc4zte9pqlAEm4gVGN5l2vZc+AH4jtgXvS1gPz6E5VLVUB6Mld6k8dL/ZuxHPRTby7GjA/22TaKVr18AaCMdXwCA/ppn3HZ8GLxU+YaH4kuksCzDj19Eo7VtPLbvS+2bJ9p6fEE4DT9+zLgbnukD8Kj0YcpJIbsTP5T+I1W3Gjg6ve9DjeJYusDx0kloNzeOEPTbNolWc2EDoGUd8mFYvRcJAIDeyv2COVa++d/0JS7GJzHBal7dV7FSdbe+Nn6bsX3HynU+7uGx9h6T8GJ7z5lk9c3LQAB+JNwn4jjlqqBdWlW3mqgO3Lu+U0xQP04fpPxelVf19yq1F6Dnnp1oFS4ecf7TW6EDoEWmQgAA0GvzQvbjS3xgnKa1pkfiF/lrLwxigpUPQWqUkkhyJlTGF0C/xQQ61a1Ibb6kaW6mjggAGxgVtj+xfxUrGcXxk+mau993OkgVQON46beq3A9SRo4WEL3a8v8XH1x8FD4AWtBBP658JQ4A0GsxCSP0C79V919G5xb7pv8J+3Md1pOwnKs00tmxyDCsYlJdXL8TkZ2bVvmfV8YEuli97qy6n1Lk0mHpXbs/TO2+lGfn1+E8NG0gAJuMmWIFqV+r8qZpe53uqx/D/l2kPp8xVDf6TYPUbxq1ZLz0q/49sLJtotW8kmgFQPkd9VhWeCISAABU9x+NfShof2LCVZwK4ST0W+O+nXsZ3uqxR6xitL6oWNWw0H7mKYGxhA9tVi8D4xQ8J5WXgV1u+4PqPpkyLvFFYWnT20wcJQCe0Z+apI8FSu3Lvk/L7+lDmnnqZy0dvdb0nQ7X+k1t+kD+wpSBwLqXJFoBQOmmVXkPOQEAyGAxG8fpJk4K7B+uf6Ed/xy/0p7HJSaOOHLlSAkV68tBWqtWVY5JdZ/AWIp3aX9+TxUYzlPb9iV8O68Bw7B6k9r+MK1LfuZwW+WdUhOAdooJMMuq/OfqH9LyW0q2j2OnS32tovpO6x+iDFs8brpN7QLgL1slWsXM4PRFlgdJAJTaiT+syqpYAABAftOwfC58H1dfaX9JiVfxpcFlWparxVfbtY0b4kP/N2t/NXzk50FlOvJWSAmVk0KP16ptV2tJlat2faldZ70OrJKnqurvRKoqrVd/buNHXMcqqQGwRX/qJiUXz1t0/4t9v49pWfW1rtb7WcZROx9Pra/j+KkrOQQxyWqoTwU89OoF/995JdEKgDI797EjPxUJAAAeiBWtPrdsn9+m5cODPu/qx/gCYf2h7+WDP/fNIC2PiQ/+PcvqvklVVlWr7/kr8epBu47Jlcu1v547pFtbT5p6LP5ddh0TD50CAGwjVoQK/ZLjlvSpvuddWjYdR+lzfd/Dj1MGVX8+RDlWIQ14zEsSrWLZ4c9CCECB4j3KlIEAAPxDqtB9VqUvnTviYeLQe0eanrfzkqtabeLtg33XptnGSAgAqKFPFX/8vaO/onEUT/kkcR34nr0X3GDn1X25PAAoRhj8TStfqQMA8H0TIYDOGwkBPfY1PbsHgBdJSSafRIIekmQF/NDeC///50IIQCn2j05HVbeqEwAAULNY1SqszkQCOt3O52H1TSTooTgN0kQYAKixXzWtJFvRL5KsgCe9NNFqLoQAlCAlWf0uEgAAbOC4UqWbdojn6Vdh2MpIO6eH14vRYja+EQoA6rSWbKVvRdf7Uv8jyQrYhIpWALSeJCsAAJ4jvYSeiAQtcBIWSRPbt/NDkaBHjsN5fykMAOyobzUNq2El2Ypuuo7ndzjP5T4AG3lRolV6YHEhjADkIskKAIBtLGbjmMDimQYluw7n6UQYXtTO52H1q0jQA6a4AaCJvlVM6B1U91PVQlfE5wIHEtaB59ir4b8hsxOALCRZAQDwQrE/6YtsSj4/eaGUrHYmEnSYJCsAmuxb3YTloJLMTjf8Es7noamXgeeSaAVAK+0fnU4rSVYAALzAYjZeVpJZKNPXVI2Jetp6bOcqL9BFkqwAyNW/moTVz9X9lGvQNrGK1b9TpWuAZ3txolV6KOlBBQCN2D86fROWefjxo2gAAPBSi9k4fkD2SSQoyFU4L4+FoXbDyjNMuiNWY5RkBUDusdQ8LINKdSva1YdaVbEyVSCwtb2a/jsGdADs3P7R6TCslmF5LxoAANQlvag2tRgliA/+D4VhJ+18Nc2Ntk7bxcohQ0lWABTUz5qE1b/C8k00KFgcBwxUsQLqUFei1VwoAdiVVMUqdn7/CMtrEQEAoG5pajEJGOQ2TNXj2W1b/yoStFS8Tx2owABAgX2sZVjiBwNxOsELEaGw/tO/4jggfnwhHEAdakm0SgM7c/ACULv9o9M4OIv3mc+iAQDALqUEjF9Egkw+SZ5orK3HqRn/p7qvIAZtEJ+9/48XhAC0oJ8VpxMcVhKuyC8mWP079Z+WwgHUaa/G/9a5cAJQlzhNYFjm4cf/hOWtiAAA0IQ0jcCnSgIGzfpkGrDG23p8ljmoTHFD2eK96NfqvoqV5+8AtKmvJeGKXNYrWPmQBdiJVzX+t6aVaiMAvND+0elBWMWviz+KBgAAOcSEl9AvjQ9kp2F5JyLsUEyiOIwvooQiS1uPlYEO44c+qb37yIeSxJeExypYAdDy/lbs58aPqgfV/XP/UVheiww1i9U/40dTU30noAm1JVrFjNBwk4wXMQ8kAHi2NEVgHGi9Fw0AAHJLX74ehH7qJKy/iAg7cBUWX1mX0d7nYTUI7X0U1rHNe75JLjH5Mr4kPPGSEICO9beWYXWcxlfxXUDsd3kXwEv7TbHi59SHK0DTXtX834sXM1WtANjI2lcscWDlQTYAAMVZzMaT0G+dVvcvvj+ICDX5GpaJRIri2nts69OUcBXHqira0ZQ4pdLUFKIA9KC/Ffu/qz7XoPo76Uq/i03Fqb9jTsK58RSQS92JVvHGKNEKgO9KUwMepsXgCQCA4qWvr1fTi00qX16zvZhMMfHFdfFtflrdv/xbTW0fx6+muKFusapdPNfO030GAPo4zvqzkmNKuhqmfpcPXFi3qlwVl7nkKqAEtSZamT4QgIfWBkirxT0CAIBWSskxw9THnVSSL9icBKt2tvk4reMojW1XHwxp97xErMAQrwOSqwDgn/2ueF+cpqVKH7nEfldc+2C7n+OnVWKVqdaB4rzawX8zZh7/JrQA/ZNeOA3S4OcgrT2ABgCgU9JLgFHo/76p/k688NU1D8WPEePLgRMJFZ1o96uv6Fcv/laLCnf8SHxJOK/uXxLOhQMANu57zdM9tErjroO1/lf82XuHbo2bLtPxvtRnAtp';
        PictureText += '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';
        BETFNDemoLibraryInventory.SetBrandPictureFromTextFNDemo(BETFNBrand, PictureText);
    end;

    /// <summary>
    /// Create seasons
    /// </summary>
    /// <param name="BETFNBrand"></param>
    procedure CreateSeasons()
    var
        BETFNSeason: Record "BET FN Season";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNSeason);
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '19/0', 'Gesamtjahr 2019', 20190101D, 20191231D, 0, '');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '19/1', 'Frühjahr Sommer 2019', 20190301D, 20190930D, 1, '');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '19/2', 'Herbst Winter 2019/2020', 20191001D, 20200229D, 2, '');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '20/0', 'Gesamtjahr 2020', 20200101D, 20201231D, 0, '19/0');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '20/1', 'Frühjahr Sommer 2020', 20200301D, 20200930D, 1, '19/1');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '20/2', 'Herbst Winter 2020/2021', 20201001D, 20210228D, 2, '19/2');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '21/0', 'Gesamtjahr 2021', 20210101D, 20211231D, 0, '20/0');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '21/1', 'Frühjahr Sommer 2021', 20210301D, 20210930D, 1, '20/1');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '21/2', 'Herbst Winter 2021/2022', 20211001D, 20220228D, 2, '20/2');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '22/0', 'Gesamtjahr 2022', 20220101D, 20221231D, 0, '21/0');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '22/1', 'Frühjahr Sommer 2022', 20220301D, 20220930D, 1, '21/1');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '22/2', 'Herbst Winter 2022/2023', 20221001D, 20230228D, 2, '21/2');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '23/0', 'Gesamtjahr 2023', 20230101D, 20231231D, 0, '22/0');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '23/1', 'Frühjahr Sommer 2023', 20230301D, 20230930D, 1, '22/1');
        BETFNDemoLibraryInventory.CreateSeasonsFNDemo(BETFNSeason, '23/2', 'Herbst Winter 2023/2024', 20231001D, 20240229D, 2, '22/2');

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Current Sales Season" := '22/1';
        BETFNFashionSetup."Current Season Of Evaluation" := '21/0';
        BETFNFashionSetup."Current Purchase Season" := '22/2';
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Division
    /// </summary>
    procedure CreateDivisions()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNDivision: Record "BET FN Division";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Division used" := true;
        BETFNFashionSetup.Modify();

        clear(BETFNDivision);
        BETFNDemoLibraryInventory.CreateDivisionsFNDemo(BETFNDivision, '1', 'Bekleidung');
        clear(BETFNDivision);
        BETFNDemoLibraryInventory.CreateDivisionsFNDemo(BETFNDivision, '2', 'Schuhe');
        clear(BETFNDivision);
        BETFNDemoLibraryInventory.CreateDivisionsFNDemo(BETFNDivision, '3', 'Accesoires');
        clear(BETFNDivision);
        BETFNDemoLibraryInventory.CreateDivisionsFNDemo(BETFNDivision, '4', 'Hartwaren');
        clear(BETFNDivision);
        BETFNDemoLibraryInventory.CreateDivisionsFNDemo(BETFNDivision, '6', 'Sortimente');
        clear(BETFNDivision);
        BETFNDemoLibraryInventory.CreateDivisionsFNDemo(BETFNDivision, '9', 'Zutaten');
    end;

    /// <summary>
    /// Create Main Waregroup
    /// </summary>
    /// <param name="BETFNMainWaregroup"></param>
    procedure CreateMainWaregroups()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Main Waregroups used" := true;
        BETFNFashionSetup.Modify();

        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '10', '1', 'DOB Großkonfektion');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '14', '1', 'DOB Blusen/Strick');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '15', '1', 'DOB Wäsche');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '16', '1', 'DOB Sport');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '17', '1', 'DOB Jeans');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '18', '3', 'DOB Kleinteile');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '19', '2', 'D Schuhe');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '20', '1', 'HAKA Hose');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '21', '1', 'HAKA Anzug');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '22', '1', 'HAKA Sakko/Mantel');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '23', '1', 'HAKA Hemd');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '24', '1', 'HAKA Strick');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '25', '1', 'HAKA Wäsche');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '26', '1', 'HAKA Sport');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '27', '1', 'HAKA Jeans');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '28', '3', 'HAKA Kleinteile');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '29', '2', 'H Schuhe');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '33', '3', 'Damen Socken');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '34', '3', 'Herren Socken');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '40', '4', 'Hartwaren');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '60', '6', 'Sortimente');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '90', '9', 'Knöpfe');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '91', '9', 'Labels');
        clear(BETFNMainWaregroup);
        BETFNDemoLibraryInventory.CreateMainWaregroupsFNDemo(BETFNMainWaregroup, '92', '9', 'Hangtags');
    end;

    /// <summary>
    /// Create item category
    /// </summary>
    procedure CreateItemCategories()
    var
        ItemCategory: Record "Item Category";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '101', 'Rock', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '102', 'Bluse', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '10', '103', 'Hose', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '17', '104', 'Jeanshose', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '16', '105', 'Shorts, Bermuda, Capri', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '14', '106', 'Pullover', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '14', '107', 'Sweatshirt', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '14', '108', 'Shirt', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '14', '109', 'Top, Longtop', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '2', '19', '125', 'Damen Schuhe', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '3', '33', '126', 'Damen Socken', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '3', '34', '220', 'Herren Socken', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '3', '28', '230', 'Krawatte', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '3', '28', '235', 'Einstecktuch', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '4', '40', '500', 'Pflegemittel', 'HANDEL', '1', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '2', '29', '201', 'Herren Schuhe', 'HANDEL', '2', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '23', '202', 'Oberhemd', 'HANDEL', '2', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '20', '203', 'Hose', 'HANDEL', '2', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '27', '204', 'Jeanshose', 'HANDEL', '2', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '22', '205', 'Jacke', 'HANDEL', '2', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '24', '206', 'H.-Pullover', 'HANDEL', '2', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '24', '207', 'H.-Sweatshirt', 'HANDEL', '2', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '1', '24', '208', 'Shirt', 'HANDEL', '2', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '9', '90', '910', 'Metallknöpfe', 'ROHMAT', '3', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '9', '90', '911', 'Plastikknöpfe', 'ROHMAT', '3', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '9', '91', '915', 'Sizelabel', 'ROHMAT', '3', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '9', '91', '916', 'Carelabel', 'ROHMAT', '3', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '9', '92', '918', 'normales Hangtag', 'ROHMAT', '3', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '9', '92', '919', 'Infotag', 'ROHMAT', '3', 'INLAND');
        clear(ItemCategory);
        BETFNDemoLibraryInventory.CreateItemCategoriesFNDemo(ItemCategory, '6', '60', '600', 'Verkaufssortimente', 'SONST', '1', 'INLAND');
    end;

    /// <summary>
    /// Create price class ranges
    /// </summary>
    procedure CreatePriceClassRanges()
    var
        BETFNPriceClassification: Record "BET FN Price Classification";
        BETFNPriceClassRngs: Record "BET FN Price Class Rngs";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNPriceClassification);
        BETFNDemoLibraryInventory.CreatePriceClassificationFNDemo(BETFNPriceClassification, '1', '0-50');
        clear(BETFNPriceClassification);
        BETFNDemoLibraryInventory.CreatePriceClassificationFNDemo(BETFNPriceClassification, '2', '0-200');
        clear(BETFNPriceClassification);
        BETFNDemoLibraryInventory.CreatePriceClassificationFNDemo(BETFNPriceClassification, '3', '0-300');
        clear(BETFNPriceClassification);
        BETFNDemoLibraryInventory.CreatePriceClassificationFNDemo(BETFNPriceClassification, '4', '0-600');
        clear(BETFNPriceClassification);
        BETFNDemoLibraryInventory.CreatePriceClassificationFNDemo(BETFNPriceClassification, '5', '0-1500');

        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '1', 1, 0.00, 20.00, 0);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '1', 2, 20.01, 40.00, 1);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '1', 3, 40.01, 50.00, 2);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '2', 1, 0.00, 50.00, 0);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '2', 2, 50.01, 100.00, 1);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '2', 3, 100.01, 150.00, 2);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '2', 4, 150.01, 200.00, 3);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 1, 0.00, 40.00, 0);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 2, 40.01, 80.00, 1);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 3, 80.01, 120.00, 1);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 4, 120.01, 160.00, 2);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '3', 5, 160.01, 300.00, 3);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 1, 0.00, 100.00, 0);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 2, 100.01, 200.00, 1);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 3, 200.01, 300.00, 1);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 4, 300.01, 350.00, 2);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 5, 350.01, 400.00, 2);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '4', 6, 400.01, 600.00, 3);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '5', 1, 0.00, 300.00, 0);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '5', 2, 300.01, 600.00, 1);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '5', 3, 600.01, 900.00, 2);
        clear(BETFNPriceClassRngs);
        BETFNDemoLibraryInventory.CreatePriceClassRangesFNDemo(BETFNPriceClassRngs, '5', 4, 900.01, 1500.00, 3);
    end;

    /// <summary>
    /// Create rounded prices
    /// </summary>
    procedure CreateRoundedPrices()
    var
        BETFNRoundedPricesHeader: Record "BET FN Rounded Prices Header";
        BETFNRoundedPricesLine: Record "BET FN Rounded Prices Line";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNRoundedPricesHeader);
        BETFNDemoLibraryInventory.CreateRoundedPricesHeaderFNDemo(BETFNRoundedPricesHeader, 'EUR', 'Euro', 20190101D, '');
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 10000, 6.00, 5.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 20000, 7.00, 6.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 30000, 8.00, 7.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 40000, 9.00, 8.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 50000, 10.00, 9.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 60000, 11.00, 10.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 70000, 12.00, 11.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 80000, 13.00, 12.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 90000, 15.00, 14.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 100000, 16.00, 15.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 110000, 18.00, 17.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 120000, 19.00, 18.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 130000, 20.00, 19.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 140000, 23.00, 22.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 150000, 25.00, 24.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 160000, 26.00, 25.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 170000, 28.00, 27.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 180000, 30.00, 29.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 190000, 32.00, 31.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 200000, 33.00, 32.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 210000, 35.00, 34.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 220000, 38.00, 37.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 230000, 40.00, 39.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 240000, 42.00, 41.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 250000, 43.00, 42.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 260000, 45.00, 44.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 270000, 49.00, 48.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 280000, 50.00, 49.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 290000, 53.00, 52.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 300000, 55.00, 54.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 310000, 56.00, 55.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 320000, 60.00, 59.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 330000, 65.00, 64.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 340000, 69.00, 68.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 350000, 70.00, 69.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 360000, 75.00, 74.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 370000, 80.00, 79.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 380000, 85.00, 84.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 390000, 90.00, 89.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 400000, 95.00, 94.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 410000, 100.00, 99.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 420000, 110.00, 109.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 430000, 120.00, 119.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 440000, 130.00, 129.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 450000, 140.00, 139.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 460000, 150.00, 149.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 470000, 160.00, 159.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 480000, 170.00, 169.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 490000, 180.00, 179.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 500000, 190.00, 189.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 510000, 200.00, 199.90);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 520000, 225.00, 224.50);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 530000, 250.00, 249.50);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 540000, 275.00, 274.50);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 550000, 300.00, 299.00);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 560000, 350.00, 349.00);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 570000, 400.00, 399.00);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 580000, 450.00, 449.00);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'EUR', 590000, 500.00, 499.00);
        clear(BETFNRoundedPricesLine);

        clear(BETFNRoundedPricesHeader);
        BETFNDemoLibraryInventory.CreateRoundedPricesHeaderFNDemo(BETFNRoundedPricesHeader, 'CHF', 'Schweizer Franken', 20190101D, 'CHF');
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 10000, 6.00, 5.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 20000, 7.00, 6.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 30000, 8.00, 7.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 40000, 9.00, 8.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 50000, 10.00, 9.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 60000, 11.00, 10.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 70000, 12.00, 11.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 80000, 13.00, 12.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 90000, 15.00, 14.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 100000, 16.00, 15.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 110000, 18.00, 17.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 120000, 19.00, 18.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 130000, 20.00, 19.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 140000, 23.00, 22.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 150000, 25.00, 24.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 160000, 26.00, 25.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 170000, 28.00, 27.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 180000, 30.00, 29.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 190000, 32.00, 31.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 200000, 33.00, 32.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 210000, 35.00, 34.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 220000, 38.00, 37.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 230000, 40.00, 39.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 240000, 42.00, 41.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 250000, 43.00, 42.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 260000, 45.00, 44.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 270000, 49.00, 48.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 280000, 50.00, 49.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 290000, 53.00, 52.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 300000, 55.00, 54.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 310000, 56.00, 55.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 320000, 60.00, 59.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 330000, 65.00, 64.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 340000, 69.00, 68.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 350000, 70.00, 69.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 360000, 75.00, 74.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 370000, 80.00, 79.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 380000, 85.00, 84.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 390000, 90.00, 89.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 400000, 95.00, 94.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 410000, 100.00, 99.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 420000, 110.00, 109.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 430000, 120.00, 119.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 440000, 130.00, 129.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 450000, 140.00, 139.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 460000, 150.00, 149.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 470000, 160.00, 159.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 480000, 170.00, 169.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 490000, 180.00, 179.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 500000, 190.00, 189.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 510000, 200.00, 199.95);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 520000, 225.00, 224.50);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 530000, 250.00, 249.50);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 540000, 275.00, 274.50);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 550000, 300.00, 299.00);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 560000, 350.00, 349.00);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 570000, 400.00, 399.00);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 580000, 450.00, 449.00);
        clear(BETFNRoundedPricesLine);
        BETFNDemoLibraryInventory.CreateRoundedPricesLineFNDemo(BETFNRoundedPricesLine, 'CHF', 590000, 500.00, 499.00);
    end;

    /// <summary>
    /// Create sales bonus
    /// </summary>
    procedure CreateSalesBonus()
    var
        BETFNSalesBonus: Record "BET FN Sales Bonus";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNSalesBonus);
        BETFNDemoLibraryInventory.CreateSalesBonusFNDemo(BETFNSalesBonus, 'AMT1', 'Betrag = 1,00', 1.00, 0);
        clear(BETFNSalesBonus);
        BETFNDemoLibraryInventory.CreateSalesBonusFNDemo(BETFNSalesBonus, 'AMT2', 'Betrag = 2,00', 2.00, 0);
        clear(BETFNSalesBonus);
        BETFNDemoLibraryInventory.CreateSalesBonusFNDemo(BETFNSalesBonus, 'AMT3', 'Betrag = 3,00', 3.00, 0);
        clear(BETFNSalesBonus);
        BETFNDemoLibraryInventory.CreateSalesBonusFNDemo(BETFNSalesBonus, 'PCTG1', 'Prozent = 1,00', 1.00, 1);
        clear(BETFNSalesBonus);
        BETFNDemoLibraryInventory.CreateSalesBonusFNDemo(BETFNSalesBonus, 'PCTG2', 'Prozent = 1,50', 1.50, 1);
        clear(BETFNSalesBonus);
        BETFNDemoLibraryInventory.CreateSalesBonusFNDemo(BETFNSalesBonus, 'PCTG3', 'Prozent = 2,00', 2.00, 1);
        clear(BETFNSalesBonus);
        BETFNDemoLibraryInventory.CreateSalesBonusFNDemo(BETFNSalesBonus, 'PCTG4', 'Prozent = 2,75', 2.75, 1);
    end;

    /// <summary>
    /// Create label types
    /// </summary>
    procedure CreateLabelType()
    var
        BETFNLabelType: Record "BET FN Label Type";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        clear(BETFNLabelType);
        BETFNDemoLibraryInventory.CreateLabelTypeFNDemo(BETFNLabelType, 'HG', 'Hänge groß', 0, 0.00);
        clear(BETFNLabelType);
        BETFNDemoLibraryInventory.CreateLabelTypeFNDemo(BETFNLabelType, 'HK', 'Hänge klein', 0, 0.00);
        clear(BETFNLabelType);
        BETFNDemoLibraryInventory.CreateLabelTypeFNDemo(BETFNLabelType, 'KK', 'Klebe klein', 0, 0.00);
    end;

    /// <summary>
    /// Create fashion dimensions
    /// </summary>
    procedure CreateFashionDimensions()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNFashionDimensions: Record "BET FN Fashion Dimensions";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
    begin
        if BETFNFashionSetup.Get() then begin
            BETFNFashionSetup.FDim1 := 'KF';
            BETFNFashionSetup.FDim2 := 'AL';
            BETFNFashionSetup.FDim3 := 'PF';
            BETFNFashionSetup.FDim4 := 'HF';
            BETFNFashionSetup.FDim5 := 'AS';
            BETFNFashionSetup.FDim6 := 'SO';
            BETFNFashionSetup.FDim7 := 'FU';
            BETFNFashionSetup.Modify();
        end;

        clear(BETFNFashionDimensions);
        BETFNDemoLibraryInventory.CreateFashionDimensionsFNDemo(BETFNFashionDimensions, 'KF', 'Kragenform', 'Kragenform Code', 'Kragenform Filter');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(1, 'BD', 'Button Down');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(1, 'KENT', 'Kent');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(1, 'RV', 'Reverskragen');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(1, 'STEH', 'Stehkragen');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(1, 'VN', 'V-Neck');

        clear(BETFNFashionDimensions);
        BETFNDemoLibraryInventory.CreateFashionDimensionsFNDemo(BETFNFashionDimensions, 'AL', 'Armlänge', 'Armlänge Code', 'Armlänge Filter');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(2, 'HA', 'Halbarm');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(2, 'KA', 'Kurzarm');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(2, 'LA', 'Langarm');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(2, 'OA', 'Ohne Arm');

        clear(BETFNFashionDimensions);
        BETFNDemoLibraryInventory.CreateFashionDimensionsFNDemo(BETFNFashionDimensions, 'PF', 'Passform', 'Passform Code', 'Passform Filter');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(3, 'COMFORT', 'Comfort Fit');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(3, 'LOOSE', 'Loose Fit');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(3, 'MODERN', 'Modern Fit');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(3, 'REGULAR', 'Regular Fit');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(3, 'SLIM', 'Slim Fit');

        clear(BETFNFashionDimensions);
        BETFNDemoLibraryInventory.CreateFashionDimensionsFNDemo(BETFNFashionDimensions, 'HF', 'Hosenform', 'Hosenform Code', 'Hosenform Filter');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(4, '10', 'Regular Fit');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(4, '11', 'Straight Fit');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(4, '12', 'Slim Fit');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(4, '13', 'Bootcut');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(4, '21', 'High Waist');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(4, '22', 'Low Waist');

        clear(BETFNFashionDimensions);
        BETFNDemoLibraryInventory.CreateFashionDimensionsFNDemo(BETFNFashionDimensions, 'AS', 'Absatzhöhe', 'Absatzhöhe Code', 'Absatzhöhe Filter');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(5, '2 CM', '2 CM');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(5, '3 CM', '3 CM');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(5, '4 CM', '4 CM');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(5, '5 CM', '5 CM');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(5, '6 CM', '6 CM');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(5, '7 CM', '7 CM');

        clear(BETFNFashionDimensions);
        BETFNDemoLibraryInventory.CreateFashionDimensionsFNDemo(BETFNFashionDimensions, 'SO', 'Sohle', 'Sohle Code', 'Sohle Filter');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(6, '01', 'Ledersohle');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(6, '02', 'Kunstledersohle');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(6, '03', 'Gummisohle');

        clear(BETFNFashionDimensions);
        BETFNDemoLibraryInventory.CreateFashionDimensionsFNDemo(BETFNFashionDimensions, 'FU', 'Futter', 'Futter Code', 'Futter Filter');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(7, '01', 'Wildleder');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(7, '02', 'Rindsleder');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(7, '03', 'Textil, atmungsaktiv');
        BETFNDemoLibraryInventory.CreateFashionDimensionFNDemo(7, '04', 'Jersey');
    end;

    /// <summary>
    /// Create branch rankings
    /// </summary>
    local procedure CreateBranchRankings()
    var
        BranchRanking: Record "BET FN Branch Ranking";
        BranchRankingLines: Record "BET FN Branch Ranking Lines";
    begin
        // 1. Branch Ranking    
        BETFNDemoLibraryInventory.CreateBranchRanking(BranchRanking, '122', 'Röcke', 'HS'); // cant find Purchaser AH  
        clear(BranchRanking);
        BETFNDemoLibraryInventory.CreateBranchRanking(BranchRanking, '123', 'Hosen indiv. Verteiler', 'JH');

        // 2. Branch Ranking Lines
        BETFNDemoLibraryInventory.CreateBranchRankingLines(BranchRankingLines, '122', '101', 3.00, 20181012D, 3);
        clear(BranchRankingLines);
        BETFNDemoLibraryInventory.CreateBranchRankingLines(BranchRankingLines, '122', '102', 4.00, 20181012D, 1);
        clear(BranchRankingLines);
        BETFNDemoLibraryInventory.CreateBranchRankingLines(BranchRankingLines, '122', '103', 3.00, 20181012D, 2);

        clear(BranchRankingLines);
        BETFNDemoLibraryInventory.CreateBranchRankingLines(BranchRankingLines, '123', '101', 3.00, 20151215D, 3);
        clear(BranchRankingLines);
        BETFNDemoLibraryInventory.CreateBranchRankingLines(BranchRankingLines, '123', '102', 4.00, 20151215D, 1);
        clear(BranchRankingLines);
        BETFNDemoLibraryInventory.CreateBranchRankingLines(BranchRankingLines, '123', '103', 3.00, 20151215D, 2);
    end;

    /// <summary>
    /// Create transport methods
    /// </summary>
    local procedure CreateTransportMethods()
    var
        TransportMethod: Record "Transport Method";
    begin
        BETFNDemoLibraryInventory.CreateTransportMethod(TransportMethod, '1', 'Seeverkehr');
        Clear(TransportMethod);
        BETFNDemoLibraryInventory.CreateTransportMethod(TransportMethod, '2', 'Eisenbahnverkehr');
        Clear(TransportMethod);
        BETFNDemoLibraryInventory.CreateTransportMethod(TransportMethod, '3', 'Straßenverkehr');
        Clear(TransportMethod);
        BETFNDemoLibraryInventory.CreateTransportMethod(TransportMethod, '4', 'Luftverkehr');
        Clear(TransportMethod);
        BETFNDemoLibraryInventory.CreateTransportMethod(TransportMethod, '5', 'Postverkehr');
        Clear(TransportMethod);
        BETFNDemoLibraryInventory.CreateTransportMethod(TransportMethod, '7', 'Festinstallierte Transporteinrichtungen');
        Clear(TransportMethod);
        BETFNDemoLibraryInventory.CreateTransportMethod(TransportMethod, '9', 'Eigener Antrieb');
    end;

    /// <summary>
    /// Create sanction tasks
    /// </summary>
    local procedure CreateSanctionTasks()
    var
        SanctionTask: Record "BET FN Sanction Task";
    begin
        BETFNDemoLibraryInventory.CreateSanctionTasks(SanctionTask, '01', 'Kartons waren nicht durchnummeriert', 'Cartons were not numbered consecutively', 1, 50);
        Clear(SanctionTask);
        BETFNDemoLibraryInventory.CreateSanctionTasks(SanctionTask, '02', 'Empfänger war nicht auf Ktn aufgedruckt', 'Receiver was not printed on the carton', 1, 50);
        Clear(SanctionTask);
        BETFNDemoLibraryInventory.CreateSanctionTasks(SanctionTask, '03', 'Absender war nicht auf Ktn aufgedruckt', 'Consignor was not printed on the carton', 1, 50);
        Clear(SanctionTask);
        BETFNDemoLibraryInventory.CreateSanctionTasks(SanctionTask, '30', 'Verwaltungsaufwand (Belastungsbetrag unter € 200,00)', 'administration effort (debit note amount less € 200,00)', 1, 40);
        Clear(SanctionTask);
        BETFNDemoLibraryInventory.CreateSanctionTasks(SanctionTask, '31', 'Verwaltungsaufwand (Belastungsbetrag über € 200)', 'administration effort (debit note amoung more than € 200,00)', 1, 75);
        Clear(SanctionTask);
        BETFNDemoLibraryInventory.CreateSanctionTasks(SanctionTask, '32', 'Aufwand pro Filiale / Artikel ( € 2,50 x Anzahl Filialen )', 'Expenses per Branch / Article ( € 2,50 x Number of Branches )', 0, 2.50);
        Clear(SanctionTask);
        BETFNDemoLibraryInventory.CreateSanctionTasks(SanctionTask, '33', 'Mehrarbeit beim Entladen durch Fremdware auf dem LKW', 'morework at discharge because of goods for other consignees', 1, 32);
        Clear(SanctionTask);
        BETFNDemoLibraryInventory.CreateSanctionTasks(SanctionTask, '36', 'Sonstiges', 'Other', 0, 32);
    end;

    /// <summary>
    /// Create sanction templates
    /// </summary>
    local procedure CreateSanctionTemplates()
    var
        SanctionTemplateHeader: Record "BET FN Sanction Template Hdr";
        SanctionTemplateLine: Record "BET FN Sanction Template Line";
    begin
        // 1. Header
        BETFNDemoLibraryInventory.CreateSanctionTemplateHeaders(SanctionTemplateHeader, 'MLV0002', 'Kleine Prüfungen');
        Clear(SanctionTemplateHeader);
        BETFNDemoLibraryInventory.CreateSanctionTemplateHeaders(SanctionTemplateHeader, 'MLV0003', 'Aufwände');

        // 2. Lines
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Headline, '', 'MLV0002', 5000, 'Kartons');
        Clear(SanctionTemplateLine);
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Task, '01', 'MLV0002', 10000, '');
        Clear(SanctionTemplateLine);
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Task, '02', 'MLV0002', 20000, '');
        Clear(SanctionTemplateLine);
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Task, '03', 'MLV0002', 30000, '');

        Clear(SanctionTemplateLine);
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Headline, '', 'MLV0003', 10000, 'Zusatzaufwände');
        Clear(SanctionTemplateLine);
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Task, '30', 'MLV0003', 20000, '');
        Clear(SanctionTemplateLine);
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Task, '31', 'MLV0003', 30000, '');
        Clear(SanctionTemplateLine);
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Task, '33', 'MLV0003', 40000, '');
        Clear(SanctionTemplateLine);
        BETFNDemoLibraryInventory.CreateSanctionTemplateLines(SanctionTemplateLine, SanctionTemplateLine.Type::Task, '36', 'MLV0003', 50000, '');
    end;

    /// <summary>
    /// Create commissions
    /// </summary>
    local procedure CreateCommissions()
    var
        Commission: Record "BET FN Commission";
        CommissionLine: Record "BET FN Commission Line";
    begin
        // 1. Commissions:
        BETFNDemoLibraryInventory.CreateCommission(Commission, 'E1', 'Betrag', Commission.Type::"Net Turnover");
        Clear(Commission);
        BETFNDemoLibraryInventory.CreateCommission(Commission, 'F1', 'Formel', Commission.Type::"Net Turnover");
        Clear(Commission);
        BETFNDemoLibraryInventory.CreateCommission(Commission, 'N1', 'Nettoumsatz 1%', Commission.Type::"Net Turnover");
        Clear(Commission);
        BETFNDemoLibraryInventory.CreateCommission(Commission, 'N3', 'Nettoumsatz 3%', Commission.Type::"Net Turnover");
        Clear(Commission);
        BETFNDemoLibraryInventory.CreateCommission(Commission, 'N4', 'Nettoumsatz 4%', Commission.Type::"Net Turnover");
        Clear(Commission);
        BETFNDemoLibraryInventory.CreateCommission(Commission, 'N5', 'Brutto', Commission.Type::"Gross Turnover");

        // 2. Commission Lines
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'E1', 15, 10, 6);

        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'F1', 0, 0, 5);
        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'F1', 0, 5, 3);
        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'F1', 1000, 3, 7);

        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'N1', 0, 0, 1);

        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'N3', 0, 0, 3);
        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'N3', 1000, 0, 3.5);
        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'N3', 2000, 0, 4);

        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'N4', 0, 0, 4);

        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'N5', 0, 0, 2);
        Clear(CommissionLine);
        BETFNDemoLibraryInventory.CreateCommissionLine(CommissionLine, 'N5', 2000, 0, 3);
    end;

    /// <summary>
    /// Create agents
    /// </summary>
    local procedure CreateAgents()
    var
        BETFNAgents: Record "BET FN Agent";
        BETFNAgentsAssigned: Record "BET FN Agents Assigned";
    begin
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '001', 3, '', 'Sieger Wernbacher KG', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10000', '8508'); // 12523 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '002', 0, 'F1', 'Orfanidis Vasilios', BETFNAgents."Accounting Type"::"Sales Credit Memo", '20000', '8508'); // 14455 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '003', 1, '', 'Esbjerg Skind', BETFNAgents."Accounting Type"::"Sales Credit Memo", '30000', '8508'); // 14478 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '004', 0, 'N1', 'Huelshoff Leather-Fur-Fashion', BETFNAgents."Accounting Type"::"Sales Credit Memo", '40000', '8508'); // 16820 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '005', 3.5, '', 'Meyer Roland', BETFNAgents."Accounting Type"::"Sales Credit Memo", '50000', '8508'); // 11720 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '006', 0, 'N3', 'Jean Drescher', BETFNAgents."Accounting Type"::"Sales Credit Memo", '50000', '8508'); // 11484 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '010', 0, 'N3', 'Roland Grafner', BETFNAgents."Accounting Type"::"Sales Credit Memo", '40000', '8508'); // 10300 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '020', 5, '', 'Siegmar Junghans', BETFNAgents."Accounting Type"::"Sales Credit Memo", '30000', '8508'); // 10300 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '666', 0, 'E1', 'Max Muster', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10000', '8508'); // 12523 not exists
        Clear(BETFNAgents);
        BETFNDemoLibraryInventory.CreateAgent(BETFNAgents, '999', 0, '', 'Zentralbearbeitung', BETFNAgents."Accounting Type"::"Sales Credit Memo", '10000', '8508'); // 10300 not exists

        BETFNDemoLibraryInventory.AssignAgents(BETFNAgentsAssigned, '005', '003');
    end;

    /// <summary>
    /// Create cancel reasons
    /// </summary>
    procedure CreateCancelReasons()
    var
        CancelReason: Record "BET FN Cancel Reason";
    begin
        BETFNDemoLibraryInventory.CreateCancelReason(CancelReason, 'NL', 'Nicht lieferbar');
    end;

    /// <summary>
    /// Creates FN Demo Items
    /// </summary>
    procedure CreateDemoItems()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNDemoLibraryInventory: Codeunit "BET FN Demo Library Inventory";
        ColourCodeArray: array[10] of Code[35];
        CountMax: Integer;
        ColourFilter: Text;
        PictureText: Text;
    begin
        clear(Item);
        clear(ColourCodeArray);
        CountMax := 3;
        ColourFilter := '<>000';
        BETFNDemoLibraryInventory.CreateColourCodeArrayFNDemo(ColourCodeArray, CountMax, ColourFilter);
        BETFNDemoLibraryInventory.CreateItemWithDifferentVariantsFNDemo(Item, ItemVariant,
                                                                        'BE-FASHION', // Brand
                                                                        '22/1', // Season
                                                                        '202', // Item Category Code
                                                                        'HANDEL', // Gen. Prod. Posting Group
                                                                        'MWST.19', // VAT Prod. Posting Group
                                                                        'INLAND', // VAT Bus. Posting Group
                                                                        '1', // Inventory Posting Group
                                                                        'Businesshemd', // Description
                                                                        'Businesshemd', // Description 2
                                                                        43.50, // Unit Cost
                                                                        true, // Price incl. VAT
                                                                        69.95, // Retail Sales Price
                                                                        64.95, // Whole Sale Sales Price
                                                                        'RETAIL', // Customer Price Group Retail
                                                                        'WS', // Customer Price Group Whole Sale
                                                                        'STÜCK', // Unit of Measure
                                                                        '10000', // Vendor No.
                                                                        'K00100-BLB', // Vendor Item No.
                                                                        false, // Is Ingredient
                                                                        'KW', // Size Run 
                                                                        ColourCodeArray, // Colours
                                                                        CountMax, // No. of variants
                                                                        false, // Is NOS Item
                                                                        20220401D, // NOS Starting Date
                                                                        20230331D, // NOS Ending Date
                                                                        0.00, // NOS Order Limit
                                                                        0.00); //NOS Pick Quantity
        BETFNDemoLibraryInventory.SetFashionDimensionsFNDemo(Item, 1, 'STEH');
        BETFNDemoLibraryInventory.SetFashionDimensionsFNDemo(Item, 2, 'LA');
        BETFNDemoLibraryInventory.SetFashionDimensionsFNDemo(Item, 3, 'MODERN');
        clear(PictureText);
        PictureText := '/9j/4AAQSkZJRgABAQEBLAEsAAD/4QCORXhpZgAATU0AKgAAAAgAAgESAAMAAAABAAEAAIdpAAQAAAABAAAAJgAAAAAABJADAAIAAAAUAAAAXJAEAAIAAAAUAAAAcJKRAAIAAAADMDAAAJKSAAIAAAADMDAAAAAAAAAyMDIxOjA5OjE1IDE1OjUxOjQ2ADIwMjE6MDk6MTUgMTU6NTE6NDYAAAD/4QGcaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wLwA8P3hwYWNrZXQgYmVnaW49J++7vycgaWQ9J1c1TTBNcENlaGlIenJlU3pOVGN6a2M5ZCc/Pg0KPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRhLyI+PHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj48cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0idXVpZDpmYWY1YmRkNS1iYTNkLTExZGEtYWQzMS1kMzNkNzUxODJmMWIiIHhtbG5zOnhtcD0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wLyI+PHhtcDpDcmVhdGVEYXRlPjIwMjEtMDktMTVUMTU6NTE6NDY8L3htcDpDcmVhdGVEYXRlPjwvcmRmOkRlc2NyaXB0aW9uPjwvcmRmOlJERj48L3g6eG1wbWV0YT4NCjw/eHBhY2tldCBlbmQ9J3cnPz7/2wBDAAYEBQYFBAYGBQYHBwYIChAKCgkJChQODwwQFxQYGBcUFhYaHSUfGhsjHBYWICwgIyYnKSopGR8tMC0oMCUoKSj/2wBDAQcHBwoIChMKChMoGhYaKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCj/wAARCAJgAa4DASIAAhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD6NooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAopKKAFopKKAFopKKAFopKKAFopKKAFopKKAFopKKAFopKKAFopKKAFopKKAFopKKAFopKKAFopKKAFzRSUUALRSUUALRSUUALRSUUALRSUUALmikooAWikooAWikooAWikooAWikooAWikooAWjNJRQAtFJRQAtGaSigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAoopM0ALRmmFqytY8QaVo8e7VNQtrUYyBJIAT9B1NAGvmk3V5XrHxu8J2DlYprm7I7wx4H/AI8R/KuZvP2htMTP2XSpZPQvOF/QA0Ae87qTeK+crj9oiTJ8nSIh6bpGP9BVGT9oXU2z5WmWY+quf/ZqAPpveKTzBXy3J+0Drp+7ZWS/9s2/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';
        PictureText += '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PpGK6b7MPSl+zj0oA5xdMiX7sMY+iipBZAdFA/Cug+zj0o+zj0oAwRZ+1SR2mO1bf2celOEAoAoW9vitKFMClWLFTKuKAHLTqSigBaKSigBaKSigBaKSigBKKKKACiiigAooooAKKKKACiiigAxSYpaKAG4o206igBu2jbTqKAG7aNtOooAbto206igBu2jbTqKAG7aNtOooAZto2in0UAR7BSbBUtFAEXlil2CpKKAI9go2CpKKAGbBRtFPooAZtFG2n0UAN20badRQA3bRtp1FACYoxS0UAJijFLRQAmKWiigAooooAKKKKACiiigAooooAKKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKSigBaKTNFAC0UlFAC0UlFAC0UlGaAFopKKAFopKKAFopKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAP//Z';
        BETFNDemoLibraryInventory.SetItemPictureFromTextFNDemo(Item, PictureText);

        clear(Item);
        clear(ColourCodeArray);
        CountMax := 4;
        ColourFilter := '<>000';
        BETFNDemoLibraryInventory.CreateColourCodeArrayFNDemo(ColourCodeArray, CountMax, ColourFilter);
        BETFNDemoLibraryInventory.CreateItemWithDifferentVariantsFNDemo(Item, ItemVariant,
                                                                        'BE-FASHION', // Brand
                                                                        '22/1', // Season
                                                                        '101', // Item Category Code
                                                                        'HANDEL', // Gen. Prod. Posting Group
                                                                        'MWST.19', // VAT Prod. Posting Group
                                                                        'INLAND', // VAT Bus. Posting Group
                                                                        '1', // Inventory Posting Group
                                                                        'Damenrock', // Description
                                                                        'Damenrock', // Description 2
                                                                        24.65, // Unit Cost
                                                                        true, // Price incl. VAT
                                                                        54.90, // Retail Sales Price
                                                                        49.90, // Whole Sale Sales Price
                                                                        'RETAIL', // Customer Price Group Retail
                                                                        'WS', // Customer Price Group Whole Sale
                                                                        'STÜCK', // Unit of Measure
                                                                        '40000', // Vendor No.
                                                                        '37183137', // Vendor Item No.
                                                                        false, // Is Ingredient
                                                                        'DG', // Size Run
                                                                        ColourCodeArray, // Colours
                                                                        CountMax, // No. of variants
                                                                        true, // Is NOS Item
                                                                        20220401D, // NOS Starting Date
                                                                        20230331D, // NOS Ending Date
                                                                        4.00, // NOS Order Limit
                                                                        8.00); //NOS Pick Quantity

        // test --> replace PictureText through the correct picture
        clear(PictureText);
        PictureText := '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';
        PictureText += 'W0M4YTV3qoGCUj7aFwMJpqAYkQKY8TsfUFqksYzEXHgFAeJ2Pmg3qSBjNTUHidDFAPI1Uz5qfdjeA7XtEd7OwQHfNH9hM+Ur3YXj40bh+4C07h4CQI7RG8fuDOlD3iFu0jhTjHe1bBHe1bRCnMw+WAgqUrzJOlxPMxieZ/Ev/9k=';
        BETFNDemoLibraryInventory.SetItemPictureFromTextFNDemo(Item, PictureText);

        clear(Item);
        clear(ColourCodeArray);
        CountMax := 2;
        ColourFilter := '100..106';
        BETFNDemoLibraryInventory.CreateColourCodeArrayFNDemo(ColourCodeArray, CountMax, ColourFilter);
        BETFNDemoLibraryInventory.CreateItemWithDifferentVariantsFNDemo(Item, ItemVariant,
                                                                        'BE-FASHION', // Brand
                                                                        '21/0', // Season
                                                                        '104', // Item Category Code
                                                                        'HANDEL', // Gen. Prod. Posting Group
                                                                        'MWST.19', // VAT Prod. Posting Group
                                                                        'INLAND', // VAT Bus. Posting Group
                                                                        '1', // Inventory Posting Group
                                                                        'Slim-fit Jeans', // Description
                                                                        'Slim-fit Jeans', // Description 2
                                                                        35.40, // Unit Cost
                                                                        true, // Price incl. VAT
                                                                        69.95, // Retail Sales Price
                                                                        63.45, // Whole Sale Sales Price
                                                                        'RETAIL', // Customer Price Group Retail
                                                                        'WS', // Customer Price Group Whole Sale
                                                                        'STÜCK', // Unit of Measure
                                                                        '40000', // Vendor No.
                                                                        '81301-JE-SF-ORL', // Vendor Item No.
                                                                        false, // Is Ingredient
                                                                        'L32', // Size Run
                                                                        ColourCodeArray, // Colours
                                                                        CountMax, // No. of variants
                                                                        false, // Is NOS Item
                                                                        20220401D, // NOS Starting Date
                                                                        20230331D, // NOS Ending Date
                                                                        0.00, // NOS Order Limit
                                                                        0.00); //NOS Pick Quantity
        BETFNDemoLibraryInventory.SetFashionDimensionsFNDemo(Item, 3, 'SLIM');
        BETFNDemoLibraryInventory.SetFashionDimensionsFNDemo(Item, 4, '11');
        clear(PictureText);
        PictureText := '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';
        PictureText += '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';
        PictureText += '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';
        BETFNDemoLibraryInventory.SetItemPictureFromTextFNDemo(Item, PictureText);

        clear(Item);
        clear(ColourCodeArray);
        CountMax := 5;
        ColourFilter := '001..099';
        BETFNDemoLibraryInventory.CreateColourCodeArrayFNDemo(ColourCodeArray, CountMax, ColourFilter);
        BETFNDemoLibraryInventory.CreateItemWithDifferentVariantsFNDemo(Item, ItemVariant,
                                                                        'BE-FASHION', // Brand
                                                                        '22/1', // Season
                                                                        '125', // Item Category Code
                                                                        'HANDEL', // Gen. Prod. Posting Group
                                                                        'MWST.19', // VAT Prod. Posting Group
                                                                        'INLAND', // VAT Bus. Posting Group
                                                                        '1', // Inventory Posting Group
                                                                        'Damensneaker', // Description
                                                                        'Damensneaker', // Description 2
                                                                        54.25, // Unit Cost
                                                                        true, // Price incl. VAT
                                                                        159.70, // Retail Sales Price
                                                                        159.70, // Whole Sale Sales Price
                                                                        'RETAIL', // Customer Price Group Retail
                                                                        'WS', // Customer Price Group Whole Sale
                                                                        'STÜCK', // Unit of Measure
                                                                        '40000', // Vendor No.
                                                                        '81301-JE-SF-ORL', // Vendor Item No.
                                                                        false, // Is Ingredient
                                                                        'DSE', // Size Run
                                                                        ColourCodeArray, // Colours
                                                                        CountMax, // No. of variants
                                                                        false, // Is NOS Item
                                                                        20220401D, // NOS Starting Date
                                                                        20230331D, // NOS Ending Date
                                                                        0.00, // NOS Order Limit
                                                                        0.00); //NOS Pick Quantity
        BETFNDemoLibraryInventory.SetFashionDimensionsFNDemo(Item, 6, '03');
        BETFNDemoLibraryInventory.SetFashionDimensionsFNDemo(Item, 7, '03');
        clear(PictureText);
        PictureText := '/9j/4AAQSkZJRgABAQEBLAEsAAD/4QCORXhpZgAATU0AKgAAAAgAAgESAAMAAAABAAEAAIdpAAQAAAABAAAAJgAAAAAABJADAAIAAAAUAAAAXJAEAAIAAAAUAAAAcJKRAAIAAAADMDAAAJKSAAIAAAADMDAAAAAAAAAyMDIxOjA2OjI0IDA4OjMxOjM1ADIwMjE6MDY6MjQgMDg6MzE6MzUAAAD/4QGcaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wLwA8P3hwYWNrZXQgYmVnaW49J++7vycgaWQ9J1c1TTBNcENlaGlIenJlU3pOVGN6a2M5ZCc/Pg0KPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRhLyI+PHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj48cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0idXVpZDpmYWY1YmRkNS1iYTNkLTExZGEtYWQzMS1kMzNkNzUxODJmMWIiIHhtbG5zOnhtcD0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wLyI+PHhtcDpDcmVhdGVEYXRlPjIwMjEtMDYtMjRUMDg6MzE6MzU8L3htcDpDcmVhdGVEYXRlPjwvcmRmOkRlc2NyaXB0aW9uPjwvcmRmOlJERj48L3g6eG1wbWV0YT4NCjw/eHBhY2tldCBlbmQ9J3cnPz7/2wBDAAYEBQYFBAYGBQYHBwYIChAKCgkJChQODwwQFxQYGBcUFhYaHSUfGhsjHBYWICwgIyYnKSopGR8tMC0oMCUoKSj/2wBDAQcHBwoIChMKChMoGhYaKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCgoKCj/wAARCAF1Ar4DASIAAhEBAxEB/8QAHwAAAQUBAQEBAQEAAAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIhMUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09fb3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBAQDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRChYkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwD6pooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKbI6xoXkYKqjJJOAKdXHeLr9rm8WwhYeTEcznJwDjIzgdhz/8AqpSfKrlRV3Y6a11G0u5ClvOjsOwPX/GrdeaqQkhEb4dCOhwRnkV0mka8+BFefOR0ccEiojUvuaSpWV4nTUVHBNHOm6Jgw/l9fSpK0MQooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAKWs366bp0ty+MqMID3Y8AfnXmDySySRRzsIGmkMjz78/vVKuVCnqD83cDrjnFb3jjUTcagLWMNJBZ4aZFQsWZgcEepGB+ZrnbdX8y7eFDvZvIlinkACFcldzDoDvAAGR0PU1hOV2bwjZF6O+n/e/bGWK2jl8tJo8+W6ngEnkbgcqVJAH4ircMvzkYYFWEavjAlJDZwOo+6eD9e9YBZEtIbIuEikK+faPEd4jI+dVXnaATwOcDODnFPS/cpdEXLywuoBcRMpDDAcFlj3AbTkN1ySM4FRctX6HVW97LbRh7dvLkyAFwTlcd8/yrotL1uG6xHPiKbtk/K30NcjE+UjHzONgJfHQgAYIwOTyen5UjOn8RK54G4Yz+dUptA4xkj0aiuQ03Wbizwk2ZoPQn5l+hrqbS6iu4RLA25T+Y9jW0ZKRhKDjuTUUUVRAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFUNQ1a0sHCTufMIztUZOKvMwRSzHAAyTXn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';
        PictureText += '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';
        PictureText += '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';
        PictureText += 'n8O9Qx84UfU1cacYozlUlJnM2coRcRoq/h1rXtrhsAYrqbT4fTL/AKxwPpWvb+CFjxufNWlbREN31ZytpM/oSa3bN3wOK6C38LQxgZrQh0WGMcAUAZFrvPrWrbqwq9HYxp0AqdYgtAEEYNWF6U7bS4oASloooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACmNEjfeRT9RT6KAKsmn2kn37eNvqtVZfD+ly/fsoT/wABrUooA56XwboUv3rCL8BVd/AXh5+tgn4E11NFAHGyfDbw2/Wxx9HP+NQn4YeHMYFtIv0kIruKKAPPpPhN4ZfrbSH/ALaGkj+E/h2Ld5cMybuuJTXoVFFguecyfCHw1L/roriT/emY0kPwe8LQyB4raVWHcTNXo9FFug7vc86k+EXhmXiW3ncHqDO2P502H4N+EInV009gynIImfj9a9HopWQXZwUnwo8LSgiWzkYHt58gH86hX4O+Cl6aQv8A39f/ABr0OihJLYG29ziH+F3hV0VH04sijaFM0hAH/fVNX4VeD16aNB/303+NdzRTFc44fDXwqI9n9kQbPTLY/nQvw18JDpoln+KZrsaKAOVj+H3hdFwujWYHp5YqRfAnhlemi2P/AH5FdNRQBzq+CvDi/d0eyH0hWgeCvDg/5g1j/wB+F/wroqKAOfHg3w6Omj2A/wC2C/4Uv/CHeHv+gPY/9+F/wrfooAwf+EP0AdNJsh/2wX/Cl/4RLQ/+gXZ/9+V/wrdooAwv+ES0Mf8AMMs/+/K/4Uv/AAiui99NtP8Av0v+FblFAGJ/wiuhnrpdn/35X/Cg+FNDIwdLs8f9cl/wrbooAwD4O8PnrpNl/wB+V/wpP+EM8PYx/ZFl/wB+hXQUUAc4fBHhs9dGsT/2xWk/4Qfw3zjR7IZ9IgK6SigDln8AeF266LZf9+hSJ8PvC6MCujWYI6EJiuqooA5dvAHhZ2y2i2hPqUpv/CvfCv8A0BLP/viuqooA5Nvh34Vbrotof+A03/hXPhT/AKAtr/3zXXUUAcn/AMK88LgYGkW2PoaT/hXXhf8A6BFt+VdbRQByY+HnhgdNIth9AaUfD7wwD/yCLX/vmurooA5keA/DI/5g9p/3xUi+CvDq9NItP+/YroqKAMEeENAHTSrT/v2KlXwvoq/d021H/bMVs0UAZI8O6SOmn23/AH7FSLoemr92zgH0QVpUUAUBpNkvS3jH0WpVsLZfuxKPwq1RQBCtrCOka/lTxEg6KPyp9FACbR6CloooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigD/9k=';
        BETFNDemoLibraryInventory.SetItemPictureFromTextFNDemo(Item, PictureText);

        clear(Item);
        clear(ColourCodeArray);
        CountMax := 0;
        BETFNDemoLibraryInventory.CreateSingleItemFNDemo(Item, ItemVariant,
                                                         '', // Brand
                                                         '22/2', // Season
                                                         '910', // Item Category Code
                                                         'HANDEL', // Gen. Prod. Posting Group
                                                         'MWST.19', // VAT Prod. Posting Group
                                                         'INLAND', // VAT Bus. Posting Group
                                                         '1', // Inventory Posting Group
                                                         'Metallknopf', // Description
                                                         'Metallknopf', // Description 2
                                                         0.15, // Unit Cost
                                                         true, // Price incl. VAT
                                                         0, // Retail Sales Price
                                                         0, // Whole Sale Sales Price
                                                         'RETAIL', // Customer Price Group Retail
                                                         'WS', // Customer Price Group Whole Sale
                                                         'STÜCK', // Unit of Measure
                                                         '10000', // Vendor No.
                                                         '81301-JE-SF-ORL', // Vendor Item No.
                                                         true, // Is Ingredient
                                                         CountMax);
    end;
}

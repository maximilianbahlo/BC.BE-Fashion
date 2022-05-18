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
        InsertSetupTables();

        // unit of measure codes
        CreateUnitOfMeasureCodes();

        // posting groups        
        CreatePostingGroupSetup();

        // // currencies
        // CreateCurrencies();

        // price groups
        CreateCustomerPriceGroups();

        // no. series
        CreateNoSeries();

        // order types
        CreateOrderTypes();

        // locations
        CreateLocations();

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

        // Create Customer Posting Groups
        Clear(CustomerPostingGroup);
        BETFNDemoLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'AUSLAND', 'Ausland');
        CustomerPostingGroup."Receivables Account" := GLAccount."No.";
        CustomerPostingGroup.Modify();

        Clear(CustomerPostingGroup);
        BETFNDemoLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'EU', 'EU');
        CustomerPostingGroup."Receivables Account" := GLAccount."No.";
        CustomerPostingGroup.Modify();

        Clear(CustomerPostingGroup);
        BETFNDemoLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'INLAND', 'Inland');
        CustomerPostingGroup."Receivables Account" := GLAccount."No.";
        CustomerPostingGroup.Modify();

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

    // local procedure CreateCurrencies()
    // var
    //     Currency: Record Currency;
    // begin
    //     // beterna SKe 18.12.2019
    //     // Create FN currencies
    //     Clear(Currency);
    //     BETFNLibraryInventory.CreateCurrency(Currency, 'CHF', 'Schweizer Franken');
    //     Clear(Currency);
    //     BETFNLibraryInventory.CreateCurrency(Currency, 'USD', 'US-Dollar');
    // end;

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
        // beterna SKe 18.12.2019
        // Create FN No. Series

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

        // Clear(NoSeries);
        // LibraryInventoryFN.CreateNoSeriesCode(NoSeries, '', '', true, false, '1001', '1999');
        // InventorySetup."Inventory Movement Nos." := NoSeries.Code;

        // Clear(NoSeries);
        // LibraryInventoryFN.CreateNoSeriesCode(NoSeries, '', '', true, false, '1001', '1999');
        // InventorySetup."Registered Invt. Movement Nos." := NoSeries.Code;

        // Clear(NoSeries);
        // LibraryInventoryFN.CreateNoSeriesCode(NoSeries, '', '', true, false, '1001', '1999');
        // InventorySetup."Internal Movement Nos." := NoSeries.Code;

        // Clear(NoSeries);
        // LibraryInventoryFN.CreateNoSeriesCode(NoSeries, '', '', true, false, '1001', '1999');
        // InventorySetup."Phys. Inv. Order Nos." := NoSeries.Code;

        // Clear(NoSeries);
        // LibraryInventoryFN.CreateNoSeriesCode(NoSeries, '', '', true, false, '1001', '1999');
        // InventorySetup."Posted Phys. Invt. Order Nos." := NoSeries.Code;

        InventorySetup.Modify();

        // Fashion Setup;
        BETFNFashionSetup.Get();

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'EAN', 'Nummernserie EAN-Codes', true, false, '200000000000', '');
        BETFNFashionSetup."EAN Codes" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'PRODPLAN', 'Nummernserie PRODPLAN', true, false, 'PP00000', '');
        BETFNFashionSetup.Productplanning := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'KOMMRECH', 'Nummernserie KOMMRECH', true, false, '1001', '1999');
        BETFNFashionSetup."Consignment Invoices" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORDOP', 'Nummernserie ORDOP', true, false, 'OP00000', '');
        BETFNFashionSetup.Replenishments := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'PACKAGE', 'Paket', true, false, 'P000001', '');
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
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'VERTEILUNG', 'VT00000', true, false, 'VT00000', '');
        BETFNFashionSetup.Distributions := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ABSCHRIFT', 'AS00000', true, false, 'AS00000', '');
        BETFNFashionSetup."Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ABSCHRIFT+', 'GAS000000', true, false, '1001', '1999');
        BETFNFashionSetup."Posted Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'BONI', 'BO00000', true, false, '1001', '1999');
        BETFNFashionSetup.Gratifications := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'GBO', 'Geb. Bonusbelege', true, false, '1001', '1999');
        BETFNFashionSetup."Posted Gratifications" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INVABSCH', 'Nummernserie INVABSCH', true, false, '1001', '1999');
        BETFNFashionSetup.Stocktakings := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'INVFACHKON', 'Nummernserie INVFACHKON', true, false, '1001', '1999');
        BETFNFashionSetup."Stocktaking Bin Check" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'DRUCKJOB', 'Nummernserie DRUCKJOB', true, false, '1001', '1999');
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
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'VKVERTEILE', 'Verkaufsverteiler', true, false, '1001', '1999');
        BETFNFashionSetup."Sales Distribution" := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'UMSCHICHT', 'Umschichtungsbelege', true, false, '1001', '1999');
        BETFNFashionSetup.Redistribution := NoSeries.Code;

        // Clear(NoSeries);
        // LibraryInventoryFN.CreateNoSeriesCode(NoSeries, '', '', true, false, '1001', '1999');
        // FashionSetup."Group Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LIEFERKETT', '', true, false, '1001', '1999');
        BETFNFashionSetup."Process Chain Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORDERVORSC', 'Ordervorschlag', true, false, 'OV000001', '');
        BETFNFashionSetup."Order Proposal Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORDSPLIT', '', true, false, 'OS000001', '');
        BETFNFashionSetup."Delivery Distribution Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KORR', 'Lagerkorrektur', true, false, 'LK000001', '');
        BETFNFashionSetup."Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNDemoLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KORR+', '', true, false, 'LKG00001', '');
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
        TransLocation_LT: Record Location;
        NoTransitLocation_LT: Record Location;
        Route_LT: Record "Transfer Route";
        TransLocationString_L: Code[10];
    begin
        if Location."BET FN Deliver With IN Transt" then begin
            Location.TestField("Use As In-Transit", false);
            TransLocationString_L := '#' + CopyStr(Location.Code, 1, 9);
            if TransLocation_LT.Get(TransLocationString_L) then
                TransLocation_LT.TestField("Use As In-Transit")
            else
                TransLocation_LT.Reset();
                TransLocation_LT.Init();
                TransLocation_LT := Location;
                TransLocation_LT.Code := TransLocationString_L;
                TransLocation_LT.Name := 'TRANSIT ' + CopyStr(Location.Name, 1, 22);
                TransLocation_LT."Use As In-Transit" := true;
                TransLocation_LT."BET FN Deliver With IN Transt" := false;
                TransLocation_LT."BET FN Shop" := false;
                TransLocation_LT."BET FN Ranking Base" := 0;
                TransLocation_LT."BET FN Ranking" := 0;
                TransLocation_LT.Insert();
            Route_LT.Reset();
            Route_LT.SetRange("Transfer-to Code", Location.Code);
            Route_LT.DeleteAll();
            Route_LT.Reset();

            NoTransitLocation_LT.Reset();
            NoTransitLocation_LT.SetRange("Use As In-Transit", false);
            NoTransitLocation_LT.SetFilter(Code, '<>%1', Location.Code);
            if NoTransitLocation_LT.Find('-') then
                repeat
                    Route_LT.Reset();
                    Route_LT.Init();
                    Route_LT."Transfer-from Code" := NoTransitLocation_LT.Code;
                    Route_LT."Transfer-to Code" := Location.Code;
                    Route_LT."In-Transit Code" := TransLocation_LT.Code;
                    Route_LT.Insert();
                until NoTransitLocation_LT.Next() = 0;
        end else begin
            Route_LT.Reset();
            Route_LT.SetRange("Transfer-to Code", Location.Code);
            Route_LT.DeleteAll();
            Route_LT.Reset();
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
        PictureText += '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';
        PictureText += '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';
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
        PictureText += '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';
        PictureText += 'jP1mZ9oDXbcycjltWTlXurH57hm3le1RftqMtTen3Kp0ZbaltoPtN57hUs/Qw0RdR67XDhjds8KqfhPsXME2YBarrtPk1yY6ZaKdflTH3D1/VSaEF6myHc4AAAAAAAAAAAAAAAAAAnE33uOtOZ/A100KJtdrT0JVpyMylpMy/ZxF/qQo7GG+++Yds1DLhgXdngRqkUm5KhSClkX4tMqKh3ozP844mpfqK9YD+NyArUV/LnjxTkPtqnRbkpsl5kj8ZttyK6ltRl6FG04RfqGNyRNluSOIkakZycYrWcmLak12zmKizG4tESCizEIUr1qT4UWnbopfoMUmgAAAAMQN958lnA/vVO90IbfjEDfefJZwP71TvdCAeAbkN5U+OHdSF72Yo+E4O5DeVPjh3Uhe9mKPgAAAAAAAAAAAAAAAAAAAAAQh5sPKmxK71VT3t0XeCEPNh5U2JXeqqe9ugLfMpvksYad1KX7o0PQB5/lN8ljDTupS/dGh6AAAAAAAAAAAAAAAAAAAIwtvv55LMJ3rd9k2LPRGFt9/PJZhO9bvsmwFPuwH8zbl77qte1cHYA4/2A/mbcvfdVr2rg7AAAAAAAAAAAAAAAAAAAGbG9h4N1LFzY3XbJpdKXVXrMrdNuJ4m2zW5FYbcUy8+ki56IbfUaj7EcZnyIxpOP8taosO5KNLp1Qix50CeyuNJjSGycakNLSaVoWk9SUlSTMjI+RkZgIz9hPn+oOza2kVm4i3ZFfkWo80/Q6y6xqbkCNKSSDlEkiM1k0okrUgi1UlKiLxtBZlSqrGrlLjTYUhmXDmNJfYfZWS23m1ESkrSouRpMjIyMusjEcW382b8PZkbRi4rPt9pTVi3NFbue1kKUazjQpC3EKjGZ8/iX2nmy1M1GhDajPVQ323UfOZUc1+yopNGrs3w2u4SVR20DW4erq4LbTT0I1epLLvQJ9Ub08zDS8AAAGIG+8+Szgf3qne6ENvxiBvvPks4H96p3uhAPANyG8qfHDupC97MUfCcHchvKnxw7qQvezFHwAAAAAAAAAAAAAAAAAAAAAIQ82HlTYld6qp726LvBCHmw8qbErvVVPe3QFvmU3yWMNO6lL90aHoA8/wApvksYad1KX7o0PQAAAAAAAAAAAAAAAAAABGFt9/PJZhO9bvsmxZ6Iwtvv55LMJ3rd9k2Ap92A/mbcvfdVr2rg7AHH+wH8zbl77qte1cHYAAAAAAAAAAAAAAAAAAAAADDjfZsraLky94SYxxGD8LtatP2vUFoLXijTGjfZUv8ANQ7FWkvXJ9ZDkPc+8/NAywZ1rtw1vC4ItBoWL1Mjs0tcxzgYdrUZ7SMzxH4qFOtPyUkZmXEtLSOalJIUU55smdn7QLK1dmE98tPHQbqjE2ciPwlJp76FE4zJZNRGRONuJSotS0PQ0mRpUZHGdtEcjN2bNXOFdWE90vpk1C2n0OwanHbU01VYjiScjymyPmXEgy1LU+BaVp1M0mYC4sBxPsAto6W0p2ctq3JVZpSb8tEitm7SUrVx2bHQnhlH2n4QybbpnppxrcSXyDHbAAMXt9fw3q9xZG8LLlhxFv0m27xWzUXUFr4N4TEWTSlehJqaNOvpUku0htCM3t67w1rGIuxjvhykRHJn9HKvS6zNQ2Wqm4rckkOOadpJ6UlH6Eko+ogGT+5lY3uWJtKbpszwJD8e/LQkEcjiMlxXIjrbyT06jSpJuEZdevCevI9agRHXu4GaSnZUNr3hbVawcRqkXQ+9akqRIcNtMTw5BtNOcXUWj3REevLhNXV1lYoAAAAAAAAAAAAAAAAAAAAACDvM1VY1dzI4gzoT7UqHMuWovsPNK4kPNqlOKSpJ9pGRkZH6xZztYc4FuZHNn5idfdxVNunrbocqnUZvpeB6oVN9hxuLHa7eNThkZmRHwoQtZ8kGI4cj2B0nMxnIwtsCLBKpLu66adTHI6tSQtlyQgnTWZcyQTfGpRl1JIz7AFtWVBBt5WsNUqIyMrVpZGRlzI/BGh9+P6MMIisIbbQltttJJQhJaJSRciIi7CH9wAAAAAAAAAAAAAAAAABGFt9/PJZhO9bvsmxZ6Iwtvv55LMJ3rd9k2Ap92A/mbcvfdVr2rg7AHH+wH8zbl77qte1cHYAAAD826rxpFi0ddQrdUp1HgNnouTOkojspP0GtZkRdR9vYA/SAef8A4WWFn0l4f/vDE/mB+FlhZ9JeH/7wxP5gD0AB5/8AhZYWfSXh/wDvDE/mB+FlhZ9JeH/7wxP5gD0AB5/+FlhZ9JeH/wC8MT+YH4WWFn0l4f8A7wxP5gD0AB58ebPCtJaniXh/+8UP+YPOrx2tmVywJRMVXMRgvHka6Gym8YDriORGXElDpmnUjLTUi1AdDAOVaxtxcoVDhG+9mKwqWgjJOkeuNSF8/wAxviV+3Qfk/wBfxk2/xCWB/uHf4AHYAxM3zLIDKxYy92Tj3bdGVMqmHLy6Ncr0dvidKkyFcTLznabbEniLl1eGqM+RGZd5/wBfxk2/xCWB/uHf4B+Rf+28yPYp2LWbZuDHTDiq0G4YL1NqMJ951TUuO8hTbrai4OpSFGR/pAT87thtfadsus2lRpd9TTh4SYmstRLgldC48dGksE4cWaSEEpSkkbi23EpLU0O8XM20pOs617opt721T6zRp8Oq0irRm5kGbEeS9HmMOJJbbra0maVIUkyMlEehkZGQhxz44MWFgDmtu22MLr8hYl4exJCHaDcMfT+1xnG0uEhwi/4jSlKaUehcRtmoiIlEQoh3U7a/W7mgy2UXLnXI6qRiJhTReCnKNw1sXBSWlklLjZnzS8z0jaFt9Rp4VpPTiS2Gvg+WxvwcoGYfBy6bDumGU+3LwpUmj1KProbjD7am16H1pVoozIy5kZEZcyH1IAILMYrDdwYxpum2CffU/albl0sn1I6F01R31tcRp18VWqNdNeRi2LZtZq7dzp5HsN8Q7arL1diVejMMy5L6TTIKawkmZSHUnzJxLyHCPsPkojMjIzn+3s7ZLVfLzmjnZhrPohqw3xJdbcr7kZJcFGritUuG4ki1S3J4UuEvmRvKeIzIzQSuHsgG2dzAbMyyLnt3Ce7I9MpF0uIkPRqhAbqDUJ9KVJ6eO26SkNuKJRcR8JkvgRxEfCQC1MeYYmZ2MHMGKfNlXdivhxbTFOUbclVTuSHF6Ff5Bktwj4+XJPWZ8iIRqZidq1mRzXuLK/sasQa7FcQpCoKas5DgKJXyv7MxwM8y5H4nVy6h5phvlnxHxkairtDD+9rqROdNmMqj0KVOKQ4R6GhBtIVxKI+wuYCrzG3ejMmOCtfRTfvmSrufNPE4u26PJnx2evTV7hS2o+XUhSuzXQc+Yy76Vl4sytNxbOsLEy9WOElOzFsxqYyRmXUgnHFOKMuo9UJL0GYxtwW3cvOTjZcsOnsYK3DbbUtlT5zrjcapcZhJFros3FcZKPkRI4TVqfUREZl0pgtuaWZ2+a4+1d9wYbWLT2W+JMhdRdqTr6+xKW2W9NOvU1LLTloR9gdl/DecLPoPv/62ifYHw3nCz6D7/wDraJ9g8A+BDYp/Thh/9Uy/tD4ENin9OGH/ANUy/tAe/wDw3nCz6D7/APraJ9gfDecLPoPv/wCton2DwD4ENin9OGH/ANUy/tD4ENin9OGH/wBUy/tAe/8Aw3nCz6D7/wDraJ9gfDecLPoPv/62ifYPAPgQ2Kf04Yf/AFTL+0PgQ2Kf04Yf/VMv7QHv/wAN5ws+g+//AK2ifYHw3nCz6D7/APraJ9g8A+BDYp/Thh/9Uy/tD4ENin9OGH/1TL+0Bw/toduDfu2BxIp3h9PRZ2G9sOKcoNrsyPCOjdUXCqVJe4U9K+pPil4pJbTqlJamtS9BNzg2YMW7LnrmaC7IUv8A7tyHqBZTTzHAy4+tnhmTkqP5fAhzoEmnxSNb+vjJLh9KyCbmbScHcfabdWOGIFFxDtmhrTJZtml011hiqPJPVJSnHFamyRlqbSU/GdRqJOqVbjUWiw7bpEaBTokaBBhtpZjxozSWmWEJLRKUISRElJFyIiLQgH+oAAAAAAAAAAAAAAAAAAAARh7fguHbJZhNf/up32TYs8E9W83bB/GTHfPL9+TBPD+RetHvimxmq9GpLjfhcOpsINo3VsqURm24whnx0alxIXxaGaTWHomza3nfLNkf2ZGFdgXA5flcvSy7dbhzabSKHxJVI41n0aXnnG2z04i1Vrp16anyHn+ZLfdarVbbnwMJcEI1IqTyOGLWbnrfhaY5nyNRw2G0Eoy6y1kaa9ZGXIcbYQ7qHnNxVt+HUZNk27Z7c1aSSzX7hjsyGkHp8Y42ybqkEWvNJlx8j8Xq17FwY3H2vTG2HsQ8faRT1ESTfh27bbkwlHp4xJkPvNaaH1GbJ6+ggGTOYvaqZi81l9SLgvbGS/qjLeWa0R41XdgwYmvYzFYNDLRfqILXt1PmPJapcl5473LEYmz7nvKsL+Kitvvv1GSrX5qCM1K9HIhYZkO2C2WbZ+Wz0FtYfU66bgea6KZcd1stVapSfTwmtHRMpPtSy2gj0LXU+Y6qsjCm18MkPJtu26Bb5SD1dKm09mITp/ndGktf2gIYvwT8U/o1v/8Ad6X/ACw/BPxT+jW//wB3pf8ALF3gAIQ/wT8U/o1v/wDd6X/LD8E/FP6Nb/8A3el/yxd4ACEP8E/FP6Nb/wD3el/yw/BPxT+jW/8A93pf8sXeAAhDLKdimo9Cw0xAMz6i/o7L/lj0iwtkbmkxMWj7jZecZX23VElL7tozo0cz4uH8a62lHI+vxuXPXTQW6AAjC/qCM5P+HvED/btfxh/UEZyf8PeIH+3a/jFnoAIwv6gjOT/h7xA/27X8Yf1BGcn/AA94gf7dr+MWegAjC/qCM5P+HvED/btfxjV3dcthVjHlJzK1THLGOhu2ImDSJNFoVBlONrnzXHzQTkl1KFKJppKEKSlKtFrUvi0JKSNe8AAAAAD4/HzAS0M0OD1fsG/qDCua0bninEqVOlkfRvo1JRGRkZKQtKkpUlaTJSFJSpJkZEYzyf3RHJq6+tSaFfrSVKMyQm6HuFBegtUmen6TMxp6ADlvLfsU8quVDoXLNwPsZqcw10KahVIf3YmkXPUyelm6tJnqeppMtS5dREQ6ao1Fh25SmINPiRoEKKgm2I8dpLTTKS6kpSkiIi9REP8AUAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAD//Z';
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

        clear(Item);
        clear(ColourCodeArray);
        CountMax := 5;
        ColourFilter := '001..099';
        BETFNDemoLibraryInventory.CreateColourCodeArrayFNDemo(ColourCodeArray, CountMax, ColourFilter);
        BETFNDemoLibraryInventory.CreateItemWithDifferentVariantsFNDemo(Item, ItemVariant,
                                                                        'BE-FASHION', // Brand
                                                                        '22/1', // Season
                                                                        '201', // Item Category Code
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

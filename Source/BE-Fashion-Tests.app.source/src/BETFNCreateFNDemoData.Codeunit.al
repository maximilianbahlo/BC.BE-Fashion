codeunit 92019 "BET FN Create FN Demo Data"
{

    var
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryERM: Codeunit "Library - ERM";

    trigger OnRun()
    var
    begin
        // beterna SKe 18.12.2019
        // Setup FN demo data needed for FN Tests

        //
        // Master Data and Setups
        //

        // insert empty setup tables
        InsertSetupTables();

        // unit of measure codes
        CreateUnitOfMeasureCodes();

        // posting groups        
        CreatePostingGroupSetup();

        // currencies
        CreateCurrencies();

        // price groups
        CreateCustomerPriceGroups();

        // no. series
        CreateNoSeries();

        // order types
        CreateOrderTypes();

        // locations
        CreateLocations();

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

        // Disable SetSupressCommitt checks
        DisableSuppressCommit();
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
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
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

        if not BETFNItemRequestSetup.Get() then
            BETFNItemRequestSetup.Insert();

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

        if not BETFNItemRequestSetup.Get() then
            BETFNItemRequestSetup.Insert();
    end;

    local procedure CreateUnitOfMeasureCodes()
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        // beterna SKe 18.12.2019
        // Creates FN Unit of Measure codes
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'DOSE', 'Dose', '');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'GR', 'Gramm', 'GRM');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'KG', 'Kilogramm', 'KGM');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'KILOMETER', 'Kilometer', 'KMT');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'L', 'Liter', 'LTR');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'METER', 'Meter', 'MTR');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'PAAR', 'Paar', 'PR');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'PAKET', 'Paket', 'PA');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'PALETTE', 'Palette', 'PF');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'SCHACHTEL', 'Schachtel', '');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'STK/10', '10 Stück', '');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'STK/100', '100 Stück', '');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'STÜCK', 'Stück', 'PCE');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'STUNDE', 'Stunde', 'HUR');
        Clear(UnitOfMeasure);
        BETFNLibraryInventory.CreateUnitOfMeasureCode(UnitOfMeasure, 'TAG', 'Tag', 'DAY');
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
        Clear(VATProductPostingGroup);
        BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'EUST', 'Einfuhrumsatzsteuer');
        Clear(VATProductPostingGroup);
        BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'OHNE MWST', 'Diverse ohne MwSt.');
        Clear(VATProductPostingGroup);
        BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'VAT19', 'Diverse mit MwSt. 19 %');
        Clear(VATProductPostingGroup);
        BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'VAT7', 'Diverse mit MwSt. 7 %');

        // Create Gen. Product Posting Groups
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'BET FN HANDEL', 'BET FN HANDEL', 'VAT19', true);
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'OHNE MWST', 'Diverse ohne MwSt.', 'OHNE MWST', true);
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'PRODUKTION', 'Bearbeitungen', '', true);
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'ROHMAT', 'Rohmaterialien', 'VAT19', true);
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'SERVICES', 'Ressourcen usw.', 'VAT19', true);
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateGenProdPostingGroup(GenProductPostingGroup, 'SONST', 'Diverse mit MwSt.', 'VAT19', true);

        // Create VAT Business Posting Groups
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateVATBusinessPostingGroup(VATBusinessPostingGroup, 'EU', 'Debitoren und Kreditoren in EU');
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateVATBusinessPostingGroup(VATBusinessPostingGroup, 'EXPORT', 'Sonstige Debitoren und Kreditoren (nicht EU)');
        Clear(GenProductPostingGroup);
        BETFNLibraryInventory.CreateVATBusinessPostingGroup(VATBusinessPostingGroup, 'NATIONAL', 'Inländ. Debitoren und Kreditoren');

        // Create Inventory Posting Groups
        Clear(InventoryPostingGroup);
        BETFNLibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup, '1', 'Handelsware');
        Clear(InventoryPostingGroup);
        BETFNLibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup, '2', 'Eigenproduktion');
        Clear(InventoryPostingGroup);
        BETFNLibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup, '3', 'Rohmaterial');

        // Create VAT Product Posting Groups
        Clear(VATProductPostingGroup);
        BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'EUST', 'Einfuhrumsatzsteuer');
        Clear(VATProductPostingGroup);
        BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'OHNE MWST', 'Diverse ohne MwSt.');
        Clear(VATProductPostingGroup);
        BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'VAT19', 'Diverse mit MwSt. 19 %');
        Clear(VATProductPostingGroup);
        BETFNLibraryInventory.CreateVATProdPostingGroup(VATProductPostingGroup, 'VAT7', 'Diverse mit MwSt. 7 %');

        // Create Gen. Business Posting Group
        Clear(GenBusinessPostingGroup);
        BETFNLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'EU', 'Debitoren und Kreditoren in EU', 'EU');
        Clear(GenBusinessPostingGroup);
        BETFNLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'EXPORT', 'Sonstige Debitoren und Kreditoren (nicht EU)', 'EXPORT');
        Clear(GenBusinessPostingGroup);
        BETFNLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'INNERBETR', 'Intercompany', '');
        Clear(GenBusinessPostingGroup);
        BETFNLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'KBS', 'Komponentenbeistellung', '');
        Clear(GenBusinessPostingGroup);
        BETFNLibraryInventory.CreateGenBusPostingGroup(GenBusinessPostingGroup, 'NATIONAL', 'Inländ. Debitoren und Kreditoren', 'NATIONAL');

        // Create G/L Accounts #todo SKR03
        Clear(GLAccount);
        LibraryERM.CreateGLAccount(GLAccount);

        // Create VAT Posting Setup
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, '', 'OHNE MWST', 0, 'OHNE MWST');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup.Modify();

        // "" - OHNE MWST
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, '', 'OHNE MWST', 0, 'OHNE MWST');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup.Modify();

        // "" - VAT19
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, '', 'VAT19', 0, 'OHNE MWST');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup.Modify();

        // "" - VAT7
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, '', 'VAT7', 0, 'OHNE MWST');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup.Modify();

        // EU - OHNE MWST
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EU', 'OHNE MWST', 0, 'OHNE MWST');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        VATPostingSetup.Modify();

        // EU - VAT19
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EU', 'VAT19', 0, 'VAT19');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := GLAccount."No.";
        VATPostingSetup.Modify();

        // EU - VAT7
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EU', 'VAT7', 0, 'VAT7');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := GLAccount."No.";
        VATPostingSetup.Modify();

        // EXPORT - OHNE MWST
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EXPORT', 'OHNE MWST', 0, 'OHNE MWST');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        VATPostingSetup.Modify();

        // EXPORT - VAT19
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EXPORT', 'VAT19', 0, 'VAT19');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        VATPostingSetup.Modify();

        // EXPORT - VAT7
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'EXPORT', 'VAT7', 0, 'VAT7');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        VATPostingSetup.Modify();

        // NATIONAL - EUST
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'NATIONAL', 'EUST', 0, 'EUST');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        VATPostingSetup.Modify();

        // NATIONAL - OHNE MWST
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'NATIONAL', 'OHNE MWST', 0, 'OHNE MWST');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        VATPostingSetup.Modify();

        // NATIONAL - VAT19
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'NATIONAL', 'VAT19', 19, 'VAT19');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        VATPostingSetup.Modify();

        // NATIONAL - VAT7
        Clear(VATPostingSetup);
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, 'NATIONAL', 'VAT7', 7, 'VAT7');
        VATPostingSetup."VAT Calculation Type" := VATPostingSetup."VAT Calculation Type"::"Normal VAT";
        VATPostingSetup."Sales VAT Account" := GLAccount."No.";
        VATPostingSetup."Purchase VAT Account" := GLAccount."No.";
        VATPostingSetup."Reverse Chrg. VAT Acc." := '';
        VATPostingSetup.Modify();

        // General Posting Setup
        // "" - HANDEL
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'BET FN HANDEL');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "" - OHNE MWST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'OHNE MWST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "" - PRODUKTION
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'PRODUKTION');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "" - ROHMAT
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'ROHMAT');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "" - SONST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, '', 'SONST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EU" - HANDEL
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'BET FN HANDEL');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EU" - OHNE MWST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'OHNE MWST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EU" - PRODUKTION
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'PRODUKTION');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EU" - ROHMAT
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'ROHMAT');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EU" - SERVICES
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'SERVICES');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EU" - SONST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EU', 'SONST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EXPORT" - HANDEL
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'BET FN HANDEL');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EXPORT" - OHNE MWST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'OHNE MWST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EXPORT" - PRODUKTION
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'PRODUKTION');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EXPORT" - ROHMAT
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'ROHMAT');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EXPORT" - SERVICES
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'SERVICES');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "EXPORT" - SONST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'EXPORT', 'SONST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "INNERBETR" - HANDEL
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INNERBETR', 'BET FN HANDEL');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "INNERBETR" - OHNE MWST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INNERBETR', 'OHNE MWST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "INNERBETR" - ROHMAT
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INNERBETR', 'ROHMAT');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "INNERBETR" - SONST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'INNERBETR', 'SONST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "KBS" - HANDEL
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'KBS', 'BET FN HANDEL');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "KBS" - ROHMAT
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'KBS', 'ROHMAT');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "NATIONAL" - HANDEL
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'NATIONAL', 'BET FN HANDEL');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "NATIONAL" - OHNE MWST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'NATIONAL', 'OHNE MWST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "NATIONAL" - PRODUKTION
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'NATIONAL', 'PRODUKTION');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "NATIONAL" - ROHMAT
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'NATIONAL', 'ROHMAT');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "NATIONAL" - SERVICES
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'NATIONAL', 'SERVICES');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // "NATIONAL" - SONST
        Clear(GeneralPostingSetup);
        BETFNLibraryInventory.CreateGeneralPostingSetup(GeneralPostingSetup, 'NATIONAL', 'SONST');
        GeneralPostingSetup."Sales Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Sales Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Credit Memo Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Line Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Inv. Disc. Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Debit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Pmt. Disc. Credit Acc." := GLAccount."No.";
        GeneralPostingSetup."Purch. Prepayments Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account" := GLAccount."No.";
        GeneralPostingSetup."COGS Account (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Inventory Adjmt. Account" := GLAccount."No.";
        GeneralPostingSetup."Invt. Accrual Acc. (Interim)" := GLAccount."No.";
        GeneralPostingSetup."Direct Cost Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Overhead Applied Account" := GLAccount."No.";
        GeneralPostingSetup."Purchase Variance Account" := GLAccount."No.";
        GeneralPostingSetup."Purch. FA Disc. Account" := GLAccount."No.";
        GeneralPostingSetup.Modify();

        // Create Customer Posting Groups
        Clear(CustomerPostingGroup);
        BETFNLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'AUSLAND', 'Ausland');
        CustomerPostingGroup."Receivables Account" := GLAccount."No.";
        CustomerPostingGroup.Modify();

        Clear(CustomerPostingGroup);
        BETFNLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'EU', 'EU');
        CustomerPostingGroup."Receivables Account" := GLAccount."No.";
        CustomerPostingGroup.Modify();

        Clear(CustomerPostingGroup);
        BETFNLibraryInventory.CreateCustomerPostingGroup(CustomerPostingGroup, 'INLAND', 'Inland');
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
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_AT', 'Online Shop Österreich', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_CH', 'Online Shop Schweiz', 'CHF', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_DE', 'Online Shop Deutschland ', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_AT', 'Outlet AT', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_CH', 'Outlet CH', 'CHF', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_DE', ' Outlet DE', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL', 'Einzelhandel Deutschland', '', 'NATIONAL', false, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_AT', 'Retail AT', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_CH', 'Retail CH', 'CHF', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_DE', 'Retail DE', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS', 'Großhandel Deutschland', '', '', true, true, false);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-AT', 'Großhandel Österreich', '', '', true, true, false);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-CH', 'Großhandel Schweiz', 'CHF', '', true, true, false);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-GB', 'Großhandel Großbritannien', '', '', true, true, false);

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Retail Price Group" := 'RETAIL';
        BETFNFashionSetup."Whole Sale Price List" := 'PRICELIST';
        BETFNFashionSetup.Modify();
    end;

    local procedure CreateCurrencies()
    var
        Currency: Record Currency;
    begin
        // beterna SKe 18.12.2019
        // Create FN currencies
        Clear(Currency);
        BETFNLibraryInventory.CreateCurrency(Currency, 'CHF', 'Schweizer Franken');
        Clear(Currency);
        BETFNLibraryInventory.CreateCurrency(Currency, 'USD', 'US-Dollar');
    end;

    local procedure CreateNoSeries()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InventorySetup: Record "Inventory Setup";
        NoSeries: Record "No. Series";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        WarehouseSetup: Record "Warehouse Setup";
        BETFNEDISetup: REcord "BET FN EDI Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
    begin
        // beterna SKe 18.12.2019
        // Create FN No. Series

        // Sales & Receivables Setup
        SalesReceivablesSetup.Get();

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'DEB', 'Debitor', true, true, 'D00010', 'D99990');
        SalesReceivablesSetup."Customer Nos." := 'DEB';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-ANGEB', 'Verkaufsangebot', true, false, '1001', '1999');
        SalesReceivablesSetup."Quote Nos." := 'V-ANGEB';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-RAHMEN', 'Rahmenauftrag', true, false, '1001', '1999');
        SalesReceivablesSetup."Blanket Order Nos." := 'V-RAHMEN';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-AUFTR-1', 'Verkaufsauftrag', true, false, '1001', '1999');
        SalesReceivablesSetup."Order Nos." := 'V-AUFTR-1';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'S-RETORD', 'Verkaufsreklamation', true, false, '1001', '1999');
        SalesReceivablesSetup."Return Order Nos." := 'S-RETORD';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-RG', 'Verkaufsrechnung', true, false, '1001', '1999');
        SalesReceivablesSetup."Invoice Nos." := 'V-RG';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-RG+', 'Geb. Verkaufsrechnung', true, false, '103001', '103999');
        SalesReceivablesSetup."Posted Invoice Nos." := 'V-RG+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-GS', 'Verkaufsgutschrift', true, false, '1001', '1999');
        SalesReceivablesSetup."Credit Memo Nos." := 'V-GS';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-GS+', 'Geb. Verkaufsgutschrift', true, false, '104001', '104999');
        SalesReceivablesSetup."Posted Credit Memo Nos." := 'V-GS+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-LIEF', 'Verkaufslieferung', true, false, '102001', '102999');
        SalesReceivablesSetup."Posted Shipment Nos." := 'V-LIEF';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-EING', 'Geb. Verkaufseingang', true, false, '107001', '107999');
        SalesReceivablesSetup."Posted Return Receipt Nos." := 'V-EING';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-MAHN', 'Mahnung', true, false, '1001', '1999');
        SalesReceivablesSetup."Reminder Nos." := 'V-MAHN';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-MAHN+', 'Registrierte Mahnung', true, false, '105001', '105999');
        SalesReceivablesSetup."Issued Reminder Nos." := 'V-MAHN+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-ZINSRG', 'Zinsrechnung', true, false, '1001', '1999');
        SalesReceivablesSetup."Fin. Chrg. Memo Nos." := 'V-ZINSRG';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'V-ZINSRG+', 'Registrierte Zinsrechnungen', true, false, '106001', '106999');
        SalesReceivablesSetup."Issued Fin. Chrg. M. Nos." := 'V-ZINSRG+';

        SalesReceivablesSetup."Posted Prepmt. Inv. Nos." := 'V-RG+';
        SalesReceivablesSetup."Posted Prepmt. Cr. Memo Nos." := 'V-GS+';
        SalesReceivablesSetup.Modify();

        // Warehouse Setup
        WarehouseSetup.Get();

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EING', 'Wareneingang', true, false, 'EING000001', 'EING999999');
        WarehouseSetup."Whse. Receipt Nos." := 'LOG-EING';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-AUSG', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup."Whse. Ship Nos." := 'LOG-AUSG';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EANF', 'Einlagerung', true, false, 'EINL000001', 'EINL999999');
        WarehouseSetup."Whse. Internal Put-away Nos." := 'LOG-EANF';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-KANF', 'Interne Kommiss.-Anforderung', true, false, 'KA000001', 'KA999999');
        WarehouseSetup."Whse. Pick Nos." := 'LOG-KANF';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EINL', 'Einlagerung', true, false, 'EINL000001', 'EINL999999');
        WarehouseSetup."Whse. Put-away Nos." := 'LOG-EINL';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-KOMM', 'Kommissionierung', true, false, 'KOMM000001', 'KOMM999999');
        WarehouseSetup."Whse. Pick Nos." := 'LOG-KOMM';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EING+', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup."Posted Whse. Receipt Nos." := 'LOG-EING+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-AUSG+', 'Gebuchter Warenausgang', true, false, 'GEWA000001', 'GEWA999999');
        WarehouseSetup."Posted Whse. Shipment Nos." := 'LOG-AUSG+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-EINL+', 'Reg Einlagerung', true, false, 'REINL00001', 'REINL99999');
        WarehouseSetup."Registered Whse. Pick Nos." := 'LOG-EINL+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-KOMM+', 'Registr. Kommissionierung', true, false, 'REGK000001', 'REGK999999');
        WarehouseSetup."Whse. Movement Nos." := 'LOG-KOMM+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-LPUML', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup."Registered Whse. Movement Nos." := 'LOG-LPUML';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LOG-LPUML+', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup."Whse. Receipt Nos." := 'LOG-LPUML+';

        WarehouseSetup.Modify();

        // Purchases & Payables Setup
        PurchasesPayablesSetup.Get();

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'KRED', 'Kreditor', true, false, '70300', '70500');
        PurchasesPayablesSetup."Vendor Nos." := 'KRED';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-ANFR', 'Einkaufsanfrage', true, false, '70300', '70500');
        PurchasesPayablesSetup."Quote Nos." := 'E-ANFR';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-RAHMEN', 'Rahmenbestellung', true, false, '70300', '70500');
        PurchasesPayablesSetup."Blanket Order Nos." := 'E-RAHMEN';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-BEST', 'Bestellung', true, false, '70300', '70500');
        PurchasesPayablesSetup."Order Nos." := 'E-BEST';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'EK-REKL', 'Einkaufsreklamation', true, false, '70300', '70500');
        PurchasesPayablesSetup."Return Order Nos." := 'EK-REKL';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-RG', 'Einkaufsrechnung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Invoice Nos." := 'E-RG';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-RG+', 'Geb. Einkaufsrechnung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Posted Invoice Nos." := 'E-RG+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-GS', 'Einkaufsgutschrift', true, false, '1001', '1999');
        PurchasesPayablesSetup."Credit Memo Nos." := 'E-GS';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-GS+', 'Geb. Einkaufsgutschrift', true, false, '1001', '1999');
        PurchasesPayablesSetup."Posted Credit Memo Nos." := 'E-GS+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-LIEF', 'Einkaufslieferung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Posted Receipt Nos." := 'E-LIEF';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'E-AUSG', 'Geb. Einkaufsausgang', true, false, '1001', '1999');
        PurchasesPayablesSetup."Posted Return Shpt. Nos." := 'E-AUSG';

        PurchasesPayablesSetup."Posted Prepmt. Inv. Nos." := 'E-RG+';
        PurchasesPayablesSetup."Posted Prepmt. Cr. Memo Nos." := 'E-GS+';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'EKLIEFANM', 'Einkaufslieferanmahnung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Delivery Reminder Nos." := 'EKLIEFANM';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'EKLIEFANM+', 'Reg. Einkaufslieferanmahnung', true, false, '1001', '1999');
        PurchasesPayablesSetup."Issued Delivery Reminder Nos." := 'EKLIEFANM+';

        PurchasesPayablesSetup.Modify();

        // Inventory Setup
        InventorySetup.Get();

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ARTIKEL', 'Fashion Artikel', true, false, '5000000', '');
        InventorySetup."Item Nos." := NoSeries.Code;
        InventorySetup."Nonstock Item Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'U-AUFTR', 'Umlagerungsauftrag', true, false, '1001', '1999');
        InventorySetup."Transfer Order Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'U-AUSG', 'Umlagerungsausgang', true, false, '1001', '1999');
        InventorySetup."Posted Transfer Shpt. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'U-EING', 'Umlagerungseingang', true, false, '1001', '1999');
        InventorySetup."Posted Transfer Rcpt. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-EINLAG', 'Lagereinlagerung', true, false, 'LEIN000001', 'LEIN999999');
        InventorySetup."Inventory Put-away Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-EINL+', 'Gebuchte Lagereinlagerung', true, false, 'GLEI000001', 'GLEI999999');
        InventorySetup."Posted Invt. Put-away Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KOMM', 'Lagerkommissionierung', true, false, 'LKOM000001', 'LKOM999999');
        InventorySetup."Inventory Pick Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KOMM+', 'Gebuchte Lagerkommissionierung', true, false, 'GLKO000001', 'GLKO999999');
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
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'EAN', 'Nummernserie EAN-Codes', true, false, '200000000000', '');
        BETFNFashionSetup."EAN Codes" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'PRODPLAN', 'Nummernserie PRODPLAN', true, false, 'PP00000', '');
        BETFNFashionSetup.Productplanning := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'KOMMRECH', 'Nummernserie KOMMRECH', true, false, '1001', '1999');
        BETFNFashionSetup."Consignment Invoices" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORDOP', 'Nummernserie ORDOP', true, false, 'OP00000', '');
        BETFNFashionSetup.Replenishments := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'PACKAGE', 'Paket', true, false, 'P000001', '');
        BETFNFashionSetup.Packages := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'NOS', 'NOS Vorschläge', true, false, 'NOSV00001', '');
        BETFNFashionSetup."NOS Proposal" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'WGV600', 'Sortimente', true, false, '600-0000', '600-9999');
        BETFNFashionSetup.Bundle := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'AVIS', 'Avis', true, false, 'ADV00001', '');
        BETFNFashionSetup.Advices := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'AVIS+', 'Avis gebucht', true, false, 'ADVP00001', '');
        BETFNFashionSetup."Posted Advice Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'WE_BUCH', 'Nummernserie WE_BUCH', true, false, 'RB00000', '');
        BETFNFashionSetup."Receipt Book" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'VERTEILUNG', 'VT00000', true, false, 'VT00000', '');
        BETFNFashionSetup.Distributions := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ABSCHRIFT', 'AS00000', true, false, 'AS00000', '');
        BETFNFashionSetup."Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ABSCHRIFT+', 'GAS000000', true, false, '1001', '1999');
        BETFNFashionSetup."Posted Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'BONI', 'BO00000', true, false, '1001', '1999');
        BETFNFashionSetup.Gratifications := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'GBO', 'Geb. Bonusbelege', true, false, '1001', '1999');
        BETFNFashionSetup."Posted Gratifications" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'INVABSCH', 'Nummernserie INVABSCH', true, false, '1001', '1999');
        BETFNFashionSetup.Stocktakings := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'INVFACHKON', 'Nummernserie INVFACHKON', true, false, '1001', '1999');
        BETFNFashionSetup."Stocktaking Bin Check" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'DRUCKJOB', 'Nummernserie DRUCKJOB', true, false, '1001', '1999');
        BETFNFashionSetup."Label Print Job Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ZUTEILUNG', 'Nummernserie ZUTEILUNG', true, false, 'ZT00000', '');
        BETFNFashionSetup.Allocations := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'KORRSTORNO', 'Korrekturbelege', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'KORRSTO+', 'Geb. Korrekturbelege', true, false, 'GKS00001', '');
        BETFNFashionSetup."Posted Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'VKVERTEILE', 'Verkaufsverteiler', true, false, '1001', '1999');
        BETFNFashionSetup."Sales Distribution" := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'UMSCHICHT', 'Umschichtungsbelege', true, false, '1001', '1999');
        BETFNFashionSetup.Redistribution := NoSeries.Code;

        // Clear(NoSeries);
        // LibraryInventoryFN.CreateNoSeriesCode(NoSeries, '', '', true, false, '1001', '1999');
        // FashionSetup."Group Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LIEFERKETT', '', true, false, '1001', '1999');
        BETFNFashionSetup."Process Chain Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORDERVORSC', 'Ordervorschlag', true, false, 'OV000001', '');
        BETFNFashionSetup."Order Proposal Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ORDSPLIT', '', true, false, 'OS000001', '');
        BETFNFashionSetup."Delivery Distribution Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KORR', 'Lagerkorrektur', true, false, 'LK000001', '');
        BETFNFashionSetup."Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'LAG-KORR+', '', true, false, 'LKG00001', '');
        BETFNFashionSetup."Posted Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'L - FREIGHT', 'Ladeliste Logistik', true, false, 'LL0000001', '');
        BETFNFashionSetup."Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'L - FREIGHT+', 'Ladeliste Registriert Logistik', true, false, 'RLL0000001', '');
        BETFNFashionSetup."Registered Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'COLLINVOIC', 'Sammelrechnungsliste', true, false, 'CI000001', '');
        BETFNFashionSetup."Collective Invoice Nos." := NoSeries.Code;

        BETFNFashionSetup.Modify();

        // [edi]
        BETFNEDISetup.Get();

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'INPRICAT', 'INPRICAT', true, true, 'INPR00010', 'INPR99990');
        BETFNEDISetup."IN PRICAT-Nos." := 'INPRICAT';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTPRICAT', 'OUTPRICAT', true, true, 'D00010', 'D99990');
        BETFNEDISetup."OUT PRICAT-Nos." := 'OUTPRICAT';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTORDERS', 'OUTORDERS', true, true, 'D00010', 'D99990');
        BETFNEDISetup."OUT ORDERS-Nos." := 'OUTORDERS';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'EVENT', 'EVENT', true, true, 'D00010', 'D99990');
        BETFNEDISetup."Event Nos." := 'EVENT';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'INORDER', 'INORDER', true, true, '00010', '99990');
        BETFNEDISetup."IN ORDERS-Nos." := 'INORDER';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'INSLSRPT', 'INSLSRPT', true, true, '00010', '99990');
        BETFNEDISetup."IN SLSRPT-Nos." := 'INSLSRPT';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'INORDRSP', 'INORDRSP', true, true, '00010', '99990');
        BETFNEDISetup."IN ORDRSP-Nos." := 'INORDRSP';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ININVRPT', 'ININVRPT', true, true, '00010', '99990');
        BETFNEDISetup."IN INVRPT-Nos." := 'ININVRPT';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTORDRSP', 'OUTORDRSP', true, true, '00010', '99990');
        BETFNEDISetup."OUT ORDRSP-Nos." := 'OUTORDRSP';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTDESADV', 'OUTDESADV', true, true, '00010', '99990');
        BETFNEDISetup."OUT DESADV-Nos." := 'OUTDESADV';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'DESADV', 'DESADV', true, true, '00010', '99990');
        BETFNEDISetup."DESADV Message name" := 'DESADV';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTINVOIC', 'OUTINVOIC', true, true, '00010', '99990');
        BETFNEDISetup."OUT INVOIC-Nos." := 'OUTINVOIC';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'INPRICAT', 'INPRICAT', true, true, '00010', '99990');
        BETFNEDISetup."IN PRICAT-Nos." := 'INPRICAT';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'INDESADV', 'INDESADV', true, true, '00010', '99990');
        BETFNEDISetup."IN DESADV-Nos." := 'INDESADV';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTSLSRPT', 'OUTSLSRPT', true, true, '00010', '99990');
        BETFNEDISetup."OUT SLSRPT-Nos." := 'OUTSLSRPT';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ININVOIC', 'ININVOIC', true, true, '00010', '99990');
        BETFNEDISetup."IN INVOIC-Nos." := 'ININVOIC';

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'OUTINVRPT', 'OUTINVRPT', true, true, '00010', '99990');
        BETFNEDISetup."OUT INVRPT-Nos." := 'OUTINVRPT';

        BETFNEDISetup.Modify();

        // [item-request]
        BETFNItemRequestSetup.Get();
        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'ITEMREQUEST', 'Artikel Anfrage', true, false, 'IR0001', 'IR9999');
        BETFNItemRequestSetup."Item Request Nos." := 'ITEMREQUEST';
        BETFNItemRequestSetup.Modify();

    end;

    procedure SetupAdviceProcess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna SKe 20.12.2019
        // Setup Advice Process
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Dif. AdviceGenB. Posting Group" := 'NATIONAL';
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
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);
        Clear(BETFNOrderType);
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'REORDER', 'Nachorder', false, false);
        Clear(BETFNOrderType);
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'ROH', 'Rohmaterial', false, false);
        Clear(BETFNOrderType);
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'SAMPLE', 'Mustereinkauf', false, false);
        Clear(BETFNOrderType);
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SAMPLE', 'Musterlieferung an Kunden', false, false);
        Clear(BETFNOrderType);
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SOFORT', 'Sofortauftrag', true, false);
        Clear(BETFNOrderType);
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'VORORDER', 'Vororder', false, false);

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
        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, true); //WE/WA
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
        Location.Validate("BET FN Location Price Group", 'RETAIL');
        Location.Validate("BET FN Main Warehouse", true);
        // Location."Advice Location" := '05';
        // Location."Global Dimension 1 Code" := '2200';
        // Location."Avail. Loc. Group Purchase" := 'V01EK';
        // Location."Avail. Loc. Group Sales" := 'V01VK';
        // Location."Avail. Loc. Group Inventory" := 'V01BS'
        Location.Modify();
        BETFNFashionSetup."Central Warehouse Whole Sale" := Location.Code;

        // 02
        Clear(Location);
        BETFNLibraryInventory.CreateLocation(Location, '02', 'Zentralllager Einzelhandel', false, false, false, true, true); //WE/WA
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
        // Location.Validate("Location Price Group", 'RETAIL');
        Location.Validate("BET FN Main Warehouse", true);
        // Location."Advice Location" := '05';
        // Location."Global Dimension 1 Code" := '2200';
        // Location."Avail. Loc. Group Purchase" := 'V01EK';
        // Location."Avail. Loc. Group Sales" := 'V01VK';
        // Location."Avail. Loc. Group Inventory" := 'V01BS'
        Location.Modify();
        BETFNFashionSetup."Central Warehouse Retail" := Location.Code;

        BETFNFashionSetup.Modify();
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

    local procedure DisableSuppressCommit()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Suppress Commit" := false;
        BETFNFashionSetup.Modify();
    end;

}

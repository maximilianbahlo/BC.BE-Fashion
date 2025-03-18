codeunit 92019 "BET FN Create FN Demo Data"
{
    // TODO will be obsoleted!
    var
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryERM: Codeunit "Library - ERM";

    trigger OnRun()
    var
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
    begin
        BETFNLazySetup.Run();

        // posting groups        
        CreatePostingGroupSetup();

        // price groups
        CreateCustomerPriceGroups();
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

}

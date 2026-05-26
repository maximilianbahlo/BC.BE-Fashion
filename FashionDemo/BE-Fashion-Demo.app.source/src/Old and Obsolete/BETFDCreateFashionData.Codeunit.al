#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594456 "BET FD Create Fashion Data"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CheckNewSalesPriceFeatureEnabled();
        InsertSetupTables();
        DisableBarcodeCreationWithBECode();
        CreateGeneralLedgerSetupSettings();
        SetCompanyInformationDemoData();
        SingleIndentAllowed();
        UseVendorColourAsInternal();
        EnableNonGrossSalesPriceNecessary();
        EnableSkipManualWhseEventTest();
        EnableOverReceiptWithoutWhseRec();
    end;

    /// <summary>
    /// Checks if new Sales Price feature is enabled 
    /// </summary>
    local procedure CheckNewSalesPriceFeatureEnabled()
    var
    // FeatureKey: Record System.Environment.Configuration."Feature Key";
    // FeatureManagement: Page "Feature Management";
    // FeatureSalesPriceNotEnabledErr: Label 'The function "%1" is not activated. In order to be able to create fashion demo data, you must activate the function on the page "%2".', Comment = '%1 = FeatureKey.ID, %2 = FeatureManagement.Caption';
    begin
        // if FeatureKey.Get('SalesPrices') then
        //     if FeatureKey.Enabled <> FeatureKey.Enabled::"All Users" then
        //         Error(FeatureSalesPriceNotEnabledErr, FeatureKey.Description, FeatureManagement.Caption);
    end;

    /// <summary>
    /// Inserts Fashion and CRONUS setup tables
    /// </summary>
    local procedure InsertSetupTables()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        WarehouseSetup: Record "Warehouse Setup";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        InventorySetup: Record "Inventory Setup";
        CompanyInformation: Record "Company Information";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNQualityCheckSetup: Record "BET FN Quality Check Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
    begin
        // Creates initial empty setup records
        // FN
        if BETFNFashionSetup.Get() then
            BETFNFashionSetup.Delete();
        BETFNFashionSetup.Insert();

        if BETFNBEWarehouseSetup.Get() then
            BETFNBEWarehouseSetup.Delete();
        BETFNBEWarehouseSetup.Insert();

        if BETFNEDISetup.Get() then
            BETFNEDISetup.Delete();
        BETFNEDISetup.Insert();

        if BETFNQualityCheckSetup.Get() then
            BETFNQualityCheckSetup.Delete();
        BETFNQualityCheckSetup.Insert();

        if BETFNPDMSetup.Get() then
            BETFNPDMSetup.Delete();
        BETFNPDMSetup.Insert();

        if BETFNCommissionSetup.Get() then
            BETFNCommissionSetup.Delete();
        BETFNCommissionSetup.Insert();

        // [edi]
        if BETFNEDIErrorCodesSetup.Get() then
            BETFNEDIErrorCodesSetup.Delete();
        BETFNEDIErrorCodesSetup.Insert();

        // CRONUS
        if SalesReceivablesSetup.Get() then
            SalesReceivablesSetup.Delete();
        SalesReceivablesSetup.Insert();

        if PurchasesPayablesSetup.Get() then
            PurchasesPayablesSetup.Delete();
        PurchasesPayablesSetup.Insert();

        if BETFNIntercompanySetup.Get() then
            BETFNIntercompanySetup.Delete();
        BETFNIntercompanySetup.Insert();

        if WarehouseSetup.Get() then
            WarehouseSetup.Delete();
        WarehouseSetup.Insert();

        if GeneralLedgerSetup.Get() then
            GeneralLedgerSetup.Delete();
        GeneralLedgerSetup.Insert();

        if InventorySetup.Get() then
            InventorySetup.Delete();
        InventorySetup.Insert();

        if CompanyInformation.Get() then
            CompanyInformation.Delete();
        CompanyInformation.Insert();

        if BETFNItemRequestSetup.Get() then
            BETFNItemRequestSetup.Delete();
        BETFNItemRequestSetup.Insert();
    end;

    /// <summary>
    /// Disables Barcode Creation with BE-Code
    /// </summary>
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

    /// <summary>
    /// Creates General Ledger Setup Settings
    /// </summary>
    local procedure CreateGeneralLedgerSetupSettings()
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        GeneralLedgerSetup."Local Address Format" := GeneralLedgerSetup."Local Address Format"::"Blank Line+Post Code+City";
        GeneralLedgerSetup."Inv. Rounding Precision (LCY)" := 0.01;
        GeneralLedgerSetup."LCY Code" := 'EUR';
        GeneralLedgerSetup.Modify();
    end;

    /// <summary>
    /// Sets Company Information
    /// </summary>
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
#pragma warning disable AL0432
        CompanyInformation."Home Page" := 'www.be-terna.com';
#pragma warning restore AL0432
        // Payments
        CompanyInformation."Bank Name" := 'Sparkasse';
        CompanyInformation."Bank Branch No." := '800800800';
        CompanyInformation."Bank Account No." := '081599879';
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
    /// Allows Single Indent
    /// </summary>
    local procedure SingleIndentAllowed()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Single Ident Allowed" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Uses Vendor Colour as Internal
    /// </summary>
    local procedure UseVendorColourAsInternal()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Vendor Colour as Internal" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Enables Non Gross Sales Prices as Necessary
    /// </summary>
    local procedure EnableNonGrossSalesPriceNecessary()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Non Gross Sales Price necess." := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Enables Skip manual Whse event test
    /// </summary>
    local procedure EnableSkipManualWhseEventTest()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Skip manual whse event test" := true;
        BETFNFashionSetup.Modify();
    end;
    /// <summary>
    /// Enable Over-Receipt without Whse. Rec
    /// </summary>
    local procedure EnableOverReceiptWithoutWhseRec()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Allow O.-Rec. without Wh. Rec." := true;
        BETFNFashionSetup.Modify();
    end;
}
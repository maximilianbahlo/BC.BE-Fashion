namespace BeTerna.Fashion.Test.FnCore;

using BeTerna.Fashion.Test.Sales;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Purchase;
using Microsoft.Purchases.Archive;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Utilities;
using Microsoft.Sales.Document;
using Microsoft.Sales.Archive;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
// [FEATURE] [Sales] [Purchase] [Archive]
codeunit 92016 "Archive Management ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    trigger OnRun()
    begin
    end;

    var
        LibrarySales: Codeunit "Library - Sales";
        SalesScenario: Codeunit SalesScenario;
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        PurchaseScenario: Codeunit PurchaseScenario;
        DefaultSimpleLocationCode: Code[10];
        isInitialized: Boolean;
        OnlyLatestSalesArchiveErr: Label 'Only the latest sales archive version should be retained.';
        OlderSalesArchiveLinesErr: Label 'Sales archive lines of older versions should be deleted.';

    [Test]
    procedure ArchivePurchaseOrder()
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        PurchaseLineArchive: Record "Purchase Line Archive";
        ArchiveManagement: Codeunit ArchiveManagement;
    begin
        // [FEATURE] [Purchase] [Archive]
        // [SCENARIO] Einkaufsbestellung anlegen und archivieren

        // [GIVEN] FN Test Setup
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        // [WHEN] Einkaufsbestellung 2x archivieren
        ArchiveManagement.StorePurchDocument(PurchaseHeader, false);
        ArchiveManagement.StorePurchDocument(PurchaseHeader, false);

        // [THEN] Verkaufsauftrag muss 2x archiviert sein
        // [THEN] 1. Version muss den Haken "Last archieved version" = false haben.
        PurchaseHeaderArchive.Reset();
        PurchaseHeaderArchive.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseHeaderArchive.SetRange("No.", PurchaseHeader."No.");
        PurchaseHeaderArchive.SetRange("Doc. No. Occurrence", PurchaseHeader."Doc. No. Occurrence");
        PurchaseHeaderArchive.SetRange("Version No.", 1);
        PurchaseHeaderArchive.FindFirst();
        PurchaseHeaderArchive.TestField("BET FN Last Archived Version", false);

        PurchaseLineArchive.SetRange("Document Type", PurchaseHeaderArchive."Document Type");
        PurchaseLineArchive.SetRange("Document No.", PurchaseHeaderArchive."No.");
        PurchaseLineArchive.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive."Doc. No. Occurrence");
        PurchaseLineArchive.SetRange("Version No.", PurchaseHeaderArchive."Version No.");
        PurchaseLineArchive.FindSet();
        repeat
            PurchaseLineArchive.TestField("BET FN Last Archived Version", false);
        until PurchaseLineArchive.Next() = 0;

        // [THEN] 2. Version muss den Haken "BET FN Last Archived Version" = true haben.
        PurchaseHeaderArchive.Reset();
        PurchaseHeaderArchive.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseHeaderArchive.SetRange("No.", PurchaseHeader."No.");
        PurchaseHeaderArchive.SetRange("Doc. No. Occurrence", PurchaseHeader."Doc. No. Occurrence");
        PurchaseHeaderArchive.SetRange("Version No.", 2);
        PurchaseHeaderArchive.FindFirst();
        PurchaseHeaderArchive.TestField("BET FN Last Archived Version", true);

        PurchaseLineArchive.SetRange("Document Type", PurchaseHeaderArchive."Document Type");
        PurchaseLineArchive.SetRange("Document No.", PurchaseHeaderArchive."No.");
        PurchaseLineArchive.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive."Doc. No. Occurrence");
        PurchaseLineArchive.SetRange("Version No.", PurchaseHeaderArchive."Version No.");
        PurchaseLineArchive.FindSet();
        repeat
            PurchaseLineArchive.TestField("BET FN Last Archived Version", true);
        until PurchaseLineArchive.Next() = 0;
    end;

    [Test]
    procedure ArchivePurchaseOrderKeepOnlyLatestVersion()
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        PurchaseLineArchive: Record "Purchase Line Archive";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        ArchiveManagement: Codeunit ArchiveManagement;
        OnlyLatestPurchaseArchiveErr: Label 'Only the latest purchase archive version should be retained.';
        OlderPurchaseArchiveLinesErr: Label 'Purchase archive lines of older versions should be deleted.';
    begin
        // [FEATURE] [Purchase] [Archive]
        // [SCENARIO] Only the latest purchase archive version is retained when configured

        Initialize();
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup."BET FN Keep Latest Archive" := true;
        PurchasesPayablesSetup.Modify();

        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        ArchiveManagement.StorePurchDocument(PurchaseHeader, false);
        ArchiveManagement.StorePurchDocument(PurchaseHeader, false);

        PurchaseHeaderArchive.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseHeaderArchive.SetRange("No.", PurchaseHeader."No.");
        PurchaseHeaderArchive.SetRange("Doc. No. Occurrence", PurchaseHeader."Doc. No. Occurrence");
        if PurchaseHeaderArchive.Count() <> 1 then
            Error(OnlyLatestPurchaseArchiveErr);
        PurchaseHeaderArchive.FindFirst();
        PurchaseHeaderArchive.TestField("Version No.", 2);

        PurchaseLineArchive.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLineArchive.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineArchive.SetRange("Doc. No. Occurrence", PurchaseHeader."Doc. No. Occurrence");
        PurchaseLineArchive.SetRange("Version No.", 1);
        if not PurchaseLineArchive.IsEmpty() then
            Error(OlderPurchaseArchiveLinesErr);
    end;

    [Test]
    procedure ArchiveSalesOrder()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesLineArchive: Record "Sales Line Archive";
        ArchiveManagement: Codeunit ArchiveManagement;
    begin
        // [FEATURE] [Sales] [Archive]
        // [SCENARIO] Verkaufsauftrag anlegen und archivieren

        // [GIVEN] FN Test Setup
        Initialize();

        // [GIVEN] Verkaufsauftrag anlegen
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [WHEN] Verkaufsauftrag 2x archivieren
        ArchiveManagement.StoreSalesDocument(SalesHeader, false);
        ArchiveManagement.StoreSalesDocument(SalesHeader, false);

        // [THEN] Verkaufsauftrag muss 2x archiviert sein
        // [THEN] 1. Version muss den Haken "Last archieved version" = false haben.
        SalesHeaderArchive.Reset();
        SalesHeaderArchive.SetRange("Document Type", SalesHeader."Document Type");
        SalesHeaderArchive.SetRange("No.", SalesHeader."No.");
        SalesHeaderArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
        SalesHeaderArchive.SetRange("Version No.", 1);
        SalesHeaderArchive.FindFirst();
        SalesHeaderArchive.TestField("BET FN Last Archived Version", false);

        SalesLineArchive.SetRange("Document Type", SalesHeaderArchive."Document Type");
        SalesLineArchive.SetRange("Document No.", SalesHeaderArchive."No.");
        SalesLineArchive.SetRange("Doc. No. Occurrence", SalesHeaderArchive."Doc. No. Occurrence");
        SalesLineArchive.SetRange("Version No.", SalesHeaderArchive."Version No.");
        SalesLineArchive.FindSet();
        repeat
            SalesLineArchive.TestField("BET FN Last Archived Version", false);
        until SalesLineArchive.Next() = 0;

        // [THEN] 2. Version muss den Haken "Last archieved version" = true haben.
        SalesHeaderArchive.Reset();
        SalesHeaderArchive.SetRange("Document Type", SalesHeader."Document Type");
        SalesHeaderArchive.SetRange("No.", SalesHeader."No.");
        SalesHeaderArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
        SalesHeaderArchive.SetRange("Version No.", 2);
        SalesHeaderArchive.FindFirst();
        SalesHeaderArchive.TestField("BET FN Last Archived Version", true);

        SalesLineArchive.SetRange("Document Type", SalesHeaderArchive."Document Type");
        SalesLineArchive.SetRange("Document No.", SalesHeaderArchive."No.");
        SalesLineArchive.SetRange("Doc. No. Occurrence", SalesHeaderArchive."Doc. No. Occurrence");
        SalesLineArchive.SetRange("Version No.", SalesHeaderArchive."Version No.");
        SalesLineArchive.FindSet();
        repeat
            SalesLineArchive.TestField("BET FN Last Archived Version", true);
        until SalesLineArchive.Next() = 0;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure ArchiveSalesOrderKeepOnlyLatestVersion()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesLineArchive: Record "Sales Line Archive";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        ArchiveManagement: Codeunit ArchiveManagement;
    begin
        // [FEATURE] [Sales] [Archive]
        // [SCENARIO] Only the latest sales archive version is retained when configured

        Initialize();
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."BET FN Keep Latest Archive" := true;
        SalesReceivablesSetup.Modify();

        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        ArchiveManagement.StoreSalesDocument(SalesHeader, false);
        ArchiveManagement.StoreSalesDocument(SalesHeader, false);

        SalesHeaderArchive.SetRange("Document Type", SalesHeader."Document Type");
        SalesHeaderArchive.SetRange("No.", SalesHeader."No.");
        SalesHeaderArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
        if SalesHeaderArchive.Count() <> 1 then
            Error(OnlyLatestSalesArchiveErr);
        SalesHeaderArchive.FindFirst();
        SalesHeaderArchive.TestField("Version No.", 2);

        SalesLineArchive.SetRange("Document Type", SalesHeader."Document Type");
        SalesLineArchive.SetRange("Document No.", SalesHeader."No.");
        SalesLineArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
        SalesLineArchive.SetRange("Version No.", 1);
        if not SalesLineArchive.IsEmpty() then
            Error(OlderSalesArchiveLinesErr);
    end;

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleLocationCode = '' then begin
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
            DefaultSimpleLocationCode := Location.Code;
        end;

        exit(DefaultSimpleLocationCode);
    end;

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // Artikel-BuchblŽñtter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryPriceCalculation.AllowEditingActiveSalesPrice();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"Purchases & Payables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        isInitialized := true;
        Commit();
    end;
}




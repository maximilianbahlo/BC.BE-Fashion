namespace BeTerna.Fashion.Test.EDI;

using Microsoft.Inventory.Location;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Sales.Document;
using Microsoft.Sales.Customer;

codeunit 92049 "BET FN EDI OUT PRICAT"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        BETFNLibraryOUTPRIC: Codeunit "BET FN Library OUT PRIC";
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        Assert: Codeunit Assert;
        FieldOnTableTxt: Label '%1 on %2', Comment = '%1 is Field Name, %2 is Tablecaption';
        IsInitialized: Boolean;

    #region Test Functions
    [Test]
    procedure CreateOUTPRICATEDIExportHandlerFromSalesOrder()
    var
        SalesHeader: Record "Sales Header";
        Location: Record Location;
        Customer: Record Customer;
        BETFNEDIPartner: Record "BET FN EDI Partner";
    begin
        // [FEATURE] [EDI] [SALE]
        // [SCENARIO] [Create OUT PRICAT on Sales Order Release]

        Initialize();

        // [GIVEN] Central Warehouse Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);

        // [GIVEN] new Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] Create new EDI Partner for OUT PRICAT and Assign to Customer
        BETFNEDIPartner := BETFNLibraryOUTPRIC.CreateEDIPartner4OUTPRICAT();
        BETFNLibraryOUTPRIC.SetupCustomer4OUTPRICAT(Customer, BETFNEDIPartner);

        // [GIVEN] Sales Order 
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");

        // [GIVEN] Setup EDI Partner Order Type for OUTPRICAT
        BETFNLibraryOUTPRIC.SetupEDIPartnerOrderType4OUTPRICAT(BETFNEDIPartner, SalesHeader."BET FN Order Type Variable");

        // [WHEN] Release Sales Order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] Check, that OUT PRICAT Entry is created in EDI Export List
        VerifyOUTPRICATEDIExportHandlerCreated(SalesHeader);
    end;

    [Test]
    procedure CreateSingleOUTPRICATFromEDIExportHandler()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        // [FEATURE] [EDI] [SALE]
        // [SCENARIO] [Create one single OUTPRICAT from EDI Export Handler]

        Initialize();

        // [GIVEN] EDI Export Handler for OUT PRICAT
        BETFNEDIExportHandler := BETFNLibraryOUTPRIC.CreateEDIExportHandlerEntry4OUTPRICAT();
        BETFNEDIExportHandler.SetRecFilter();

        // [WHEN] Run Function for EDI Document Creation in EDI NAS Codeunit 
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        // [THEN] Verify OUTPRICAT created and check BETFNEDIExportHandler
        VerifyOUTPRICATCreated(BETFNEDIExportHandler);
    end;

    #endregion Test Functions

    #region Verify Functions
    local procedure VerifyOUTPRICATEDIExportHandlerCreated(SalesHeader: Record "Sales Header")
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
    end;

    local procedure VerifyOUTPRICATCreated(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header";
        SalesHeader: Record "Sales Header";
    begin
        BETFNEDIExportHandler.Get(BETFNEDIExportHandler."Entry No.");

        Assert.AreEqual('', BETFNEDIExportHandler."Error Text", StrSubstNo(FieldOnTableTxt, BETFNEDIExportHandler.TableCaption(), BETFNEDIExportHandler.FieldCaption("Error Text")));

        Assert.AreEqual(false, BETFNEDIExportHandler."Has Error", StrSubstNo(FieldOnTableTxt, BETFNEDIExportHandler.TableCaption(), BETFNEDIExportHandler.FieldCaption("Has Error")));


        SalesHeader.Get(BETFNEDIExportHandler."Source Subtype", BETFNEDIExportHandler."Source No.");
        BETFNOUTPRICATHeader.Reset();
        BETFNOUTPRICATHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        Assert.RecordIsNotEmpty(BETFNOUTPRICATHeader);

        CompareSalesAndOUTPRICATLines(SalesHeader, BETFNOUTPRICATHeader);

        Assert.AreEqual(BETFNEDIExportHandler.Status::Export, BETFNEDIExportHandler.Status, StrSubstNo(FieldOnTableTxt, BETFNEDIExportHandler.TableCaption(), BETFNEDIExportHandler.FieldCaption(Status)));
    end;
    #endregion Verify Functions

    #region Helper Functions
    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNEDISnglInstBuffer: Codeunit "BET FN EDI Sngl Inst Buffer";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if IsInitialized then
            exit;

        BETFNLazySetup.Run();
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No Series 
        BETFNEDISetup.Get();
        BETFNEDISetup.Validate("OUT PRICAT-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();


        BETFNEDISnglInstBuffer.SetFillEDIUnitOfMeasure(true);
        BETFNEDISnglInstBuffer.SetEDIUnitOfMeasure('PCE');

        BETFNLibraryEDI.CreateOwnGLN();
        BETFNLibraryEDI.EnableEDIDocumentProcessing();

        BETFNHelpersSetup.EnableEDIMasterDataCreation();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        BETFNLibrarySales.ActivateSalesPriceFeature();
        BETFNLibraryEDI.SetEDICurrency();
        IsInitialized := true;
        Commit();
    end;


    procedure CompareSalesAndOUTPRICATLines(SalesHeader: Record "Sales Header"; BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header")
    var
        SalesLine: Record "Sales Line";
        BETFNOUTPRICATLine: Record "BET FN OUT PRICAT Line";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        EDIPriceBuffer: Text[30];
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, "Sales Line Type"::Item);
        SalesLine.FindSet(false);
        repeat
            BETFNOUTPRICATLine := FindOUTPRICATLineForSalesLine(SalesLine);

            Assert.AreEqual(SalesLine."No.", BETFNOUTPRICATLine."Vendor Item No.", StrSubstNo(FieldOnTableTxt, BETFNOUTPRICATLine.TableCaption(), BETFNOUTPRICATLine.FieldCaption("Vendor Item No.")));

            Assert.AreEqual(SalesLine."BET FN Colour", BETFNOUTPRICATLine."Colour", StrSubstNo(FieldOnTableTxt, BETFNOUTPRICATLine.TableCaption(), BETFNOUTPRICATLine.FieldCaption("Colour")));

            Assert.AreEqual(SalesLine."BET FN Size", BETFNOUTPRICATLine."Size 2", StrSubstNo(FieldOnTableTxt, BETFNOUTPRICATLine.TableCaption(), BETFNOUTPRICATLine.FieldCaption("Size 2")));

            Assert.AreEqual(SalesLine."BET FN GTIN Code", BETFNOUTPRICATLine.EAN, StrSubstNo(FieldOnTableTxt, BETFNOUTPRICATLine.TableCaption(), BETFNOUTPRICATLine.FieldCaption(EAN)));

            EDIPriceBuffer := BETFNEDIMgt.ConvertInternalPrice(SalesLine."Unit Price");

            Assert.AreEqual(EDIPriceBuffer, BETFNOUTPRICATLine."Catalog Price Purchase", StrSubstNo(FieldOnTableTxt, BETFNOUTPRICATLine.TableCaption(), BETFNOUTPRICATLine.FieldCaption("Catalog Price Purchase")));

            EDIPriceBuffer := BETFNEDIMgt.ConvertInternalPrice(SalesLine."BET FN Suggested Retail Price");

            Assert.AreEqual(EDIPriceBuffer, BETFNOUTPRICATLine."Suggested Retail Price", StrSubstNo(FieldOnTableTxt, BETFNOUTPRICATLine.TableCaption(), BETFNOUTPRICATLine.FieldCaption("Suggested Retail Price")));
        until SalesLine.Next() = 0;
    end;

    local procedure FindOUTPRICATLineForSalesLine(SalesLine: Record "Sales Line"): Record "BET FN OUT PRICAT Line"
    var
        BETFNOUTPRICATLine: Record "BET FN OUT PRICAT Line";
    begin
        BETFNOUTPRICATLine.SetRange("Source Type", Database::"Sales Line");
        BETFNOUTPRICATLine.SetRange("Source Subtype", SalesLine."Document Type");
        BETFNOUTPRICATLine.SetRange("Source No.", SalesLine."Document No.");
        BETFNOUTPRICATLine.SetRange("Source Line No.", SalesLine."Line No.");

        Assert.RecordIsNotEmpty(BETFNOUTPRICATLine);
        BETFNOUTPRICATLine.FindLast();

        exit(BETFNOUTPRICATLine);

    end;
    #endregion Helper Functions    
}
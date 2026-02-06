namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Sales;
using Microsoft.Sales.Customer;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
/// <summary>
/// This codeunit provides a library for OUT PRICAT related functionality.
/// 
/// [FEATURE] [edi]
/// </summary>
codeunit 92050 "BET FN Library OUT PRIC"
{
    Access = Public;

    var
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";

    procedure CreateEDIPartner4OUTPRICAT(): Record "BET FN EDI Partner"
    var
        BETFNEDIPartner: Record "BET FN EDI Partner";
    begin
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT PRICAT" := true;
        BETFNEDIPartner.Modify();
        exit(BETFNEDIPartner);
    end;

    procedure SetupCustomer4OUTPRICAT(var Customer: Record Customer; BETFNEDIPartner: Record "BET FN EDI Partner")
    var
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
    begin
        Customer.Validate("BET FN EDI Partner Code", BETFNEDIPartner.Code);
        Customer.Modify(true);

        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');
        BETFNGLNParticipants."Attached to Company" := CopyStr(CompanyName(), 1, MaxStrLen(BETFNGLNParticipants."Attached to Company"));
        BETFNGLNParticipants.Modify();
    end;

    procedure SetupEDIPartnerOrderType4OUTPRICAT(BETFNEDIPartner: Record "BET FN EDI Partner"; OrderTypeCode: Code[10])
    var
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
    begin
        BETFNEDIPartnerOrderType.Init();
        BETFNEDIPartnerOrderType.Validate("EDI Partner Code", BETFNEDIPartner.Code);
        BETFNEDIPartnerOrderType.Validate("Order Type", BETFNEDIPartnerOrderType."Order Type"::Sale);
        BETFNEDIPartnerOrderType.Validate("Order Code", OrderTypeCode);

        BETFNEDIPartnerOrderType.Validate("CreateOUTPRICAT", BETFNEDIPartnerOrderType."CreateOUTPRICAT"::"Sales Order Release");
        BETFNEDIPartnerOrderType.Insert();
    end;

    procedure CreateEDIExportHandlerEntry4OUTPRICAT(): Record "BET FN EDI Export Handler"
    var
        Location: Record Location;
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        BETFNEDIPartner := CreateEDIPartner4OUTPRICAT();
        SetupCustomer4OUTPRICAT(Customer, BETFNEDIPartner);

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");

        SetupEDIPartnerOrderType4OUTPRICAT(BETFNEDIPartner, SalesHeader."BET FN Order Type Variable");

        LibrarySales.ReleaseSalesDocument(SalesHeader);

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        BETFNEDIExportHandler.FindLast();

        exit(BETFNEDIExportHandler);
    end;
}
namespace BEFashion.app.source.BEFashion.app.source;

using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Intercompany.Inbox;
using Microsoft.Inventory.Setup;
using Microsoft.Purchases.History;
using Microsoft.Sales.History;
using System.Threading;

codeunit 5079273 "BET FN ControlLines Mgt"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Control Line" = R,
        tabledata "BET FN EDI Export Handler" = R,
        tabledata "BET FN IN DESADV Header" = R,
        tabledata "BET FN IN INVOIC Header" = R,
        tabledata "BET FN IN INVRPT Header" = R,
        tabledata "BET FN IN ORDRSP Header" = R,
        tabledata "BET FN IN PRICAT Header" = R,
        tabledata "BET FN IN SLSRPT Header" = R,
        tabledata "General Ledger Setup" = R,
        tabledata "Handled IC Inbox Trans." = R,
        tabledata "IC Inbox Transaction" = R,
        tabledata "Inventory Period" = R,
        tabledata "Job Queue Entry" = R,
        tabledata "Purch. Rcpt. Header" = R,
        tabledata "Sales Shipment Header" = R;
    procedure DrillDownControLines(var RecordRef: RecordRef; ControlLine: Record "BET FN Control Line")
    begin
        case RecordRef.RecordId().TableNo() of
            Database::"IC Inbox Transaction":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"IC Inbox Transactions", RecordRef);

            Database::"Handled IC Inbox Trans.":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"Handled IC Inbox Transactions", RecordRef);

            Database::"Job Queue Entry":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"Job Queue Entries", RecordRef);

            Database::"BET FN IN PRICAT Header":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"BET FN IN PRICAT List", RecordRef);

            Database::"BET FN IN ORDRSP Header":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"BET FN IN ORDRSP List", RecordRef);

            Database::"BET FN IN DESADV Header":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"BET FN IN DESADV List", RecordRef);

            Database::"BET FN IN INVOIC Header":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"BET FN IN INVOIC List", RecordRef);
            Database::"BET FN IN SLSRPT Header":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"BET FN IN SLSRPT List", RecordRef);
            Database::"BET FN IN INVRPT Header":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"BET FN IN INVRPT List", RecordRef);
            Database::"BET FN EDI Export Handler":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"BET FN EDI Export Handler List", RecordRef);
            Database::"Sales Shipment Header":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"Posted Sales Shipments", RecordRef);
            Database::"Purch. Rcpt. Header":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"Posted Purchase Receipts", RecordRef);
            Database::"General Ledger Setup":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"General Ledger Setup", RecordRef);
            Database::"Inventory Period":
                CreateURL(ControlLine.Company, ObjectType::Page, Page::"Inventory Periods", RecordRef);
            else
                CreateURL(ControlLine.Company, ObjectType::Page, 0, RecordRef);


        end;

    end;

    procedure CreateURL(Company_P: Text; ObjectType: ObjectType; ObjectID_P: Integer; var RecRef_PTR: RecordRef)
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        InventoryPeriod_LT: Record "Inventory Period";
        JobQueueEntry_LT: Record "Job Queue Entry";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        URL_L: Text;
    begin

        case RecRef_PTR.RecordId().TableNo() of
            Database::"Job Queue Entry":
                begin
                    JobQueueEntry_LT.Reset();
                    RecRef_PTR.SetTable(JobQueueEntry_LT);
                    if Company_P <> CompanyName() then begin
                        JobQueueEntry_LT.ChangeCompany(Company_P);
                        if JobQueueEntry_LT.FindFirst() then
                            URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, JobQueueEntry_LT)
                        else
                            URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                        RunURL(URL_L);
                    end
                    else
                        Page.Run(ObjectID_P, JobQueueEntry_LT);
                end;

            Database::"BET FN IN PRICAT Header":
                begin
                    INPRICATHeader_LT.Reset();
                    RecRef_PTR.SetTable(INPRICATHeader_LT);
                    if Company_P <> CompanyName() then
                        INPRICATHeader_LT.ChangeCompany(Company_P);
                    if INPRICATHeader_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, INPRICATHeader_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, INPRICATHeader_LT);
                end;

            Database::"BET FN IN ORDRSP Header":
                begin
                    INORDRSPHeader_LT.Reset();
                    RecRef_PTR.SetTable(INORDRSPHeader_LT);
                    if Company_P <> CompanyName() then
                        INORDRSPHeader_LT.ChangeCompany(Company_P);
                    if INORDRSPHeader_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, INORDRSPHeader_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, INORDRSPHeader_LT);
                end;

            Database::"BET FN IN DESADV Header":
                begin
                    INDESADVHeader_LT.Reset();
                    RecRef_PTR.SetTable(INDESADVHeader_LT);
                    if Company_P <> CompanyName() then
                        INDESADVHeader_LT.ChangeCompany(Company_P);
                    if INDESADVHeader_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, INDESADVHeader_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, INDESADVHeader_LT);
                end;

            Database::"BET FN IN INVOIC Header":
                begin
                    ININVOICHeader_LT.Reset();
                    RecRef_PTR.SetTable(ININVOICHeader_LT);
                    if Company_P <> CompanyName() then
                        ININVOICHeader_LT.ChangeCompany(Company_P);
                    if ININVOICHeader_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, ININVOICHeader_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, ININVOICHeader_LT);
                end;

            Database::"BET FN IN SLSRPT Header":
                begin
                    INSLSRPTHeader_LT.Reset();
                    RecRef_PTR.SetTable(INSLSRPTHeader_LT);
                    if Company_P <> CompanyName() then
                        INSLSRPTHeader_LT.ChangeCompany(Company_P);
                    if INSLSRPTHeader_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, INSLSRPTHeader_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, INSLSRPTHeader_LT);
                end;

            Database::"BET FN IN INVRPT Header":
                begin
                    ININVRPTHeader_LT.Reset();
                    RecRef_PTR.SetTable(ININVRPTHeader_LT);
                    if Company_P <> CompanyName() then
                        ININVRPTHeader_LT.ChangeCompany(Company_P);
                    if ININVRPTHeader_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, ININVRPTHeader_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, ININVRPTHeader_LT);
                end;

            Database::"BET FN EDI Export Handler":
                begin
                    EDIExportHandler_LT.Reset();
                    RecRef_PTR.SetTable(EDIExportHandler_LT);
                    if Company_P <> CompanyName() then
                        EDIExportHandler_LT.ChangeCompany(Company_P);
                    if EDIExportHandler_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, EDIExportHandler_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, EDIExportHandler_LT);
                end;

            Database::"IC Inbox Transaction":
                begin
                    ICInboxTransaction_LT.Reset();
                    RecRef_PTR.SetTable(ICInboxTransaction_LT);
                    if Company_P <> CompanyName() then
                        ICInboxTransaction_LT.ChangeCompany(Company_P);
                    if ICInboxTransaction_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, ICInboxTransaction_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, ICInboxTransaction_LT);
                end;

            Database::"Handled IC Inbox Trans.":
                begin
                    HandledICInboxTrans_LT.Reset();
                    RecRef_PTR.SetTable(HandledICInboxTrans_LT);
                    if Company_P <> CompanyName() then
                        HandledICInboxTrans_LT.ChangeCompany(Company_P);
                    if HandledICInboxTrans_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, HandledICInboxTrans_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, HandledICInboxTrans_LT);
                end;

            Database::"Sales Shipment Header":
                begin
                    SalesShipmentHeader_LT.Reset();
                    RecRef_PTR.SetTable(SalesShipmentHeader_LT);
                    if Company_P <> CompanyName() then
                        SalesShipmentHeader_LT.ChangeCompany(Company_P);
                    if SalesShipmentHeader_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, SalesShipmentHeader_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, SalesShipmentHeader_LT);
                end;

            Database::"Purch. Rcpt. Header":
                begin
                    PurchRcptHeader_LT.Reset();
                    RecRef_PTR.SetTable(PurchRcptHeader_LT);
                    if Company_P <> CompanyName() then
                        PurchRcptHeader_LT.ChangeCompany(Company_P);
                    if PurchRcptHeader_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, PurchRcptHeader_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, PurchRcptHeader_LT);
                end;

            Database::"General Ledger Setup":
                begin
                    GeneralLedgerSetup_LT.Reset();
                    RecRef_PTR.SetTable(GeneralLedgerSetup_LT);
                    if Company_P <> CompanyName() then
                        GeneralLedgerSetup_LT.ChangeCompany(Company_P);
                    if GeneralLedgerSetup_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, GeneralLedgerSetup_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, GeneralLedgerSetup_LT);
                end;

            Database::"Inventory Period":
                begin
                    InventoryPeriod_LT.Reset();
                    RecRef_PTR.SetTable(InventoryPeriod_LT);
                    if Company_P <> CompanyName() then
                        InventoryPeriod_LT.ChangeCompany(Company_P);
                    if InventoryPeriod_LT.FindFirst() then
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P, InventoryPeriod_LT)
                    else
                        URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                    if Company_P <> CompanyName() then
                        RunURL(URL_L)
                    else
                        Page.Run(ObjectID_P, InventoryPeriod_LT);
                end;

            else begin
                URL_L := GetUrl(CurrentClientType(), Company_P, ObjectType, ObjectID_P);
                if Company_P <> CompanyName() then
                    RunURL(URL_L)
                else
                    Page.Run(ObjectID_P);
            end;
        end;
    end;

    procedure RunURL(URL_P: Text)
    begin
        if URL_P <> '' then
            Hyperlink(URL_P);
    end;
}

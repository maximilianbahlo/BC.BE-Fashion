namespace BeTerna.Fashion.Demo.Core;

using Microsoft.Foundation.NoSeries;

codeunit 5240910 "No Series Labels"
{
    SingleInstance = true;
    Access = Internal;
    Permissions =
                    tabledata "No. Series" = r;

    var
        // NoSeries Codes
        GIDNRTok: Label 'G-IDNR', Locked = true;
        EIDNRTok: Label 'E-IDNR', Locked = true;
        GTINTok: Label 'GTIN', Locked = true;
        PRODPLANTok: Label 'PRODPLAN', Locked = true;
        KOMMRECHTok: Label 'KOMMRECH', Locked = true;
        PRICELISTTok: Label 'PRICELIST', Locked = true;
        ORDPROPTok: Label 'ORD_PROP', Locked = true;
        PACKAGETok: Label 'PACKAGE', Locked = true;
        NOSTok: Label 'NOS', Locked = true;
        WGV600Tok: Label 'WGV600', Locked = true;
        AVISTok: Label 'AVIS', Locked = true;
        AVISPlusTok: Label 'AVIS+', Locked = true;
        WEBUCHTok: Label 'WE_BUCH', Locked = true;
        VERTEILUNGTok: Label 'VERTEILUNG', Locked = true;
        ABSCHRIFTTok: Label 'ABSCHRIFT', Locked = true;
        ABSCHRIFTPlusTok: Label 'ABSCHRIFT+', Locked = true;
        BONITok: Label 'BONI', Locked = true;
        GBOTok: Label 'GBO', Locked = true;
        INVABSCHTok: Label 'INVABSCH', Locked = true;
        INVFACHKONTok: Label 'INVFACHKON', Locked = true;
        ETIKETTENTok: Label 'ETIKETTEN', Locked = true;
        ZUTEILUNGTok: Label 'ZUTEILUNG', Locked = true;
        KORRSTORNOTok: Label 'KORRSTORNO', Locked = true;
        KORRSTOPlusTok: Label 'KORRSTO+', Locked = true;
        VKVERTEILETok: Label 'VKVERTEILE', Locked = true;
        UMSCHICHTTok: Label 'UMSCHICHT', Locked = true;
        LIEFERKETTTok: Label 'LIEFERKETT', Locked = true;
        ORDERVORSCTok: Label 'ORDERVORSC', Locked = true;
        ORDSPLITTok: Label 'ORDSPLIT', Locked = true;
        LAGKORRTok: Label 'LAG-KORR', Locked = true;
        LAGKORRPlusTok: Label 'LAG-KORR+', Locked = true;
        LFREIGHTTok: Label 'L - FREIGHT', Locked = true;
        LFREIGHTPlusTok: Label 'L - FREIGHT+', Locked = true;
        COLLINVOICTok: Label 'COLLINVOIC', Locked = true;
        SCANNBELEGTok: Label 'SCANNBELEG', Locked = true;
        UMSSCANTok: Label 'UMSSCAN', Locked = true;

        // Descriptions
        GroupIdentsLbl: Label 'Group Idents';
        SingleIdentsLbl: Label 'Single Idents';
        GTINCodesLbl: Label 'GTIN-Codes';
        ProductPlanningsLbl: Label 'Product plannings';
        ConsignmentInvoicesLbl: Label 'Consignment Invoices';
        WholeSalePriceListsLbl: Label 'Whole Sale Price Lists';
        ReplenishmentsLbl: Label 'Replenishments';
        PackagesLbl: Label 'Packages';
        NOSProposalsLbl: Label 'NOS Proposals';
        BundlesLbl: Label 'Bundles';
        AdvicesLbl: Label 'Advices';
        PostedAdvicesLbl: Label 'Posted Advices';
        ReceiptBooksLbl: Label 'Receipt Books';
        DistributionsLbl: Label 'Distributions';
        RetailPriceReductionsLbl: Label 'Retail Price Reductions';
        PostedRetailPriceReductionsLbl: Label 'Posted Retail Price Reductions';
        GratificationsLbl: Label 'Gratifications';
        PostedGratificationsLbl: Label 'Posted Gratifications';
        StocktakingsLbl: Label 'Stocktakings';
        StocktakingBinChecksLbl: Label 'Stocktaking Bin Checks';
        LabelPrintJobsLbl: Label 'Label Print Jobs';
        AllocationsLbl: Label 'Allocations';
        SalesOrderCorrectionsLbl: Label 'Sales Order Corrections';
        PostedSalesOrderCorrectionsLbl: Label 'Posted Sales Order Corrections';
        SalesDistributionLbl: Label 'Sales Distribution';
        RestackingsLbl: Label 'Restackings';
        ProcessChainsLbl: Label 'Process Chains';
        OrderProposalsLbl: Label 'Order Proposals';
        OrderSplitsLbl: Label 'Order Splits';
        LogisticCorrectionsLbl: Label 'Logistic Corrections';
        PostedLogisticCorrectionsLbl: Label 'Posted Logistic Corrections';
        FreightListsLbl: Label 'Freight Lists';
        RegisteredFreightListsLbl: Label 'Registered Freight Lists';
        CollectiveInvoicesLbl: Label 'Collective Invoices';
        ScanChecksLbl: Label 'Scan Checks';
        RestackingScansLbl: Label 'Restacking Scans';

    // NoSeries Code Getters
    procedure GetGIDNRTok(): Code[10]
    begin
        exit(GIDNRTok);
    end;

    procedure GetEIDNRTok(): Code[10]
    begin
        exit(EIDNRTok);
    end;

    procedure GetGTINTok(): Code[20]
    begin
        exit(GTINTok);
    end;

    procedure GetPRODPLANTok(): Code[20]
    begin
        exit(PRODPLANTok);
    end;

    procedure GetKOMMRECHTok(): Code[20]
    begin
        exit(KOMMRECHTok);
    end;

    procedure GetPRICELISTTok(): Code[20]
    begin
        exit(PRICELISTTok);
    end;

    procedure GetORDPROPTok(): Code[20]
    begin
        exit(ORDPROPTok);
    end;

    procedure GetPACKAGETok(): Code[20]
    begin
        exit(PACKAGETok);
    end;

    procedure GetNOSTok(): Code[20]
    begin
        exit(NOSTok);
    end;

    procedure GetWGV600Tok(): Code[20]
    begin
        exit(WGV600Tok);
    end;

    procedure GetAVISTok(): Code[20]
    begin
        exit(AVISTok);
    end;

    procedure GetAVISPlusTok(): Code[20]
    begin
        exit(AVISPlusTok);
    end;

    procedure GetWEBUCHTok(): Code[20]
    begin
        exit(WEBUCHTok);
    end;

    procedure GetVERTEILUNGTok(): Code[20]
    begin
        exit(VERTEILUNGTok);
    end;

    procedure GetABSCHRIFTTok(): Code[20]
    begin
        exit(ABSCHRIFTTok);
    end;

    procedure GetABSCHRIFTPlusTok(): Code[20]
    begin
        exit(ABSCHRIFTPlusTok);
    end;

    procedure GetBONITok(): Code[20]
    begin
        exit(BONITok);
    end;

    procedure GetGBOTok(): Code[20]
    begin
        exit(GBOTok);
    end;

    procedure GetINVABSCHTok(): Code[20]
    begin
        exit(INVABSCHTok);
    end;

    procedure GetINVFACHKONTok(): Code[20]
    begin
        exit(INVFACHKONTok);
    end;

    procedure GetETIKETTENTok(): Code[20]
    begin
        exit(ETIKETTENTok);
    end;

    procedure GetZUTEILUNGTok(): Code[20]
    begin
        exit(ZUTEILUNGTok);
    end;

    procedure GetKORRSTORNOTok(): Code[20]
    begin
        exit(KORRSTORNOTok);
    end;

    procedure GetKORRSTOPlusTok(): Code[20]
    begin
        exit(KORRSTOPlusTok);
    end;

    procedure GetVKVERTEILETok(): Code[20]
    begin
        exit(VKVERTEILETok);
    end;

    procedure GetUMSCHICHTTok(): Code[20]
    begin
        exit(UMSCHICHTTok);
    end;

    procedure GetLIEFERKETTTok(): Code[20]
    begin
        exit(LIEFERKETTTok);
    end;

    procedure GetORDERVORSCTok(): Code[20]
    begin
        exit(ORDERVORSCTok);
    end;

    procedure GetORDSPLITTok(): Code[20]
    begin
        exit(ORDSPLITTok);
    end;

    procedure GetLAGKORRTok(): Code[20]
    begin
        exit(LAGKORRTok);
    end;

    procedure GetLAGKORRPlusTok(): Code[20]
    begin
        exit(LAGKORRPlusTok);
    end;

    procedure GetLFREIGHTTok(): Code[20]
    begin
        exit(LFREIGHTTok);
    end;

    procedure GetLFREIGHTPlusTok(): Code[20]
    begin
        exit(LFREIGHTPlusTok);
    end;

    procedure GetCOLLINVOICTok(): Code[20]
    begin
        exit(COLLINVOICTok);
    end;

    procedure GetSCANNBELEGTok(): Code[20]
    begin
        exit(SCANNBELEGTok);
    end;

    procedure GetUMSSCANTok(): Code[20]
    begin
        exit(UMSSCANTok);
    end;

    // Description Getters
    procedure GetGroupIdentsLbl(): Text[100]
    begin
        exit(GroupIdentsLbl);
    end;

    procedure GetSingleIdentsLbl(): Text[100]
    begin
        exit(SingleIdentsLbl);
    end;

    procedure GetGTINCodesLbl(): Text[100]
    begin
        exit(GTINCodesLbl);
    end;

    procedure GetProductPlanningsLbl(): Text[100]
    begin
        exit(ProductPlanningsLbl);
    end;

    procedure GetConsignmentInvoicesLbl(): Text[100]
    begin
        exit(ConsignmentInvoicesLbl);
    end;

    procedure GetWholeSalePriceListsLbl(): Text[100]
    begin
        exit(WholeSalePriceListsLbl);
    end;

    procedure GetReplenishmentsLbl(): Text[100]
    begin
        exit(ReplenishmentsLbl);
    end;

    procedure GetPackagesLbl(): Text[100]
    begin
        exit(PackagesLbl);
    end;

    procedure GetNOSProposalsLbl(): Text[100]
    begin
        exit(NOSProposalsLbl);
    end;

    procedure GetBundlesLbl(): Text[100]
    begin
        exit(BundlesLbl);
    end;

    procedure GetAdvicesLbl(): Text[100]
    begin
        exit(AdvicesLbl);
    end;

    procedure GetPostedAdvicesLbl(): Text[100]
    begin
        exit(PostedAdvicesLbl);
    end;

    procedure GetReceiptBooksLbl(): Text[100]
    begin
        exit(ReceiptBooksLbl);
    end;

    procedure GetDistributionsLbl(): Text[100]
    begin
        exit(DistributionsLbl);
    end;

    procedure GetRetailPriceReductionsLbl(): Text[100]
    begin
        exit(RetailPriceReductionsLbl);
    end;

    procedure GetPostedRetailPriceReductionsLbl(): Text[100]
    begin
        exit(PostedRetailPriceReductionsLbl);
    end;

    procedure GetGratificationsLbl(): Text[100]
    begin
        exit(GratificationsLbl);
    end;

    procedure GetPostedGratificationsLbl(): Text[100]
    begin
        exit(PostedGratificationsLbl);
    end;

    procedure GetStocktakingsLbl(): Text[100]
    begin
        exit(StocktakingsLbl);
    end;

    procedure GetStocktakingBinChecksLbl(): Text[100]
    begin
        exit(StocktakingBinChecksLbl);
    end;

    procedure GetLabelPrintJobsLbl(): Text[100]
    begin
        exit(LabelPrintJobsLbl);
    end;

    procedure GetAllocationsLbl(): Text[100]
    begin
        exit(AllocationsLbl);
    end;

    procedure GetSalesOrderCorrectionsLbl(): Text[100]
    begin
        exit(SalesOrderCorrectionsLbl);
    end;

    procedure GetPostedSalesOrderCorrectionsLbl(): Text[100]
    begin
        exit(PostedSalesOrderCorrectionsLbl);
    end;

    procedure GetSalesDistributionLbl(): Text[100]
    begin
        exit(SalesDistributionLbl);
    end;

    procedure GetRestackingsLbl(): Text[100]
    begin
        exit(RestackingsLbl);
    end;

    procedure GetProcessChainsLbl(): Text[100]
    begin
        exit(ProcessChainsLbl);
    end;

    procedure GetOrderProposalsLbl(): Text[100]
    begin
        exit(OrderProposalsLbl);
    end;

    procedure GetOrderSplitsLbl(): Text[100]
    begin
        exit(OrderSplitsLbl);
    end;

    procedure GetLogisticCorrectionsLbl(): Text[100]
    begin
        exit(LogisticCorrectionsLbl);
    end;

    procedure GetPostedLogisticCorrectionsLbl(): Text[100]
    begin
        exit(PostedLogisticCorrectionsLbl);
    end;

    procedure GetFreightListsLbl(): Text[100]
    begin
        exit(FreightListsLbl);
    end;

    procedure GetRegisteredFreightListsLbl(): Text[100]
    begin
        exit(RegisteredFreightListsLbl);
    end;

    procedure GetCollectiveInvoicesLbl(): Text[100]
    begin
        exit(CollectiveInvoicesLbl);
    end;

    procedure GetScanChecksLbl(): Text[100]
    begin
        exit(ScanChecksLbl);
    end;

    procedure GetRestackingScansLbl(): Text[100]
    begin
        exit(RestackingScansLbl);
    end;
}

namespace BeTerna.Fashion.Demo.Core;

using Microsoft.Foundation.NoSeries;

codeunit 5240910 "No Series Labels"
{
    SingleInstance = true;
    Access = Internal;

    var
        // NoSeries Codes
        GIDNRTok: Label 'G-IDNR', Locked = true, MaxLength = 10;
        EIDNRTok: Label 'E-IDNR', Locked = true, MaxLength = 10;
        GTINTok: Label 'GTIN', Locked = true, MaxLength = 20;
        PRODPLANTok: Label 'PRODPLAN', Locked = true, MaxLength = 20;
        KOMMRECHTok: Label 'KOMMRECH', Locked = true, MaxLength = 20;
        PRICELISTTok: Label 'PRICELIST', Locked = true, MaxLength = 20;
        ORDPROPTok: Label 'ORD_PROP', Locked = true, MaxLength = 20;
        PACKAGETok: Label 'PACKAGE', Locked = true, MaxLength = 20;
        NOSTok: Label 'NOS', Locked = true, MaxLength = 20;
        WGV600Tok: Label 'WGV600', Locked = true, MaxLength = 20;
        AVISTok: Label 'AVIS', Locked = true, MaxLength = 20;
        AVISPlusTok: Label 'AVIS+', Locked = true, MaxLength = 20;
        WEBUCHTok: Label 'WE_BUCH', Locked = true, MaxLength = 20;
        VERTEILUNGTok: Label 'VERTEILUNG', Locked = true, MaxLength = 20;
        ABSCHRIFTTok: Label 'ABSCHRIFT', Locked = true, MaxLength = 20;
        ABSCHRIFTPlusTok: Label 'ABSCHRIFT+', Locked = true, MaxLength = 20;
        BONITok: Label 'BONI', Locked = true, MaxLength = 20;
        GBOTok: Label 'GBO', Locked = true, MaxLength = 20;
        INVABSCHTok: Label 'INVABSCH', Locked = true, MaxLength = 20;
        INVFACHKONTok: Label 'INVFACHKON', Locked = true, MaxLength = 20;
        ETIKETTENTok: Label 'ETIKETTEN', Locked = true, MaxLength = 20;
        ZUTEILUNGTok: Label 'ZUTEILUNG', Locked = true, MaxLength = 20;
        KORRSTORNOTok: Label 'KORRSTORNO', Locked = true, MaxLength = 20;
        KORRSTOPlusTok: Label 'KORRSTO+', Locked = true, MaxLength = 20;
        VKVERTEILETok: Label 'VKVERTEILE', Locked = true, MaxLength = 20;
        LIEFERKETTTok: Label 'LIEFERKETT', Locked = true, MaxLength = 20;
        ORDERVORSCTok: Label 'ORDERVORSC', Locked = true, MaxLength = 20;
        ORDSPLITTok: Label 'ORDSPLIT', Locked = true, MaxLength = 20;
        LAGKORRTok: Label 'LAG-KORR', Locked = true, MaxLength = 20;
        LAGKORRPlusTok: Label 'LAG-KORR+', Locked = true, MaxLength = 20;
        LFREIGHTTok: Label 'L - FREIGHT', Locked = true, MaxLength = 20;
        LFREIGHTPlusTok: Label 'L - FREIGHT+', Locked = true, MaxLength = 20;
        COLLINVOICTok: Label 'COLLINVOIC', Locked = true, MaxLength = 20;
        SCANNBELEGTok: Label 'SCANNBELEG', Locked = true, MaxLength = 20;
        UMSSCANTok: Label 'UMSSCAN', Locked = true, MaxLength = 20;

        // Descriptions
        GroupIdentsLbl: Label 'Group Idents', MaxLength = 100;
        SingleIdentsLbl: Label 'Single Idents', MaxLength = 100;
        GTINCodesLbl: Label 'GTIN-Codes', MaxLength = 100;
        ProductPlanningsLbl: Label 'Product plannings', MaxLength = 100;
        ConsignmentInvoicesLbl: Label 'Consignment Invoices', MaxLength = 100;
        WholeSalePriceListsLbl: Label 'Whole Sale Price Lists', MaxLength = 100;
        ReplenishmentsLbl: Label 'Replenishments', MaxLength = 100;
        PackagesLbl: Label 'Packages', MaxLength = 100;
        NOSProposalsLbl: Label 'NOS Proposals', MaxLength = 100;
        BundlesLbl: Label 'Bundles', MaxLength = 100;
        AdvicesLbl: Label 'Advices', MaxLength = 100;
        PostedAdvicesLbl: Label 'Posted Advices', MaxLength = 100;
        ReceiptBooksLbl: Label 'Receipt Books', MaxLength = 100;
        DistributionsLbl: Label 'Distributions', MaxLength = 100;
        RetailPriceReductionsLbl: Label 'Retail Price Reductions', MaxLength = 100;
        PostedRetailPriceReductionsLbl: Label 'Posted Retail Price Reductions', MaxLength = 100;
        GratificationsLbl: Label 'Gratifications', MaxLength = 100;
        PostedGratificationsLbl: Label 'Posted Gratifications', MaxLength = 100;
        StocktakingsLbl: Label 'Stocktakings', MaxLength = 100;
        StocktakingBinChecksLbl: Label 'Stocktaking Bin Checks', MaxLength = 100;
        LabelPrintJobsLbl: Label 'Label Print Jobs', MaxLength = 100;
        AllocationsLbl: Label 'Allocations', MaxLength = 100;
        SalesOrderCorrectionsLbl: Label 'Sales Order Corrections', MaxLength = 100;
        PostedSalesOrderCorrectionsLbl: Label 'Posted Sales Order Corrections', MaxLength = 100;
        SalesDistributionLbl: Label 'Sales Distribution', MaxLength = 100;
        ProcessChainsLbl: Label 'Process Chains', MaxLength = 100;
        OrderProposalsLbl: Label 'Order Proposals', MaxLength = 100;
        OrderSplitsLbl: Label 'Order Splits', MaxLength = 100;
        LogisticCorrectionsLbl: Label 'Logistic Corrections', MaxLength = 100;
        PostedLogisticCorrectionsLbl: Label 'Posted Logistic Corrections', MaxLength = 100;
        FreightListsLbl: Label 'Freight Lists', MaxLength = 100;
        RegisteredFreightListsLbl: Label 'Registered Freight Lists', MaxLength = 100;
        CollectiveInvoicesLbl: Label 'Collective Invoices', MaxLength = 100;
        ScanChecksLbl: Label 'Scan Checks', MaxLength = 100;
        RestackingScansLbl: Label 'Restacking Scans', MaxLength = 100;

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

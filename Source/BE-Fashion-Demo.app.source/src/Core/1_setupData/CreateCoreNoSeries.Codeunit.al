namespace BeTerna.Fashion.Demo.Core;
using Microsoft.Foundation.NoSeries;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240898 "Create Core No Series"

{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIM,
        tabledata "No. Series" = RI;

    var
        NoSeriesLine: Record "No. Series Line";
        NoSeriesGlobal: Record "No. Series";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLibUtility: Codeunit "BET FN Lib. Utility";
        NoSeriesLbl: Codeunit "No Series Labels";

    trigger OnRun()
    begin
        CreateFashionNoSeries();
    end;

    procedure CreateNoSeriesCode(var NoSeries: Record "No. Series"; NoSeriesCode: Code[20]; Description: Text[100]; DefaultNos: Boolean; ManualNos: Boolean; StartingNo: Code[20]; EndingNo: Code[20])

    begin
        if not NoSeries.Get(NoSeriesCode) then begin
            NoSeries.Init();
            NoSeries.Validate(Code, NoSeriesCode);
            NoSeries.Description := Description;
            NoSeries.Validate("Default Nos.", DefaultNos);
            NoSeries.Validate("Manual Nos.", ManualNos);
            NoSeries.Insert(true);
            BETFNLibUtility.CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, StartingNo, EndingNo);
        end;
    end;

    local procedure CreateFashionNoSeries()
    begin
        // Fashion Setup;

        if not BETFNFashionSetup.Get() then begin
            BETFNFashionSetup.Init();
            BETFNFashionSetup.Insert();
        end;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetGIDNRTok(), NoSeriesLbl.GetGroupIdentsLbl(), true, false, '1000000', '');
        BETFNFashionSetup."Tracking Code Group Ident" := Format(CopyStr(NoSeriesGlobal.Code, 10));
        BETFNFashionSetup."Group Ident Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetEIDNRTok(), NoSeriesLbl.GetSingleIdentsLbl(), true, false, '20000000', '');
        BETFNFashionSetup."Tracking Code Single Ident" := Format(CopyStr(NoSeriesGlobal.Code, 10));
        BETFNFashionSetup."Single Ident Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetEANTok(), NoSeriesLbl.GetEANCodesLbl(), true, false, '0000000000', '9999999999');
#pragma warning disable AL0432
        BETFNFashionSetup."EAN Codes" := NoSeriesGlobal.Code;
#pragma warning restore AL0432

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetPRODPLANTok(), NoSeriesLbl.GetProductPlanningsLbl(), true, false, 'PP00000', '');
        BETFNFashionSetup.Productplanning := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetKOMMRECHTok(), NoSeriesLbl.GetConsignmentInvoicesLbl(), true, false, 'KR00000', '');
        BETFNFashionSetup."Consignment Invoices" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetPRICELISTTok(), NoSeriesLbl.GetWholeSalePriceListsLbl(), true, false, 'PL00000', '');
        BETFNFashionSetup."Whole Sale Price List" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetORDPROPTok(), NoSeriesLbl.GetReplenishmentsLbl(), true, false, 'OP00000', '');
        BETFNFashionSetup.Replenishments := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetPACKAGETok(), NoSeriesLbl.GetPackagesLbl(), true, false, 'P000001', '');
        BETFNFashionSetup.Packages := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetNOSTok(), NoSeriesLbl.GetNOSProposalsLbl(), true, false, 'NOSV00001', '');
        BETFNFashionSetup."NOS Proposal" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetWGV600Tok(), NoSeriesLbl.GetBundlesLbl(), true, false, '600-0000', '600-9999');
        BETFNFashionSetup.Bundle := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetAVISTok(), NoSeriesLbl.GetAdvicesLbl(), true, false, 'ADV00001', '');
        BETFNFashionSetup.Advices := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetAVISPlusTok(), NoSeriesLbl.GetPostedAdvicesLbl(), true, false, 'ADVP00001', '');
        BETFNFashionSetup."Posted Advice Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetWEBUCHTok(), NoSeriesLbl.GetReceiptBooksLbl(), true, false, 'RB00000', '');
        BETFNFashionSetup."Receipt Book" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetVERTEILUNGTok(), NoSeriesLbl.GetDistributionsLbl(), true, false, 'VT00000', '');
        BETFNFashionSetup.Distributions := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetABSCHRIFTTok(), NoSeriesLbl.GetRetailPriceReductionsLbl(), true, false, 'AS00000', '');
        BETFNFashionSetup."Retail Price Reductions" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetABSCHRIFTPlusTok(), NoSeriesLbl.GetPostedRetailPriceReductionsLbl(), true, false, 'GAS000000', '');
        BETFNFashionSetup."Posted Retail Price Reductions" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetBONITok(), NoSeriesLbl.GetGratificationsLbl(), true, false, 'BO00000', '');
        BETFNFashionSetup.Gratifications := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetGBOTok(), NoSeriesLbl.GetPostedGratificationsLbl(), true, false, 'GBO00001', 'GBO99999');
        BETFNFashionSetup."Posted Gratifications" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetINVABSCHTok(), NoSeriesLbl.GetStocktakingsLbl(), true, false, 'PP00000', '');
        BETFNFashionSetup.Stocktakings := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetINVFACHKONTok(), NoSeriesLbl.GetStocktakingBinChecksLbl(), true, false, 'FK00000', '');
        BETFNFashionSetup."Stocktaking Bin Check" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetETIKETTENTok(), NoSeriesLbl.GetLabelPrintJobsLbl(), true, false, 'PJ00000001', '');
        BETFNFashionSetup."Label Print Job Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetZUTEILUNGTok(), NoSeriesLbl.GetAllocationsLbl(), true, false, 'ZT00000', '');
        BETFNFashionSetup.Allocations := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetKORRSTORNOTok(), NoSeriesLbl.GetSalesOrderCorrectionsLbl(), true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Order Corrections" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetKORRSTOPlusTok(), NoSeriesLbl.GetPostedSalesOrderCorrectionsLbl(), true, false, 'GKS00001', '');
        BETFNFashionSetup."Posted Sales Order Corrections" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetVKVERTEILETok(), NoSeriesLbl.GetSalesDistributionLbl(), true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Distribution" := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetUMSCHICHTTok(), NoSeriesLbl.GetRestackingsLbl(), true, false, 'UMSCHICHT00001', '');
        BETFNFashionSetup."Restacking Nos." := NoSeriesGlobal.Code;
#pragma warning disable AL0432
        BETFNFashionSetup.Redistribution := NoSeriesGlobal.Code;
#pragma warning restore AL0432

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetLIEFERKETTTok(), NoSeriesLbl.GetProcessChainsLbl(), true, false, 'L000001', '');
#pragma warning disable AL0432
        BETFNFashionSetup."Process Chain Nos." := NoSeriesGlobal.Code;
#pragma warning restore AL0432

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetORDERVORSCTok(), NoSeriesLbl.GetOrderProposalsLbl(), true, false, 'OV000001', '');
        BETFNFashionSetup."Order Proposal Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetORDSPLITTok(), NoSeriesLbl.GetOrderSplitsLbl(), true, false, 'OS000001', '');
        BETFNFashionSetup."Delivery Distribution Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetLAGKORRTok(), NoSeriesLbl.GetLogisticCorrectionsLbl(), true, false, 'LK000001', '');
        BETFNFashionSetup."Logistic Corr. Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetLAGKORRPlusTok(), NoSeriesLbl.GetPostedLogisticCorrectionsLbl(), true, false, 'LKG00001', '');
        BETFNFashionSetup."Posted Logistic Corr. Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetLFREIGHTTok(), NoSeriesLbl.GetFreightListsLbl(), true, false, 'LL0000001', '');
        BETFNFashionSetup."Freight List Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetLFREIGHTPlusTok(), NoSeriesLbl.GetRegisteredFreightListsLbl(), true, false, 'RLL0000001', '');
        BETFNFashionSetup."Registered Freight List Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetCOLLINVOICTok(), NoSeriesLbl.GetCollectiveInvoicesLbl(), true, false, 'CI000001', '');
        BETFNFashionSetup."Collective Invoice Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetSCANNBELEGTok(), NoSeriesLbl.GetScanChecksLbl(), true, false, 'SB000001', '');
        BETFNFashionSetup."Scan Check Nos." := NoSeriesGlobal.Code;

        Clear(NoSeriesGlobal);
        CreateNoSeriesCode(NoSeriesGlobal, NoSeriesLbl.GetUMSSCANTok(), NoSeriesLbl.GetRestackingScansLbl(), true, false, 'UMSSCAN00001', '');
        BETFNFashionSetup."Restacking Scan Nos." := NoSeriesGlobal.Code;

        BETFNFashionSetup.Modify();
    end;
}
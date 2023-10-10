codeunit 50518 "BET FN Create Fashion NoSeries"
{
    trigger OnRun()
    begin
        CreateFashionNoSeries();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo no. series
    /// </summary>
    /// <param name="NoSeries"></param>
    /// <param name="NoSeriesCode"></param>
    /// <param name="Description"></param>
    /// <param name="DefaultNos"></param>
    /// <param name="ManualNos"></param>
    /// <param name="StartingNo"></param>
    /// <param name="EndingNo"></param>
    local procedure CreateNoSeriesCode(var NoSeries: Record "No. Series"; NoSeriesCode: Code[20]; Description: Text[50]; DefaultNos: Boolean; ManualNos: Boolean; StartingNo: Code[20]; EndingNo: Code[20])
    var
        NoSeriesLine: Record "No. Series Line";
        LibraryUtility: Codeunit "BET FN Lib. Utility";
    begin
        NoSeries.Init();
        NoSeries.Code := NoSeriesCode;
        NoSeries.Description := Description;
        NoSeries.Validate("Default Nos.", DefaultNos);
        NoSeries.Validate("Manual Nos.", ManualNos);
        NoSeries.Insert(true);
        LibraryUtility.CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, StartingNo, EndingNo);
    end;

    /// <summary>
    /// Creates fashion no. series
    /// </summary>
    local procedure CreateFashionNoSeries()
    var
        NoSeries: Record "No. Series";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
    begin
        // Fashion Setup;
        BETFNFashionSetup.Get();

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'G-IDNR', 'Nummernserie Gruppenidentnummern', true, false, '1000000', '');
        BETFNFashionSetup."Tracking Code Group Ident" := NoSeries.Code;
        BETFNFashionSetup."Group Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'E-IDNR', 'Nummernserie Einzelidentnummern', true, false, '20000000', '');
        BETFNFashionSetup."Tracking Code Single Ident" := NoSeries.Code;
        BETFNFashionSetup."Single Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'EAN', 'Nummernserie EAN-Codes', true, false, '0000000000', '9999999999');
        BETFNFashionSetup."EAN Codes" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PRODPLAN', 'Nummernserie PRODPLAN', true, false, 'PP00000', '');
        BETFNFashionSetup.Productplanning := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KOMMRECH', 'Nummernserie KOMMRECH', true, false, 'KR00000', '');
        BETFNFashionSetup."Consignment Invoices" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PRICELIST', 'Nummernserie PRICELIST', true, false, 'PL00000', '');
        BETFNFashionSetup."Whole Sale Price List" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ORD_PROP', 'Nummernserie ORD_PROP', true, false, 'OP00000', '');
        BETFNFashionSetup.Replenishments := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PACKAGE', 'Nummernserie PACKAGE', true, false, 'P000001', '');
        BETFNFashionSetup.Packages := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'NOS', 'NOS Vorschläge', true, false, 'NOSV00001', '');
        BETFNFashionSetup."NOS Proposal" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WGV600', 'Sortimente', true, false, '600-0000', '600-9999');
        BETFNFashionSetup.Bundle := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'AVIS', 'Avis', true, false, 'ADV00001', '');
        BETFNFashionSetup.Advices := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'AVIS+', 'Avis gebucht', true, false, 'ADVP00001', '');
        BETFNFashionSetup."Posted Advice Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WE_BUCH', 'Nummernserie WE_BUCH', true, false, 'RB00000', '');
        BETFNFashionSetup."Receipt Book" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'VERTEILUNG', 'Verteilung', true, false, 'VT00000', '');
        BETFNFashionSetup.Distributions := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ABSCHRIFT', 'Abschriften', true, false, 'AS00000', '');
        BETFNFashionSetup."Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ABSCHRIFT+', 'Gebuchte Abschriften', true, false, 'GAS000000', '');
        BETFNFashionSetup."Posted Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'BONI', 'BONI', true, false, 'BO00000', '');
        BETFNFashionSetup.Gratifications := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'GBO', 'Geb. Bonusbelege', true, false, 'GBO00001', 'GBO99999');
        BETFNFashionSetup."Posted Gratifications" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INVABSCH', 'Nummernserie INVABSCH', true, false, 'PP00000', '');
        BETFNFashionSetup.Stocktakings := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INVFACHKON', 'Nummernserie INVFACHKON', true, false, 'FK00000', '');
        BETFNFashionSetup."Stocktaking Bin Check" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ETIKETTEN', 'Etikettendruckauftrag', true, false, 'PJ00000001', '');
        BETFNFashionSetup."Label Print Job Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ZUTEILUNG', 'Nummernserie ZUTEILUNG', true, false, 'ZT00000', '');
        BETFNFashionSetup.Allocations := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KORRSTORNO', 'Korrekturbelege', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KORRSTO+', 'Geb. Korrekturbelege', true, false, 'GKS00001', '');
        BETFNFashionSetup."Posted Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'VKVERTEILE', 'Verkaufsverteiler', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Distribution" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'UMSCHICHT', 'Umschichtungsbelege', true, false, 'UMSCHICHT00001', '');
        BETFNFashionSetup."Restacking Nos." := NoSeries.Code;
        BETFNFashionSetup.Redistribution := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LIEFERKETT', '', true, false, 'L000001', '');
        BETFNFashionSetup."Process Chain Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ORDERVORSC', 'Ordervorschlag', true, false, 'OV000001', '');
        BETFNFashionSetup."Order Proposal Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ORDSPLIT', 'Order Split', true, false, 'OS000001', '');
        BETFNFashionSetup."Delivery Distribution Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LAG-KORR', 'Lagerkorrektur', true, false, 'LK000001', '');
        BETFNFashionSetup."Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LAG-KORR+', 'Lagerkorrektur gebucht', true, false, 'LKG00001', '');
        BETFNFashionSetup."Posted Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'L - FREIGHT', 'Ladeliste Logistik', true, false, 'LL0000001', '');
        BETFNFashionSetup."Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'L - FREIGHT+', 'Ladeliste Registriert Logistik', true, false, 'RLL0000001', '');
        BETFNFashionSetup."Registered Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'COLLINVOIC', 'Sammelrechnungsliste', true, false, 'CI000001', '');
        BETFNFashionSetup."Collective Invoice Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'SCANNBELEG', 'Scannbeleg (WE etc.)', true, false, 'SB000001', '');
        BETFNFashionSetup."Scan Check Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'UMSSCAN', 'Nummernserie UMSSCAN', true, false, 'UMSSCAN00001', '');
        BETFNFashionSetup."Restacking Scan Nos." := NoSeries.Code;

        BETFNFashionSetup.Modify();

        // [edi]
        BETFNEDISetup.Get();

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INPRICAT', 'INPRICAT', true, true, 'INPR00010', 'INPR99990');
        BETFNEDISetup."IN PRICAT-Nos." := 'INPRICAT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTPRICAT', 'OUTPRICAT', true, true, 'D00010', 'D99990');
        BETFNEDISetup."OUT PRICAT-Nos." := 'OUTPRICAT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTORDERS', 'OUTORDERS', true, true, 'D00010', 'D99990');
        BETFNEDISetup."OUT ORDERS-Nos." := 'OUTORDERS';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'EVENT', 'EVENT', true, true, 'D00010', 'D99990');
        BETFNEDISetup."Event Nos." := 'EVENT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INORDER', 'INORDER', true, true, '00010', '99990');
        BETFNEDISetup."IN ORDERS-Nos." := 'INORDER';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INSLSRPT', 'INSLSRPT', true, true, '00010', '99990');
        BETFNEDISetup."IN SLSRPT-Nos." := 'INSLSRPT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INORDRSP', 'INORDRSP', true, true, '00010', '99990');
        BETFNEDISetup."IN ORDRSP-Nos." := 'INORDRSP';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ININVRPT', 'ININVRPT', true, true, '00010', '99990');
        BETFNEDISetup."IN INVRPT-Nos." := 'ININVRPT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTORDRSP', 'OUTORDRSP', true, true, '00010', '99990');
        BETFNEDISetup."OUT ORDRSP-Nos." := 'OUTORDRSP';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTDESADV', 'OUTDESADV', true, true, '00010', '99990');
        BETFNEDISetup."OUT DESADV-Nos." := 'OUTDESADV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'DESADV', 'DESADV', true, true, '00010', '99990');
        BETFNEDISetup."DESADV Message name" := 'DESADV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTINVOIC', 'OUTINVOIC', true, true, '00010', '99990');
        BETFNEDISetup."OUT INVOIC-Nos." := 'OUTINVOIC';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INDESADV', 'INDESADV', true, true, '00010', '99990');
        BETFNEDISetup."IN DESADV-Nos." := 'INDESADV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTSLSRPT', 'OUTSLSRPT', true, true, '00010', '99990');
        BETFNEDISetup."OUT SLSRPT-Nos." := 'OUTSLSRPT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ININVOIC', 'ININVOIC', true, true, '00010', '99990');
        BETFNEDISetup."IN INVOIC-Nos." := 'ININVOIC';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTINVRPT', 'OUTINVRPT', true, true, '00010', '99990');
        BETFNEDISetup."OUT INVRPT-Nos." := 'OUTINVRPT';

        BETFNEDISetup.Modify();

        // [commission]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PROV', 'Provision', true, false, 'P000001', '');
        BETFNCommissionSetup."Commission Nos." := 'PROV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PROVABR', 'Provisionsabrechnung', true, false, 'PA000001', '');
        BETFNCommissionSetup."Account Document Nos." := 'PROVABR';

        BETFNCommissionSetup.Modify();

        // [pdm]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PDMCALC', 'PDM Kalkulationen', true, true, 'PDMC00001', '');
        BETFNPDMSetup.Calculations := 'PDMCALC';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'EBESTM', 'EK-Bestellung Muster', true, false, 'EKM00001', '');
        BETFNPDMSetup."Sample Orders" := 'EBESTM';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KOLL', 'Kollektionen', true, true, '22/1-0001', '22/1-9999');
        BETFNPDMSetup.Collections := 'KOLL';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'MASSTAB', 'Maßtabellennr.', true, false, 'MA-0001', '');
        BETFNPDMSetup."Admeasurement Scale Nos." := 'MASSTAB';
        BETFNPDMSetup."Prod. Admeasurement Scale Nos." := 'MASSTAB';

        BETFNPDMSetup.Modify();

        // [item-request]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ITEMREQUEST', 'Artikelanfrage', true, false, 'IR0001', 'IR9999');
        BETFNItemRequestSetup."Item Request Nos." := 'ITEMREQUEST';
        BETFNItemRequestSetup.Modify();

        // [items]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG101', 'ROCK', true, true, '101-99000', '101-09999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG102', 'BLUSE', true, true, '102-0000', '102-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG103', 'HOSE', true, true, '103-0000', '103-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG104', 'JEANSHOSE', true, true, '104-0000', '104-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG105', 'SHORTS, BERMUDA, CAPRI', true, true, '105-0000', '105-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG106', 'PULLOVER', true, true, '106-0000', '106-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG107', 'SWEATSHIRT', true, true, '107-0000', '107-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG108', 'T-SHIRT, SHIRT', true, true, '108-0000', '108-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG109', 'TOP,LONGTOP', true, true, '109-0000', '109-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG110', 'WESTE', true, true, '110-0000', '110-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG111', 'BLAZER', true, true, '111-0000', '111-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG112', 'KLEID', true, true, '112-0000', '112-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG113', 'KOSTÜM', true, true, '113-0000', '113-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG114', 'MANTEL', true, true, '114-0000', '114-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG115', 'HOSENANZUG', true, true, '115-0000', '115-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG116', 'JOGGINGANZÜGE', true, true, '116-0000', '116-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG118', 'BADEMODEN', true, true, '118-0000', '118-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG119', 'WÄSCHE/MIEDER', true, true, '119-0000', '119-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG120', 'GÜRTEL', true, true, '120-0000', '120-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG121', 'TUCH', true, true, '121-0000', '121-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG122', 'TASCHE', true, true, '122-0000', '122-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG123', 'RING', true, true, '123-0000', '123-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG124', 'KETTE', true, true, '124-0000', '124-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG125', 'DAMENSCHUHE', true, true, '125-0000', '125-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG126', 'STRÜMPFE, SOCKEN', true, true, '126-0000', '126-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG201', 'SCHUHE', true, true, '201-0000', '201-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG202', 'OBERHEMD', true, true, '202-0000', '202-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG203', 'HOSE', true, true, '203-0000', '203-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG204', 'JEANSHOSE', true, true, '204-0000', '204-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG205', 'JACKE', true, true, '205-0000', '205-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG206', 'PULLOVER', true, true, '206-0000', '206-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG207', 'SWEATSHIRT', true, true, '207-0000', '207-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG208', 'T-SHIRT, SHIRT', true, true, '208-0000', '208-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG209', 'BLOUSON', true, true, '209-0000', '209-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG210', 'WESTE', true, true, '210-0000', '210-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG211', 'SACCO, JANKER', true, true, '211-0000', '211-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG212', 'ANZUG', true, true, '212-0000', '212-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG214', 'MANTEL', true, true, '214-0000', '214-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG216', 'JOGGINGANZUG', true, true, '216-0000', '216-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG218', 'BADEMODEN', true, true, '218-0000', '218-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG220', 'GÜRTEL', true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG221', 'TÜCHER', true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG222', 'HANDSCHUH', true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG230', 'KRAWATTE', true, true, '230-0000', '230-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG290', 'OPTIK', true, true, '230-0000', '230-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'FN-ARTIKEL', 'Fashion Artikel', true, true, '5000000', '');
    end;
}
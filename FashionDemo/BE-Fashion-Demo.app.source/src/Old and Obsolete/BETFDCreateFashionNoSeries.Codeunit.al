#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
codeunit 5594460 "BET FD Create Fashion NoSeries"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateFashionNoSeries();
        CreateVATPostingGroupNoSeries();
        PurchaseAndPayablesNoSeries();
        InventorySetupNoSeries();
        SalesAndReceivablesNoSeries();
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
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";
    begin
        if not NoSeries.Get(NoSeriesCode) then begin
            NoSeries.Init();
            NoSeries.Code := NoSeriesCode;
            NoSeries.Description := Description;
            NoSeries.Validate("Default Nos.", DefaultNos);
            NoSeries.Validate("Manual Nos.", ManualNos);
            NoSeries.Insert(true);
            BETFDLibUtility.CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, StartingNo, EndingNo);
        end;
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
        WarehouseSetup: Record "Warehouse Setup";
    begin
        // Fashion Setup;
        BETFNFashionSetup.Get();

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'G-IDNR', 'Group Idents', true, false, '1000000', '');
        BETFNFashionSetup."Tracking Code Group Ident" := Format(CopyStr(NoSeries.Code, 10));
        BETFNFashionSetup."Group Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'E-IDNR', 'Single Idents', true, false, '20000000', '');
        BETFNFashionSetup."Tracking Code Single Ident" := Format(CopyStr(NoSeries.Code, 10));
        BETFNFashionSetup."Single Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'GTIN', 'GTIN-Codes', true, false, '0000000000', '9999999999');
        BETFNFashionSetup."GTIN Codes" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PRODPLAN', 'Product plannings', true, false, 'PP00000', '');
        BETFNFashionSetup.Productplanning := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KOMMRECH', 'Consignment Invoices', true, false, 'KR00000', '');
        BETFNFashionSetup."Consignment Invoices" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PRICELIST', 'Whole Sale Price Lists', true, false, 'PL00000', '');
        BETFNFashionSetup."Whole Sale Price List" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ORD_PROP', 'Replenishments', true, false, 'OP00000', '');
        BETFNFashionSetup.Replenishments := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PACKAGE', 'Packages', true, false, 'P000001', '');
        BETFNFashionSetup.Packages := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'NOS', 'NOS Proposals', true, false, 'NOSV00001', '');
        BETFNFashionSetup."NOS Proposal" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WGV600', 'Bundles', true, false, '600-0000', '600-9999');
        BETFNFashionSetup.Bundle := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'AVIS', 'Advices', true, false, 'ADV00001', '');
        BETFNFashionSetup.Advices := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'AVIS+', 'Posted Advices', true, false, 'ADVP00001', '');
        BETFNFashionSetup."Posted Advice Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WE_BUCH', 'Receipt Books', true, false, 'RB00000', '');
        BETFNFashionSetup."Receipt Book" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'VERTEILUNG', 'Distributions', true, false, 'VT00000', '');
        BETFNFashionSetup.Distributions := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ABSCHRIFT', 'Retail Price Reductions', true, false, 'AS00000', '');
        BETFNFashionSetup."Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ABSCHRIFT+', 'Posted Retail Price Reductions', true, false, 'GAS000000', '');
        BETFNFashionSetup."Posted Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'BONI', 'Gratifications', true, false, 'BO00000', '');
        BETFNFashionSetup.Gratifications := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'GBO', 'Posted Gratifications', true, false, 'GBO00001', 'GBO99999');
        BETFNFashionSetup."Posted Gratifications" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INVABSCH', 'Stocktakings', true, false, 'PP00000', '');
        BETFNFashionSetup.Stocktakings := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INVFACHKON', 'Stocktaking Bin Checks', true, false, 'FK00000', '');
        BETFNFashionSetup."Stocktaking Bin Check" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ETIKETTEN', 'Label Print Jobs', true, false, 'PJ00000001', '');
        BETFNFashionSetup."Label Print Job Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ZUTEILUNG', 'Allocations', true, false, 'ZT00000', '');
        BETFNFashionSetup.Allocations := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KORRSTORNO', 'Sales Order Corrections', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KORRSTO+', 'Posted Sales Order Corrections', true, false, 'GKS00001', '');
        BETFNFashionSetup."Posted Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'VKVERTEILE', 'Sales Distribution', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Distribution" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'UMSCHICHT', 'Restackings', true, false, 'UMSCHICHT00001', '');
        BETFNFashionSetup."Restacking Nos." := NoSeries.Code;
#pragma warning disable AL0432
        BETFNFashionSetup.Redistribution := NoSeries.Code;
#pragma warning restore AL0432

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ORDERVORSC', 'Order Proposals', true, false, 'OV000001', '');
        BETFNFashionSetup."Order Proposal Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ORDSPLIT', 'Order Splits', true, false, 'OS000001', '');
        BETFNFashionSetup."Delivery Distribution Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LAG-KORR', 'Logistic Corrections', true, false, 'LK000001', '');
        BETFNFashionSetup."Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LAG-KORR+', 'Posted Logistic Corrections', true, false, 'LKG00001', '');
        BETFNFashionSetup."Posted Logistic Corr. Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'L - FREIGHT', 'Freight Lists', true, false, 'LL0000001', '');
        BETFNFashionSetup."Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'L - FREIGHT+', 'Registered Freight Lists', true, false, 'RLL0000001', '');
        BETFNFashionSetup."Registered Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'COLLINVOIC', 'Collective Invoices', true, false, 'CI000001', '');
        BETFNFashionSetup."Collective Invoice Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'SCANNBELEG', 'Scan Checks', true, false, 'SB000001', '');
        BETFNFashionSetup."Scan Check Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'UMSSCAN', 'Restacking Scans', true, false, 'UMSSCAN00001', '');
        BETFNFashionSetup."Restacking Scan Nos." := NoSeries.Code;

        BETFNFashionSetup.Modify();

        // Warehouse Setup
        WarehouseSetup.Get();

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-EING', 'Wareneingang', true, false, 'EING000001', 'EING999999');
        WarehouseSetup."Whse. Receipt Nos." := 'LOG-EING';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-EING+', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup."Posted Whse. Receipt Nos." := 'LOG-EING+';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-AUSG', 'Gebuchter Wareneingang', true, false, 'GEWE000001', 'GEWE999999');
        WarehouseSetup."Whse. Ship Nos." := 'LOG-AUSG';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-AUSG+', 'Gebuchter Warenausgang', true, false, 'GEWA000001', 'GEWA999999');
        WarehouseSetup."Posted Whse. Shipment Nos." := 'LOG-AUSG+';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-EINL', 'Einlagerung', true, false, 'EINL000001', 'EINL999999');
        WarehouseSetup."Whse. Put-away Nos." := 'LOG-EINL';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-EINL+', 'Reg Einlagerung', true, false, 'REINL00001', 'REINL99999');
        WarehouseSetup."Registered Whse. Pick Nos." := 'LOG-EINL+';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-KOMM', 'Kommissionierung', true, false, 'KOMM000001', 'KOMM999999');
        WarehouseSetup."Whse. Pick Nos." := 'LOG-KOMM';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-KOMM+', 'Registr. Kommissionierung', true, false, 'REGK000001', 'REGK999999');
        WarehouseSetup."Whse. Movement Nos." := 'LOG-KOMM+';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-LPUML', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup."Registered Whse. Movement Nos." := 'LOG-LPUML';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LOG-LPUML+', 'Registr. Lagerpl.-Umlagerung', true, false, 'RELU000001', 'RELU999999');
        WarehouseSetup."Whse. Receipt Nos." := 'LOG-LPUML+';

        WarehouseSetup.Modify();

        // [edi]
        BETFNEDISetup.Get();

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INPRICAT', 'IN PRICAT', true, true, 'INPR00010', 'INPR99990');
        BETFNEDISetup."IN PRICAT-Nos." := 'INPRICAT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTPRICAT', 'OUT PRICAT', true, true, 'D00010', 'D99990');
        BETFNEDISetup."OUT PRICAT-Nos." := 'OUTPRICAT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTORDERS', 'OUT ORDERS', true, true, 'D00010', 'D99990');
        BETFNEDISetup."OUT ORDERS-Nos." := 'OUTORDERS';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'EVENT', 'EDI Events', true, true, 'D00010', 'D99990');
        BETFNEDISetup."Event Nos." := 'EVENT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INORDER', 'IN ORDER', true, true, '00010', '99990');
        BETFNEDISetup."IN ORDERS-Nos." := 'INORDER';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INSLSRPT', 'IN SLSRPT', true, true, '00010', '99990');
        BETFNEDISetup."IN SLSRPT-Nos." := 'INSLSRPT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INORDRSP', 'IN ORDRSP', true, true, '00010', '99990');
        BETFNEDISetup."IN ORDRSP-Nos." := 'INORDRSP';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ININVRPT', 'IN INVRPT', true, true, '00010', '99990');
        BETFNEDISetup."IN INVRPT-Nos." := 'ININVRPT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTORDRSP', 'OUT ORDRSP', true, true, '00010', '99990');
        BETFNEDISetup."OUT ORDRSP-Nos." := 'OUTORDRSP';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTDESADV', 'OUT DESADV', true, true, '00010', '99990');
        BETFNEDISetup."OUT DESADV-Nos." := 'OUTDESADV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'DESADV', 'DESADV', true, true, '00010', '99990');
        BETFNEDISetup."DESADV Message name" := 'DESADV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTINVOIC', 'OUT INVOIC', true, true, '00010', '99990');
        BETFNEDISetup."OUT INVOIC-Nos." := 'OUTINVOIC';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'INDESADV', 'IN DESADV', true, true, '00010', '99990');
        BETFNEDISetup."IN DESADV-Nos." := 'INDESADV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTSLSRPT', 'OUT SLSRPT', true, true, '00010', '99990');
        BETFNEDISetup."OUT SLSRPT-Nos." := 'OUTSLSRPT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ININVOIC', 'IN INVOIC', true, true, '00010', '99990');
        BETFNEDISetup."IN INVOIC-Nos." := 'ININVOIC';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'OUTINVRPT', 'OUT INVRPT', true, true, '00010', '99990');
        BETFNEDISetup."OUT INVRPT-Nos." := 'OUTINVRPT';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'SLSRPTEX', 'EDI SLSRPT Export', true, true, 'SRE00010', 'SRE99990');
        BETFNEDISetup."EDI Export Nos." := 'SLSRPTEX';

        BETFNEDISetup.Modify();

        // [commission]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PROV', 'Commission', true, false, 'P000001', '');
        BETFNCommissionSetup."Commission Nos." := 'PROV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PROVABR', 'Account Documents', true, false, 'PA000001', '');
        BETFNCommissionSetup."Account Document Nos." := 'PROVABR';

        BETFNCommissionSetup.Modify();

        // [pdm]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PDMCALC', 'PDM Calculations', true, true, 'PDMC00001', '');
        BETFNPDMSetup.Calculations := 'PDMCALC';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'EBESTM', 'Sample Purchase Orders', true, false, 'EKM00001', '');
        BETFNPDMSetup."Sample Orders" := 'EBESTM';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KOLL', 'Collections', true, true, '22/1-0001', '22/1-9999');
        BETFNPDMSetup.Collections := 'KOLL';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'MASSTAB', 'Admeasurement Scales.', true, false, 'MA-0001', '');
        BETFNPDMSetup."Admeasurement Scale Nos." := 'MASSTAB';
        BETFNPDMSetup."Prod. Admeasurement Scale Nos." := 'MASSTAB';

        BETFNPDMSetup.Modify();

        // [item-request]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ITEMREQUEST', 'Item Requests', true, false, 'IR0001', 'IR9999');
        BETFNItemRequestSetup."Item Request Nos." := 'ITEMREQUEST';
        BETFNItemRequestSetup.Modify();

        // [items]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG101', 'Skirts', true, true, '101-99000', '101-09999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG102', 'Blouses', true, true, '102-0000', '102-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG103', 'Pants', true, true, '103-0000', '103-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG104', 'Jenas', true, true, '104-0000', '104-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG105', 'Shorts, Bermuda, Capri', true, true, '105-0000', '105-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG106', 'Pullover', true, true, '106-0000', '106-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG107', 'Sweatshirt', true, true, '107-0000', '107-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG108', 'T-Shirt, Shirt', true, true, '108-0000', '108-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG109', 'Top, Longtop', true, true, '109-0000', '109-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG110', 'Vest', true, true, '110-0000', '110-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG111', 'Blazer', true, true, '111-0000', '111-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG112', 'Dress', true, true, '112-0000', '112-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG113', 'Costume', true, true, '113-0000', '113-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG114', 'Coat', true, true, '114-0000', '114-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG115', 'Pantsuit', true, true, '115-0000', '115-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG116', 'Jogging Suits', true, true, '116-0000', '116-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG118', 'Swimwear', true, true, '118-0000', '118-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG119', 'Underwear/Shapewear', true, true, '119-0000', '119-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG120', 'Belt', true, true, '120-0000', '120-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG121', 'Cloth', true, true, '121-0000', '121-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG122', 'Bag', true, true, '122-0000', '122-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG123', 'Ring', true, true, '123-0000', '123-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG124', 'Necklace', true, true, '124-0000', '124-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG125', 'Women''s Shoes', true, true, '125-0000', '125-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG126', 'Stockings, Socks', true, true, '126-0000', '126-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG201', 'Shoes', true, true, '201-0000', '201-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG202', 'Shirt', true, true, '202-0000', '202-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG203', 'Pants', true, true, '203-0000', '203-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG204', 'Jeans', true, true, '204-0000', '204-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG205', 'Jacket', true, true, '205-0000', '205-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG206', 'Pullover', true, true, '206-0000', '206-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG207', 'Sweatshirt', true, true, '207-0000', '207-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG208', 'T-Shirt, Shirt', true, true, '208-0000', '208-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG209', 'Blouson', true, true, '209-0000', '209-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG210', 'Vest', true, true, '210-0000', '210-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG211', 'Jacket, Blazer', true, true, '211-0000', '211-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG212', 'Suit', true, true, '212-0000', '212-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG214', 'Coat', true, true, '214-0000', '214-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG216', 'Jogging Suit', true, true, '216-0000', '216-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG218', 'Swimwear', true, true, '218-0000', '218-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG220', 'Belt', true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG221', 'Scarves', true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG222', 'Glove', true, true, '220-0000', '220-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG230', 'Tie', true, true, '230-0000', '230-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'WG290', 'Optics', true, true, '230-0000', '230-9999');
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'FN-ARTIKEL', 'Fashion Items', true, true, '5000000', '');

        // [purchase]

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'E-BEST', 'Bestellung', true, false, 'EBEST000001', '');

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'E-LIEF', 'Einkaufslieferung', true, false, 'ELIEF000001', '');

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'E-RG', 'Einkaufsrechnung', true, false, 'ERG000001', '');

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'E-RG+', 'Gebuchte Einkaufsrechnung', true, false, 'ERG+00001', '');

        // [vat]

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'EXPORT', 'Export', true, false, 'Exp000001', '');

        // [sales]

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'V-AUFTR', 'Verkaufauftrag', true, false, 'VAUFTR000001', '');

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'V-LIEF', 'Verkaufslieferung', true, false, 'VLIEF000001', '');

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'V-RG', 'Verkaufsrechnung', true, false, 'VRG000001', '');

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'V-RG+', 'Gebuchte Verkaufsrechnung', true, false, 'VRG+00001', '');

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'V-ANGEB', 'Verkaufsangebot', true, false, 'VANGEB000001', '');
    end;

    local procedure CreateVATPostingGroupNoSeries()
    var
        VATBusPostingGroup: Record "VAT Business Posting Group";
        VATProdPostingGroup: Record "VAT Product Posting Group";
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        if not VATBusPostingGroup.Get('EXPORT') then begin
            VATBusPostingGroup.Init();
            VATBusPostingGroup.Code := 'EXPORT';
            VATBusPostingGroup.Description := 'Export';
            VATBusPostingGroup.Insert(true);
        end;

        if not VATProdPostingGroup.Get('MWST.19') then begin
            VATProdPostingGroup.Init();
            VATProdPostingGroup.Code := 'MWST.19';
            VATProdPostingGroup.Description := '19% VAT';
            VATProdPostingGroup.Insert(true);
        end;

        if not VATProdPostingGroup.Get('MWST.7') then begin
            VATProdPostingGroup.Init();
            VATProdPostingGroup.Code := 'MWST.7';
            VATProdPostingGroup.Description := '7% VAT';
            VATProdPostingGroup.Insert(true);
        end;

        if not VATPostingSetup.Get('EXPORT', 'MWST.19') then begin
            VATPostingSetup.Init();
            VATPostingSetup."VAT Bus. Posting Group" := 'EXPORT';
            VATPostingSetup."VAT Prod. Posting Group" := 'MWST.19';
            VATPostingSetup.Insert(true);
        end;

        if not VATPostingSetup.Get('INLAND', 'MWST.19') then begin
            VATPostingSetup.Init();
            VATPostingSetup."VAT Bus. Posting Group" := 'INLAND';
            VATPostingSetup."VAT Prod. Posting Group" := 'MWST.19';
            VATPostingSetup.Insert(true);
        end;

    end;

    /// <summary>
    /// Fills Nos. in Purchases and Payables Setup
    /// </summary>
    local procedure PurchaseAndPayablesNoSeries()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup."Order Nos." := 'E-BEST';
        PurchasesPayablesSetup."Price List Nos." := 'PRICELIST';
        PurchasesPayablesSetup."Posted Receipt Nos." := 'E-LIEF';
        PurchasesPayablesSetup."Invoice Nos." := 'E-RG';
        PurchasesPayablesSetup."Posted Invoice Nos." := 'E-RG+';
        PurchasesPayablesSetup.Modify();
    end;

    /// <summary>
    /// Fills Item Nos. in Innventory Setup
    /// </summary>
    local procedure InventorySetupNoSeries()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        InventorySetup.Get();
        InventorySetup."Item Nos." := 'FN-ARTIKEL';
        InventorySetup."Phys. Invt. Order Nos." := 'INVENTUR';
        InventorySetup."Posted Phys. Invt. Order Nos." := 'INVENTUR+';
        InventorySetup.Modify();
    end;

    /// <summary>
    /// Fills Nos. in Sales and Receivables Setup
    /// </summary>
    local procedure SalesAndReceivablesNoSeries()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Order Nos." := 'V-AUFTR';
        SalesReceivablesSetup."Posted Shipment Nos." := 'V-LIEF';
        SalesReceivablesSetup."Invoice Nos." := 'V-RG';
        SalesReceivablesSetup."Posted Invoice Nos." := 'V-RG+';
        SalesReceivablesSetup."Quote Nos." := 'V-ANGEB';
        SalesReceivablesSetup."Price List Nos." := 'PRICELIST';
        SalesReceivablesSetup.Modify();
    end;
}
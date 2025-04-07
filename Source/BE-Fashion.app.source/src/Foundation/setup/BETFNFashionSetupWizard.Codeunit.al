/// <summary>
/// Codeunit BE-terna Fashion Wizard (ID 5079275).
/// [setup]
/// </summary>
codeunit 5079275 "BET FN Fashion Setup Wizard"
{
    Access = Public;

    var
        BETFNWizardNotif: Notification;
        SetupTxt: Label 'Set up BE-terna Fashion';

    /// <summary>
    /// RegistrySetupWizard.
    /// </summary>
    procedure RegistrySetupWizard()
    var
        AssistedSetup: Codeunit "Guided Experience";
        Language: Codeunit Language;
        CurrentGlobalLanguage: Integer;
    begin
        CurrentGlobalLanguage := GlobalLanguage();
        AssistedSetup.InsertAssistedSetup(SetupTxt, SetupTxt, SetupTxt, 5, ObjectType::Page, Page::"BET FN Fashion Setup Wizard",
        "Assisted Setup Group"::"BET FN Setup BEFashion", '', "Video Category"::Uncategorized, '');
        GlobalLanguage(Language.GetDefaultApplicationLanguageId());
        AssistedSetup.AddTranslationForSetupObjectDescription(Enum::"Guided Experience Type"::"Assisted Setup", ObjectType::Page, Page::"BET FN Fashion Setup Wizard", Language.GetDefaultApplicationLanguageId(), SetupTxt);
        GlobalLanguage(CurrentGlobalLanguage);
    end;

    /// <summary>
    /// OpenWizard.
    /// </summary>
    /// <param name="Runmode">Boolean.</param>
    procedure OpenWizard(Runmode: Boolean)
    begin
        if Runmode = true then
            Page.RunModal(Page::"BET FN Fashion Setup Wizard")
        else begin
            //BETFNWizardNotif.Id('BET FN Fashion Setup Wizard Notification ID');
            BETFNWizardNotif.Message('Do you need help setting up BE-terna Fashion?');
            BETFNWizardNotif.AddAction('Go to setup wizard', Codeunit::"BET FN Fashion Setup Wizard", 'OpenWizardNotif');
            BETFNWizardNotif.Send();
        end;

    end;

    /// <summary>
    /// OpenWizardNotif.
    /// </summary>
    /// <param name="Notif">Notification.</param>
    procedure OpenWizardNotif(Notif: Notification)
    begin
        Page.RunModal(Page::"BET FN Fashion Setup Wizard");
    end;

    /// <summary>
    /// StepOneSettingsTurn.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CreateMasterDataDefaultSettings(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Use FN Item Variant" := Checkstatus;
        BETFNFashionSetup."Division used" := Checkstatus;
        BETFNFashionSetup."Main Waregroups used" := Checkstatus;
        BETFNFashionSetup."Use Item Category" := Checkstatus;
        BETFNFashionSetup."Brands used" := Checkstatus;
        BETFNFashionSetup."Use Colour Seasons" := Checkstatus;

        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// CreateFNItemHierarchy.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure CreateFNItemHierarchy(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Division used" := Checkstatus;
        BETFNFashionSetup."Main Waregroups used" := Checkstatus;
        BETFNFashionSetup."Use Item Category" := Checkstatus;
    end;

    /// <summary>
    /// SetUseFNItemVariant.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetUseFNItemVariant(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Use FN Item Variant" := Checkstatus;
    end;

    /// <summary>
    /// SetUseBrands.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetUseBrands(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Brands used" := Checkstatus;
    end;

    /// <summary>
    /// SetUseColourSeasons.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetUseColourSeasons(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Use Colour Seasons" := Checkstatus;
    end;

    /// <summary>
    /// StepTwoSettingsTurn.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure CreatePurchaseDefaultSettings(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Check PO Exp. Rec. Date" := Checkstatus;
        BETFNFashionSetup."Check PO Order Date" := Checkstatus;
        BETFNFashionSetup."Check Purch Doc. Ret. Reason" := Checkstatus;

        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// SetUseOrderTypePurchase.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    [Obsolete('#34316: Function contains only a field, which would be removed in the furure.', '25.1')]
    procedure SetUseOrderTypePurchase(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Use Order Type (Variable) Pur." := Checkstatus;
    end;

    /// <summary>
    /// SetCheckPOExpRecDate.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetCheckPOExpRecDate(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Check PO Exp. Rec. Date" := Checkstatus;
    end;

    /// <summary>
    /// SetCheckPOOrderDate.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetCheckPOOrderDate(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Check PO Order Date" := Checkstatus;
    end;

    /// <summary>
    /// SetCheckPurchDocRetReason.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetCheckPurchDocRetReason(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Check Purch Doc. Ret. Reason" := Checkstatus;
    end;

    /// <summary>
    /// StepThreeSettingsTurn.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure CreateSalesDefaultSettings(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Use Order Type (Variable) Sal." := Checkstatus;
        BETFNFashionSetup."Check Sales Doc. Ret. Reason" := Checkstatus;
        BETFNFashionSetup."Check Sales Doc. Unit Price" := Checkstatus;
        BETFNFashionSetup."Check Whse. Ship. Status" := Checkstatus;
        BETFNFashionSetup."Check Whse. Ship Ship. Agent" := Checkstatus;

        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// SetUseOrderTypeSales.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetUseOrderTypeSales(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Use Order Type (Variable) Sal." := Checkstatus;
    end;

    /// <summary>
    /// SetCheckSalesDocRetReason.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetCheckSalesDocRetReason(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Check Sales Doc. Ret. Reason" := Checkstatus;
    end;

    /// <summary>
    /// SetCheckSalesDocUnitPrice.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetCheckSalesDocUnitPrice(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Check Sales Doc. Unit Price" := Checkstatus;
    end;

    /// <summary>
    /// SetCheckWhseShipStatus.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetCheckWhseShipStatus(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Check Whse. Ship. Status" := Checkstatus;
    end;

    /// <summary>
    /// SetCheckWhseShipAgent.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetCheckWhseShipAgent(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Check Whse. Ship Ship. Agent" := Checkstatus;
    end;

    /// <summary>
    /// StepFourSettingsTurn.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    [Obsolete('#27531 Replaced with demo data module', '22.5')]
    procedure CreateOrderTypeSales(Checkstatus: Boolean)
    var
        BETFNOrderType: Record "BET FN Order Type";
    begin
        //Creation of New Records, if Checkstatus is true
        if not Checkstatus then
            exit;

        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SAMPLE', 'Musterlieferung an Kunden', false, false);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SOFORT', 'Sofortauftrag', true, false);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'PREORDER', 'Vororder', false, false);

    end;

    /// <summary>
    /// CreateOrderTypePurchase.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    [Obsolete('#27531 Replaced with demo data module', '22.5')]
    procedure CreateOrderTypePurchase(Checkstatus: Boolean)
    var
        BETFNOrderType: Record "BET FN Order Type";
    begin
        //Creation of New Records, if Checkstatus is true
        if not Checkstatus then
            exit;

        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'SAMPLE', 'Musterlieferung an Kunden', false, false);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'SOFORT', 'Sofortauftrag', true, false);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);
    end;

    /// <summary>
    /// CreateOrderType.
    /// </summary>
    /// <param name="BETFNOrderType">VAR Record "BET FN Order Type".</param>
    /// <param name="OrderTypeType">Option Purchase,Sale.</param>
    /// <param name="OrdTypeCode">Code[10].</param>
    /// <param name="Description">Text[30].</param>
    /// <param name="CheckAvail">Boolean.</param>
    /// <param name="CheckSeasCol">Boolean.</param>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; OrderTypeType: Option Purchase,Sale; OrdTypeCode: Code[10]; Description: Text[30]; CheckAvail: Boolean; CheckSeasCol: Boolean)
    begin
        if not BETFNOrderType.Get(OrderTypeType, OrdTypeCode) then begin
            BETFNOrderType.Init();
            BETFNOrderType.Code := OrdTypeCode;
            BETFNOrderType.Description := Description;
            BETFNOrderType.Type := OrderTypeType;
            BETFNOrderType."Check Availability" := CheckAvail;
            BETFNOrderType."Check Season Colours" := CheckSeasCol;
            BETFNOrderType.Insert();
        end;
    end;

    /// <summary>
    /// TestCreateNumberSeries.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure CreateDefaultNumberSeries(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    var
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        NoSeries: Record "No. Series";
    begin
        if not Checkstatus then
            exit;

        //left dependency side //adding Number series to list //Set default code for fields, left side.
        CreateNoSeriesCode(NoSeries, 'G-IDNR', 'Nummernserie Gruppenidentnummern', true, false, '1000000', '');
        BETFNFashionSetup."Tracking Code Group Ident" := CopyStr(NoSeries.Code, 1, MaxStrLen(BETFNFashionSetup."Tracking Code Group Ident"));
        BETFNFashionSetup."Group Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'E-IDNR', 'Nummernserie Einzelidentnummern', true, false, '20000000', '');
        BETFNFashionSetup."Tracking Code Single Ident" := CopyStr(NoSeries.Code, 1, MaxStrLen(BETFNFashionSetup."Tracking Code Single Ident"));
        BETFNFashionSetup."Single Ident Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'EAN', 'Nummernserie EAN-Codes', true, false, '200000000000', '299999999999');
        BETFNFashionSetup."EAN Codes" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PRODPLAN', 'Nummernserie PRODPLAN', true, false, 'PP00000', '');
        BETFNFashionSetup.Productplanning := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KOMMRECH', 'Nummernserie KOMMRECH', true, false, 'PP00000', '');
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
        CreateNoSeriesCode(NoSeries, 'PACKSCAN', 'Nummernserie Paket Scans', true, false, 'PS00001', '');
        BETFNFashionSetup."Package Scan Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'NOS', 'NOS VORSCHLÄGE', true, false, 'NOSV00001', '');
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
        CreateNoSeriesCode(NoSeries, 'VERTEILUNG', 'Nummernserie VERTEILUNG', true, false, 'VT00000', '');
        BETFNFashionSetup.Distributions := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ABSCHRIFT', 'Nummernserie ABSCHRIFT', true, false, 'AS00000', '');
        BETFNFashionSetup."Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ABSCHRIFT+', 'Gebuchte Abschriften', true, false, 'GAS000000', '');
        BETFNFashionSetup."Posted Retail Price Reductions" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'BONI', 'Nummernserie BONI', true, false, 'BO00000', '');
        BETFNFashionSetup.Gratifications := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'GBO', 'Geb. Bonusbelege', true, false, 'GBO00001', 'GBO99999');
        BETFNFashionSetup."Posted Gratifications" := NoSeries.Code;

        //right dependency side //Set default code for fields, right side.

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
        CreateNoSeriesCode(NoSeries, 'KORRSTORNO', 'Nummernserie KORRSTORNO', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'KORRSTO+', 'Nummernserie Geb. Korrekturbelege', true, false, 'GKS00001', '');
        BETFNFashionSetup."Posted Sales Order Corrections" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'VKVERTEILE', 'Nummernserie VKVERTEILE', true, false, 'KS00000', '');
        BETFNFashionSetup."Sales Distribution" := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'UMSCHICHT', 'Nummernserie UMSCHICHT', true, false, 'UMSCHICHT00001', '');
        BETFNFashionSetup."Restacking Nos." := NoSeries.Code;
        BETFNFashionSetup."Reg. Inv. Restacking Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'RÜCKZUG', 'Nummerserie Rückzüge', true, false, 'RZ000000001', '');
        BETFNFashionSetup."Pull Back Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LIEFERKETT', '', true, false, 'L000001', '');
        BETFNFashionSetup."Process Chain Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ORDERVORSC', 'Order Vorschlag', true, false, 'OV000001', '');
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
        CreateNoSeriesCode(NoSeries, 'L - FREIGHT', 'Ladeliste Logistik', true, false, '', '');
        BETFNFashionSetup."Freight List Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'L - FREIGHT+', 'Ladeliste Registriert Logistik', true, false, '', '');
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

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'LAGBEW', 'Nummernserie Lagerbewertungen', true, false, 'LBW000001', '');
        BETFNFashionSetup."Inventory Valuation Nos." := NoSeries.Code;

        // [intercompany]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'ICORDERS', 'Intercompanyauftrag', true, false, 'IC00001', '');
        BETFNFashionSetup."IC Order Nos." := NoSeries.Code;


        // [commission]
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Insert();
        end;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PROV', 'Provision', true, false, 'P000001', '');
        BETFNCommissionSetup."Commission Nos." := 'PROV';

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'PROVABR', 'Provisionsabrechnung', true, false, 'PA000001', '');
        BETFNCommissionSetup."Account Document Nos." := 'PROVABR';

        BETFNCommissionSetup.Modify();

        // [pdm]
        if not BETFNPDMSetup.Get() then begin
            BETFNPDMSetup.Init();
            BETFNPDMSetup.Insert();
        end;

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

        // [deficiency]
        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'DEFIC', 'Nummernserie Mängelliste', true, false, 'DEFIC00001', '');
        BETFNFashionSetup."Deficiency Nos." := NoSeries.Code;

        Clear(NoSeries);
        CreateNoSeriesCode(NoSeries, 'DEFICTMPLT', 'Nummernserie Mängellisten Vorlagen', true, false, 'DEFICT0001', '');
        BETFNFashionSetup."Deficiency Tmplt Nos." := NoSeries.Code;
    end;

    /// <summary>
    /// LogisticsDefaultSettings.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure CreateLogisticsDefaultSettings(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    var
        WarehouseSetup: Record "Warehouse Setup";
    begin
        BETFNFashionSetup."Complete Whse. Receipts" := Checkstatus;
        BETFNFashionSetup."Complete Whse. Shipment" := Checkstatus;
        BETFNFashionSetup."Init. Whse. Qty. to Ship" := Checkstatus;
        BETFNFashionSetup."Negativ Inventory allowed" := Checkstatus;
        BETFNFashionSetup."Post direct Transfer with FN" := Checkstatus;
        BETFNFashionSetup."Complete Transfer Order" := Checkstatus;
        BETFNFashionSetup."Reduction realized by transfer" := Checkstatus;

        BETFNFashionSetup.Modify();

        if not WarehouseSetup.Get() then begin
            WarehouseSetup.Init();
            WarehouseSetup.Insert();
        end;

        WarehouseSetup."Receipt Posting Policy" := WarehouseSetup."Receipt Posting Policy"::"Stop and show the first posting error";
        WarehouseSetup."Shipment Posting Policy" := WarehouseSetup."Shipment Posting Policy"::"Stop and show the first posting error";
        WarehouseSetup.Modify();
    end;

    /// <summary>
    /// CompleteWhseDocuments.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure CompleteWhseDocuments(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Complete Whse. Receipts" := Checkstatus;
        BETFNFashionSetup."Complete Whse. Shipment" := Checkstatus;
        BETFNFashionSetup."Complete Transfer Order" := Checkstatus;
    end;

    /// <summary>
    /// SetInitWhseQtyToShip.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetInitWhseQtyToShip(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Init. Whse. Qty. to Ship" := Checkstatus;
    end;

    /// <summary>
    /// SetNegativInventoryAllowed.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetNegativInventoryAllowed(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Negativ Inventory allowed" := Checkstatus;
    end;

    /// <summary>
    /// SetPostDirectTransferWithFN.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetPostDirectTransferWithFN(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Post direct Transfer with FN" := Checkstatus;
    end;

    /// <summary>
    /// SetReductionRealizedByTransfer.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    /// <param name="BETFNFashionSetup">VAR Record "BET FN Fashion Setup".</param>
    procedure SetReductionRealizedByTransfer(Checkstatus: Boolean; var BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
        BETFNFashionSetup."Reduction realized by transfer" := Checkstatus;
    end;

    /// <summary>
    /// SetPostingPolicies.
    /// </summary>
    /// <param name="Checkstatus">Boolean.</param>
    procedure SetPostingPolicies(Checkstatus: Boolean)
    var
        WarehouseSetup: Record "Warehouse Setup";
    begin
        if Checkstatus then begin
            if not WarehouseSetup.Get() then begin
                WarehouseSetup.Init();
                WarehouseSetup.Insert();
            end;

            WarehouseSetup."Receipt Posting Policy" := WarehouseSetup."Receipt Posting Policy"::"Stop and show the first posting error";
            WarehouseSetup."Shipment Posting Policy" := WarehouseSetup."Shipment Posting Policy"::"Stop and show the first posting error";
            WarehouseSetup.Modify();
        end;
    end;

    /// <summary>
    /// CreateNoSeriesLine.
    /// </summary>
    /// <param name="NoSeriesLine">VAR Record "No. Series Line".</param>
    /// <param name="SeriesCode">Code[20].</param>
    /// <param name="StartingNo">Code[20].</param>
    /// <param name="EndingNo">Code[20].</param>
    procedure CreateNoSeriesLine(var NoSeriesLine: Record "No. Series Line"; SeriesCode: Code[20]; StartingNo: Code[20]; EndingNo: Code[20])
    var
        RecRef: RecordRef;
    begin
        NoSeriesLine.Init();
        NoSeriesLine.Validate("Series Code", SeriesCode);
        RecRef.GetTable(NoSeriesLine);
        NoSeriesLine.Validate("Line No.", GetNewLineNo(RecRef, NoSeriesLine.FieldNo("Line No.")));

        if StartingNo = '' then
            NoSeriesLine.Validate("Starting No.", PadStr(InsStr(SeriesCode, '00000000', 3), 10))
        else
            NoSeriesLine.Validate("Starting No.", StartingNo);

        if EndingNo = '' then
            NoSeriesLine.Validate("Ending No.", PadStr(InsStr(SeriesCode, '99999999', 3), 10))
        else
            NoSeriesLine.Validate("Ending No.", EndingNo);

        NoSeriesLine.Insert(true)
    end;

    /// <summary>
    /// CreateNoSeriesCode.
    /// </summary>
    /// <param name="NoSeries">VAR Record "No. Series".</param>
    /// <param name="NoSeriesCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
    /// <param name="DefaultNos">Boolean.</param>
    /// <param name="ManualNos">Boolean.</param>
    /// <param name="StartingNo">Code[20].</param>
    /// <param name="EndingNo">Code[20].</param>
    procedure CreateNoSeriesCode(var NoSeries: Record "No. Series"; NoSeriesCode: Code[20]; Description: Text[100]; DefaultNos: Boolean; ManualNos: Boolean; StartingNo: Code[20]; EndingNo: Code[20])
    var
        NoSeriesLine: Record "No. Series Line";
    begin
        if not NoSeries.Get(NoSeriesCode) then begin
            NoSeries.Init();
            NoSeries.Validate(Code, NoSeriesCode);
            NoSeries.Description := Description;
            NoSeries.Validate("Default Nos.", DefaultNos);
            NoSeries.Validate("Manual Nos.", ManualNos);
            NoSeries.Insert(true);
            CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, StartingNo, EndingNo);
        end;
    end;

    /// <summary>
    /// GetNewLineNo.
    /// </summary>
    /// <param name="RecRef">RecordRef.</param>
    /// <param name="FieldNo">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure GetNewLineNo(RecRef: RecordRef; FieldNo: Integer): Integer
    var
        RecRef2: RecordRef;
        FieldRef: FieldRef;
        FieldRef2: FieldRef;
        LineNumberFound: Boolean;
        FieldCount: Integer;
        KeyRef: KeyRef;
        ProcessErr: Label 'Proccess couldn''t be finished, key error.';
    begin
        // Find the value of Line No. for a new line in the Record passed as Record Ref.
        // 1. It is assumed that the field passed is part of the primary key.
        // 2. It is assumed that all the primary key fields except Line No. field are already validated on the record.
        RecRef2.Open(RecRef.Number, false, CompanyName);
        KeyRef := RecRef.KeyIndex(1);  // The Primary Key always has index as 1.
        for FieldCount := 1 to KeyRef.FieldCount do begin
            FieldRef := KeyRef.FieldIndex(FieldCount);
            if FieldRef.Number <> FieldNo then begin
                FieldRef2 := RecRef2.Field(FieldRef.Number);
                FieldRef2.SetRange(FieldRef.Value);  // Set filter on fields other than Line No with value as filled in on RecRef.
            end else
                LineNumberFound := true;
        end;

        if not LineNumberFound then begin
            FieldRef := RecRef2.Field(FieldNo);
            Error(ProcessErr);
        end;

        if RecRef2.FindLast() then begin
            FieldRef := RecRef2.Field(FieldNo);
            FieldCount := FieldRef.Value;
        end else
            FieldCount := 0;
        exit(FieldCount + 10000);  // Add 10000 to the last Line No.
    end;
}

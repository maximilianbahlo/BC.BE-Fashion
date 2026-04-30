namespace BeTerna.Fashion.Demo.Pricing;

using Microsoft.Sales.Pricing;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240935 "Create Customer Price Group"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = RM,
        tabledata "Customer Discount Group" = RI,
        tabledata "Customer Price Group" = rimd;

    var
        CustomerPriceGroupGlobal: Record "Customer Price Group";
        CustomerDiscountGroupGlobal: Record "Customer Discount Group";
        PricingLabels: Codeunit "Pricing Labels";
        InventoryLabelMgmt: Codeunit "Inventory General Label Mgmt";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin

        //Customer Discount Groups
        CreateCustomerDiscountGroupRetailDisc();

        //Customer Price Groups
        CreateRetailDE();


        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        //Customer Price Groups
        CreateOnlineShopAT();
        CreateOnlineShopCH();
        CreateOnlineShopDE();
        CreateOutletAT();
        CreateOutletCH();
        CreateOutletDE();
        CreateRetailTradeGermany();
        CreateRetailAT();
        CreateRetailCH();
        CreateWholesaleGermany();
        CreateWholesaleAustria();
        CreateWholesaleSwitzerland();
        CreateWholesaleGreatBritain();

    end;

    //Customer Price Groups
    procedure CreateOnlineShopAT(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetOnlineShopATTok(), PricingLabels.GetOnlineShopAustriaLbl(), '', '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateOnlineShopCH(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetOnlineShopCHTok(), PricingLabels.GetOnlineShopSwitzerlandLbl(), PricingLabels.GetCHFTok(), '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateOnlineShopDE(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetOnlineShopDETok(), PricingLabels.GetOnlineShopGermanyLbl(), '', '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateOutletAT(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetOutletATTok(), PricingLabels.GetOutletATLbl(), '', '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateOutletCH(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetOutletCHTok(), PricingLabels.GetOutletCHLbl(), PricingLabels.GetCHFTok(), '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateOutletDE(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetOutletDETok(), PricingLabels.GetOutletDELbl(), '', '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateRetailTradeGermany(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetRetailLbl(), PricingLabels.GetRetailTradeGermanyLbl(), '', InventoryLabelMgmt.GetInlandLbl(), false, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateRetailAT(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetRetailATTok(), PricingLabels.GetRetailATLbl(), '', '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateRetailCH(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetRetailCHTok(), PricingLabels.GetRetailCHLbl(), PricingLabels.GetCHFTok(), '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateRetailDE(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetRetailDETok(), PricingLabels.GetRetailDELbl(), '', '', true, true, true);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateWholesaleGermany(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetWholesaleTok(), PricingLabels.GetWholesaleGermanyLbl(), '', '', true, true, false);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateWholesaleAustria(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetWholesaleATTok(), PricingLabels.GetWholesaleAustriaLbl(), '', '', true, true, false);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateWholesaleSwitzerland(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetWholesaleCHTok(), PricingLabels.GetWholesaleSwitzerlandLbl(), PricingLabels.GetCHFTok(), '', true, true, false);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    procedure CreateWholesaleGreatBritain(): Code[10]
    begin
        Clear(CustomerPriceGroupGlobal);
        CreateCustomerPriceGroups(CustomerPriceGroupGlobal, PricingLabels.GetWholesaleGBTok(), PricingLabels.GetWholesaleGreatBritainLbl(), '', '', true, true, false);
        exit(CustomerPriceGroupGlobal.Code);
    end;

    //Customer Discount Groups
    procedure CreateCustomerDiscountGroupRetailDisc(): Code[20]
    begin
        Clear(CustomerDiscountGroupGlobal);
        CreateCustomerDiscGroup(CustomerDiscountGroupGlobal, PricingLabels.GetRetailLbl(), PricingLabels.GetRetailDiscLbl());
        exit(CustomerDiscountGroupGlobal.Code);
    end;

    local procedure CreateCustomerPriceGroups(var CustomerPriceGroup: Record "Customer Price Group"; Code: Code[10]; Description: Text[100]; CurrencyCode: Code[10]; VATProdPostGrPrice: Code[10]; AllowInvoiceDisc: Boolean; AllowLineDisc: Boolean; PriceInclVAT: Boolean)
    begin
        if CustomerPriceGroup.Get(Code) then
            exit;
        CustomerPriceGroup.Init();
        CustomerPriceGroup.Validate(Code, Code);
        CustomerPriceGroup.Validate(Description, Description);
        CustomerPriceGroup.Validate("Price Includes VAT", PriceInclVAT);
        CustomerPriceGroup.Validate("Allow Invoice Disc.", AllowInvoiceDisc);
        CustomerPriceGroup.Validate("Allow Line Disc.", AllowLineDisc);
        if VATProdPostGrPrice <> '' then
            CustomerPriceGroup.Validate("VAT Bus. Posting Gr. (Price)", VATProdPostGrPrice);
        CustomerPriceGroup.Insert(true);

        if CurrencyCode <> '' then
            CustomerPriceGroup."BET FN Currency Code" := CurrencyCode;
        CustomerPriceGroup.Modify(true);
    end;


    local procedure CreateCustomerDiscGroup(var CustomerDiscountGroup: Record "Customer Discount Group"; Code: Code[20]; Description: Text[100])
    begin
        if CustomerDiscountGroup.Get(Code) then
            exit;
        CustomerDiscountGroup.Init();
        CustomerDiscountGroup.Validate(Code, Code);
        CustomerDiscountGroup.Validate(Description, Description);
        CustomerDiscountGroup.Insert(true);
    end;
}

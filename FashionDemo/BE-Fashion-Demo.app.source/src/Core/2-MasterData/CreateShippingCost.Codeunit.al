namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;

codeunit 5241205 "Create Shipping Cost"
{
    Access = Internal;

    Permissions = tabledata "BET FN Ship. Cost" = ri;

    var
        BETFNShippingCostGlobal: Record "BET FN Ship. Cost";
        CountryRegionModule: Codeunit "Country/Region";
        ShippingLabels: Codeunit "Shipping Labels";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateDEShippingCost1();
        CreateDEShippingCost2();
        CreateDEShippingCost3();
        CreateDEShippingCost4();
        CreateDEShippingCost5();
        CreateDEShippingCost6();
        CreateDEShippingCost7();
        CreateDEShippingCost8();
        CreateDEShippingCost9();
        CreateDEShippingCost10();
        CreateDEShippingCost11();
        Create080ShippingCost1();
        Create080ShippingCost2();
        Create080ShippingCost3();
        Create080ShippingCost4();
        Create080ShippingCost5();
        Create080ShippingCost6();
        Create081ShippingCost1();
        Create081ShippingCost2();
        Create081ShippingCost3();
        Create081ShippingCost4();
        Create081ShippingCost5();
        Create081ShippingCost6();
    end;

    procedure CreateDEShippingCost1() ShippingCostCodes: List of [Code[30]]
    var

    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Weight, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 5.0, '', 3.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost2() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Weight, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 7.0, '', 5.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost3() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Weight, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 9.0, '', 8.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost4() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Weight, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 20.0, '', 10.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost5() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Weight, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 30.0, '', 20.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost6() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Volume, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 0.2, '', 1.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost7() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Volume, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 0.4, '', 2.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost8() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Volume, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 0.6, '', 3.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost9() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Volume, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 1.0, '', 5.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost10() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Volume, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 1.5, '', 6.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure CreateDEShippingCost11() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::Volume, ShippingLabels.GetUPSTok(), '', '', CountryRegionModule.CreateGermany(), 2.0, '', 7.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create080ShippingCost1() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit080Tok(), CountryRegionModule.CreateGermany(), 3.0, '', 5.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create080ShippingCost2() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit080Tok(), CountryRegionModule.CreateGermany(), 5.0, '', 7.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create080ShippingCost3() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit080Tok(), CountryRegionModule.CreateGermany(), 8.0, '', 9.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create080ShippingCost4() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit080Tok(), CountryRegionModule.CreateGermany(), 10.0, '', 15.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create080ShippingCost5() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit080Tok(), CountryRegionModule.CreateGermany(), 15.0, '', 16.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create080ShippingCost6() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit080Tok(), CountryRegionModule.CreateGermany(), 20.0, '', 25.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create081ShippingCost1() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit081Tok(), CountryRegionModule.CreateGermany(), 3.0, '', 5.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create081ShippingCost2() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit081Tok(), CountryRegionModule.CreateGermany(), 5.0, '', 7.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create081ShippingCost3() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit081Tok(), CountryRegionModule.CreateGermany(), 8.0, '', 9.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create081ShippingCost4() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit081Tok(), CountryRegionModule.CreateGermany(), 10.0, '', 15.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create081ShippingCost5() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit081Tok(), CountryRegionModule.CreateGermany(), 15.0, '', 16.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;

    procedure Create081ShippingCost6() ShippingCostCodes: List of [Code[30]]
    begin
        Clear(BETFNShippingCostGlobal);
        CreateShippingCost(BETFNShippingCostGlobal, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", ShippingLabels.GetUPSTok(), '', ShippingLabels.GetShippingUnit081Tok(), CountryRegionModule.CreateGermany(), 20.0, '', 25.00, '', 0);

        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Type of Calculation"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Agent Service Code");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Shipping Unit");
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Country Code");
        ShippingCostCodes.Add(Format(BETFNShippingCostGlobal."Weightto/Volumeto/No.ofShUnit"));
        ShippingCostCodes.Add(BETFNShippingCostGlobal."Currency Code");
    end;


    // TODO: Replace Option with Enum once "BET FN Ship. Cost"."Inland/Abroad" is migrated to Enum in the main app (LC0088)
#pragma warning disable LC0088
    local procedure CreateShippingCost(var BETFNShippingCost: Record "BET FN Ship. Cost"; TypeOfCalculation: Enum "BET FN Type of Calculation"; ShippingAgentCode: Code[20];
    ShippingAgentServiceCode: Code[10]; ShippingUnit: Code[10]; CountryCode: Code[10]; "Weightto/Volumeto/No.ofShUnit": Decimal; CurrencyCode: Code[10];
    Costs: Decimal; Description: Text[30]; "Inland/Abroad": Option)
#pragma warning restore LC0088
    begin
        if BETFNShippingCost.Get(TypeOfCalculation, ShippingAgentCode, ShippingAgentServiceCode, ShippingUnit, CountryCode, "Weightto/Volumeto/No.ofShUnit", CurrencyCode) then
            exit;
        BETFNShippingCost.Init();
        BETFNShippingCost.Validate("Type of Calculation", TypeOfCalculation);
        BETFNShippingCost.Validate("Shipping Agent Code", ShippingAgentCode);
        if ShippingAgentServiceCode <> '' then
            BETFNShippingCost.Validate("Shipping Agent Service Code", ShippingAgentServiceCode);
        if ShippingUnit <> '' then
            BETFNShippingCost.Validate("Shipping Unit", ShippingUnit);
        BETFNShippingCost.Validate("Country Code", CountryCode);
        BETFNShippingCost.Validate("Weightto/Volumeto/No.ofShUnit", "Weightto/Volumeto/No.ofShUnit");
        if CurrencyCode <> '' then
            BETFNShippingCost.Validate("Currency Code", CurrencyCode);
        BETFNShippingCost.Validate(Costs, Costs);
        BETFNShippingCost.Validate(Description, Description);
        BETFNShippingCost.Validate("Inland/Abroad", "Inland/Abroad");
        BETFNShippingCost.Insert(true);
    end;

}
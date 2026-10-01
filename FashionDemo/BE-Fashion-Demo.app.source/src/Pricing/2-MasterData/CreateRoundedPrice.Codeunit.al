namespace BeTerna.Fashion.Demo.Pricing;

using BeTerna.Fashion.Demo.Tool;

codeunit 5241263 "Create Rounded Price"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Rounded Prices Header" = RI,
        tabledata "BET FN Rounded Prices Line" = RI;

    var
        BETFNRoundedPricesHeaderGlobal: Record "BET FN Rounded Prices Header";
        BETFNRoundedPricesLineGlobal: Record "BET FN Rounded Prices Line";
        PricingLabels: Codeunit "Pricing Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        //EUR Rounded Prices
        CreateRoundedPriceEUR();
        CreateRoundedPriceEUR10000();
        CreateRoundedPriceEUR20000();
        CreateRoundedPriceEUR30000();
        CreateRoundedPriceEUR40000();
        CreateRoundedPriceEUR50000();
        CreateRoundedPriceEUR60000();
        CreateRoundedPriceEUR70000();
        CreateRoundedPriceEUR80000();
        CreateRoundedPriceEUR90000();
        CreateRoundedPriceEUR100000();
        CreateRoundedPriceEUR110000();
        CreateRoundedPriceEUR120000();
        CreateRoundedPriceEUR130000();
        CreateRoundedPriceEUR140000();
        CreateRoundedPriceEUR150000();
        CreateRoundedPriceEUR160000();
        CreateRoundedPriceEUR170000();
        CreateRoundedPriceEUR180000();
        CreateRoundedPriceEUR190000();
        CreateRoundedPriceEUR200000();
        CreateRoundedPriceEUR210000();
        CreateRoundedPriceEUR220000();
        CreateRoundedPriceEUR230000();
        CreateRoundedPriceEUR240000();
        CreateRoundedPriceEUR250000();
        CreateRoundedPriceEUR260000();
        CreateRoundedPriceEUR270000();
        CreateRoundedPriceEUR280000();
        CreateRoundedPriceEUR290000();
        CreateRoundedPriceEUR300000();
        CreateRoundedPriceEUR310000();
        CreateRoundedPriceEUR320000();
        CreateRoundedPriceEUR330000();
        CreateRoundedPriceEUR340000();
        CreateRoundedPriceEUR350000();
        CreateRoundedPriceEUR360000();
        CreateRoundedPriceEUR370000();
        CreateRoundedPriceEUR380000();
        CreateRoundedPriceEUR390000();
        CreateRoundedPriceEUR400000();
        CreateRoundedPriceEUR410000();
        CreateRoundedPriceEUR420000();
        CreateRoundedPriceEUR430000();
        CreateRoundedPriceEUR440000();
        CreateRoundedPriceEUR450000();
        CreateRoundedPriceEUR460000();
        CreateRoundedPriceEUR470000();
        CreateRoundedPriceEUR480000();
        CreateRoundedPriceEUR490000();
        CreateRoundedPriceEUR500000();
        CreateRoundedPriceEUR510000();
        CreateRoundedPriceEUR520000();
        CreateRoundedPriceEUR530000();
        CreateRoundedPriceEUR540000();
        CreateRoundedPriceEUR550000();
        CreateRoundedPriceEUR560000();
        CreateRoundedPriceEUR570000();
        CreateRoundedPriceEUR580000();
        CreateRoundedPriceEUR590000();

        //CHF Rounded Prices
        CreateRoundedPriceCHF();
        CreateRoundedPriceCHF10000();
        CreateRoundedPriceCHF20000();
        CreateRoundedPriceCHF30000();
        CreateRoundedPriceCHF40000();
        CreateRoundedPriceCHF50000();
        CreateRoundedPriceCHF60000();
        CreateRoundedPriceCHF70000();
        CreateRoundedPriceCHF80000();
        CreateRoundedPriceCHF90000();
        CreateRoundedPriceCHF100000();
        CreateRoundedPriceCHF110000();
        CreateRoundedPriceCHF120000();
        CreateRoundedPriceCHF130000();
        CreateRoundedPriceCHF140000();
        CreateRoundedPriceCHF150000();
        CreateRoundedPriceCHF160000();
        CreateRoundedPriceCHF170000();
        CreateRoundedPriceCHF180000();
        CreateRoundedPriceCHF190000();
        CreateRoundedPriceCHF200000();
        CreateRoundedPriceCHF210000();
        CreateRoundedPriceCHF220000();
        CreateRoundedPriceCHF230000();
        CreateRoundedPriceCHF240000();
        CreateRoundedPriceCHF250000();
        CreateRoundedPriceCHF260000();
        CreateRoundedPriceCHF270000();
        CreateRoundedPriceCHF280000();
        CreateRoundedPriceCHF290000();
        CreateRoundedPriceCHF300000();
        CreateRoundedPriceCHF310000();
        CreateRoundedPriceCHF320000();
        CreateRoundedPriceCHF330000();
        CreateRoundedPriceCHF340000();
        CreateRoundedPriceCHF350000();
        CreateRoundedPriceCHF360000();
        CreateRoundedPriceCHF370000();
        CreateRoundedPriceCHF380000();
        CreateRoundedPriceCHF390000();
        CreateRoundedPriceCHF400000();
        CreateRoundedPriceCHF410000();
        CreateRoundedPriceCHF420000();
        CreateRoundedPriceCHF430000();
        CreateRoundedPriceCHF440000();
        CreateRoundedPriceCHF450000();
        CreateRoundedPriceCHF460000();
        CreateRoundedPriceCHF470000();
        CreateRoundedPriceCHF480000();
        CreateRoundedPriceCHF490000();
        CreateRoundedPriceCHF500000();
        CreateRoundedPriceCHF510000();
        CreateRoundedPriceCHF520000();
        CreateRoundedPriceCHF530000();
        CreateRoundedPriceCHF540000();
        CreateRoundedPriceCHF550000();
        CreateRoundedPriceCHF560000();
        CreateRoundedPriceCHF570000();
        CreateRoundedPriceCHF580000();
        CreateRoundedPriceCHF590000();
    end;

    // EUR Header
    procedure CreateRoundedPriceEUR(): Code[10]
    begin
        Clear(BETFNRoundedPricesHeaderGlobal);
        CreateRoundedPricesHeader(BETFNRoundedPricesHeaderGlobal, PricingLabels.GetEURTok(), PricingLabels.GetEuroLbl(), 20190101D, '');
        exit(BETFNRoundedPricesHeaderGlobal.Code);
    end;

    // EUR Lines
    procedure CreateRoundedPriceEUR10000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 10000, 6.00, 5.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR20000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 20000, 7.00, 6.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR30000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 30000, 8.00, 7.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR40000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 40000, 9.00, 8.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR50000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 50000, 10.00, 9.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR60000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 60000, 11.00, 10.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR70000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 70000, 12.00, 11.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR80000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 80000, 13.00, 12.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR90000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 90000, 15.00, 14.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR100000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 100000, 16.00, 15.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR110000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 110000, 18.00, 17.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR120000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 120000, 19.00, 18.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR130000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 130000, 20.00, 19.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR140000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 140000, 23.00, 22.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR150000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 150000, 25.00, 24.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR160000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 160000, 26.00, 25.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR170000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 170000, 28.00, 27.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR180000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 180000, 30.00, 29.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR190000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 190000, 32.00, 31.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR200000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 200000, 33.00, 32.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR210000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 210000, 35.00, 34.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR220000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 220000, 38.00, 37.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR230000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 230000, 40.00, 39.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR240000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 240000, 42.00, 41.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR250000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 250000, 43.00, 42.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR260000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 260000, 45.00, 44.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR270000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 270000, 49.00, 48.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR280000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 280000, 50.00, 49.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR290000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 290000, 53.00, 52.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR300000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 300000, 55.00, 54.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR310000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 310000, 56.00, 55.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR320000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 320000, 60.00, 59.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR330000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 330000, 65.00, 64.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR340000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 340000, 69.00, 68.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR350000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 350000, 70.00, 69.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR360000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 360000, 75.00, 74.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR370000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 370000, 80.00, 79.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR380000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 380000, 85.00, 84.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR390000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 390000, 90.00, 89.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR400000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 400000, 95.00, 94.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR410000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 410000, 100.00, 99.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR420000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 420000, 110.00, 109.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR430000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 430000, 120.00, 119.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR440000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 440000, 130.00, 129.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR450000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 450000, 140.00, 139.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR460000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 460000, 150.00, 149.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR470000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 470000, 160.00, 159.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR480000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 480000, 170.00, 169.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR490000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 490000, 180.00, 179.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR500000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 500000, 190.00, 189.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR510000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 510000, 200.00, 199.90);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR520000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 520000, 225.00, 224.50);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR530000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 530000, 250.00, 249.50);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR540000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 540000, 275.00, 274.50);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR550000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 550000, 300.00, 299.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR560000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 560000, 350.00, 349.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR570000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 570000, 400.00, 399.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR580000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 580000, 450.00, 449.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceEUR590000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetEURTok(), 590000, 500.00, 499.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    // CHF Header
    procedure CreateRoundedPriceCHF(): Code[10]
    begin
        Clear(BETFNRoundedPricesHeaderGlobal);
        CreateRoundedPricesHeader(BETFNRoundedPricesHeaderGlobal, PricingLabels.GetCHFTok(), PricingLabels.GetSwissFrancLbl(), 20190101D, PricingLabels.GetCHFTok());
        exit(BETFNRoundedPricesHeaderGlobal.Code);
    end;

    // CHF Lines
    procedure CreateRoundedPriceCHF10000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 10000, 6.00, 5.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF20000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 20000, 7.00, 6.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF30000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 30000, 8.00, 7.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF40000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 40000, 9.00, 8.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF50000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 50000, 10.00, 9.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF60000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 60000, 11.00, 10.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF70000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 70000, 12.00, 11.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF80000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 80000, 13.00, 12.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF90000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 90000, 15.00, 14.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF100000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 100000, 16.00, 15.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF110000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 110000, 18.00, 17.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF120000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 120000, 19.00, 18.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF130000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 130000, 20.00, 19.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF140000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 140000, 23.00, 22.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF150000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 150000, 25.00, 24.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF160000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 160000, 26.00, 25.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF170000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 170000, 28.00, 27.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF180000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 180000, 30.00, 29.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF190000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 190000, 32.00, 31.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF200000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 200000, 33.00, 32.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF210000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 210000, 35.00, 34.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF220000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 220000, 38.00, 37.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF230000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 230000, 40.00, 39.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF240000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 240000, 42.00, 41.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF250000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 250000, 43.00, 42.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF260000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 260000, 45.00, 44.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF270000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 270000, 49.00, 48.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF280000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 280000, 50.00, 49.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF290000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 290000, 53.00, 52.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF300000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 300000, 55.00, 54.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF310000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 310000, 56.00, 55.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF320000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 320000, 60.00, 59.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF330000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 330000, 65.00, 64.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF340000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 340000, 69.00, 68.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF350000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 350000, 70.00, 69.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF360000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 360000, 75.00, 74.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF370000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 370000, 80.00, 79.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF380000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 380000, 85.00, 84.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF390000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 390000, 90.00, 89.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF400000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 400000, 95.00, 94.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF410000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 410000, 100.00, 99.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF420000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 420000, 110.00, 109.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF430000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 430000, 120.00, 119.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF440000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 440000, 130.00, 129.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF450000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 450000, 140.00, 139.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF460000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 460000, 150.00, 149.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF470000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 470000, 160.00, 159.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF480000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 480000, 170.00, 169.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF490000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 490000, 180.00, 179.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF500000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 500000, 190.00, 189.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF510000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 510000, 200.00, 199.95);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF520000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 520000, 225.00, 224.50);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF530000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 530000, 250.00, 249.50);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF540000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 540000, 275.00, 274.50);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF550000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 550000, 300.00, 299.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF560000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 560000, 350.00, 349.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF570000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 570000, 400.00, 399.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF580000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 580000, 450.00, 449.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    procedure CreateRoundedPriceCHF590000(): Record "BET FN Rounded Prices Line"
    begin
        Clear(BETFNRoundedPricesLineGlobal);
        CreateRoundedPricesLine(BETFNRoundedPricesLineGlobal, PricingLabels.GetCHFTok(), 590000, 500.00, 499.00);
        exit(BETFNRoundedPricesLineGlobal);
    end;

    local procedure CreateRoundedPricesHeader(var BETFNRoundedPricesHeader: Record "BET FN Rounded Prices Header"; RoundedPriceCode: Code[10]; RoundedPriceDescription: Text[30]; RoundedPriceDate: Date; RoundedPriceCurrencyCode: Code[10])
    begin
        if BETFNRoundedPricesHeader.Get(RoundedPriceCode) then
            exit;
        BETFNRoundedPricesHeader.Init();
        BETFNRoundedPricesHeader.Validate(Code, RoundedPriceCode);
        BETFNRoundedPricesHeader.Validate(Description, RoundedPriceDescription);
        BETFNRoundedPricesHeader.Validate(Date, RoundedPriceDate);
        BETFNRoundedPricesHeader.Validate("Currency Code", RoundedPriceCurrencyCode);
        BETFNRoundedPricesHeader.Insert(true);
    end;

    local procedure CreateRoundedPricesLine(var BETFNRoundedPricesLine: Record "BET FN Rounded Prices Line"; RoundedPriceCode: Code[10]; RoundedPriceLineNo: Integer; RoundedPriceTo: Decimal; RoundedPriceOnLabel: Decimal)
    begin
        if BETFNRoundedPricesLine.Get(RoundedPriceCode, RoundedPriceLineNo) then
            exit;
        BETFNRoundedPricesLine.Init();
        BETFNRoundedPricesLine.Validate("Rounded Price Code", RoundedPriceCode);
        BETFNRoundedPricesLine.Validate("Line No.", RoundedPriceLineNo);
        BETFNRoundedPricesLine.Validate("Price To", RoundedPriceTo);
        BETFNRoundedPricesLine.Validate("Price On Label", RoundedPriceOnLabel);
        BETFNRoundedPricesLine.Insert(true);
    end;
}

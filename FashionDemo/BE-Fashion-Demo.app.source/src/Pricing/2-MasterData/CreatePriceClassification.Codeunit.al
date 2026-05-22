namespace BeTerna.Fashion.Demo.Pricing;


using BeTerna.Fashion.Demo.Tool;

codeunit 5240936 "Create Price Classification"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Price Class Rngs" = RI,
        tabledata "BET FN Price Classification" = RI;

    var
        BETFNPriceClassRngsGlobal: Record "BET FN Price Class Rngs";
        BETFNPriceClassificationGlobal: Record "BET FN Price Classification";
        PricingLabels: Codeunit "Pricing Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        //Price Class Classifications
        CreatePriceClassClassification0To50();
        CreatePriceClassClassification0To200();
        CreatePriceClassClassification0To300();
        CreatePriceClassClassification0To600();
        CreatePriceClassClassification0To1500();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        //Price Class Ranges
        CreatePriceClassRange0To20();
        CreatePriceClassRange20To40();
        CreatePriceClassRange40To50();
        CreatePriceClassRange0To50();
        CreatePriceClassRange50To100();
        CreatePriceClassRange100To150();
        CreatePriceClassRange150To200();
        CreatePriceClassRange0To40();
        CreatePriceClassRange40To80();
        CreatePriceClassRange80To120();
        CreatePriceClassRange120To160();
        CreatePriceClassRange160To300();
        CreatePriceClassRange0To100();
        CreatePriceClassRange100To200();
        CreatePriceClassRange200To300();
        CreatePriceClassRange300To350();
        CreatePriceClassRange350To400();
        CreatePriceClassRange400To600();
        CreatePriceClassRange0To300();
        CreatePriceClassRange300To600();
        CreatePriceClassRange600To900();
        CreatePriceClassRange900To1500();
    end;

    //Price Class Classifications
    procedure CreatePriceClassClassification0To50(): Code[10]
    begin
        Clear(BETFNPriceClassificationGlobal);
        CreatePriceClassification(BETFNPriceClassificationGlobal, PricingLabels.GetPriceClass1Tok(), PricingLabels.GetPriceRange0To50Lbl());
        exit(BETFNPriceClassificationGlobal.Code);
    end;

    procedure CreatePriceClassClassification0To200(): Code[10]
    begin
        Clear(BETFNPriceClassificationGlobal);
        CreatePriceClassification(BETFNPriceClassificationGlobal, PricingLabels.GetPriceClass2Tok(), PricingLabels.GetPriceRange0To200Lbl());
        exit(BETFNPriceClassificationGlobal.Code);
    end;

    procedure CreatePriceClassClassification0To300(): Code[10]
    begin
        Clear(BETFNPriceClassificationGlobal);
        CreatePriceClassification(BETFNPriceClassificationGlobal, PricingLabels.GetPriceClass3Tok(), PricingLabels.GetPriceRange0To300Lbl());
        exit(BETFNPriceClassificationGlobal.Code);
    end;

    procedure CreatePriceClassClassification0To600(): Code[10]
    begin
        Clear(BETFNPriceClassificationGlobal);
        CreatePriceClassification(BETFNPriceClassificationGlobal, PricingLabels.GetPriceClass4Tok(), PricingLabels.GetPriceRange0To600Lbl());
        exit(BETFNPriceClassificationGlobal.Code);
    end;

    procedure CreatePriceClassClassification0To1500(): Code[10]
    begin
        Clear(BETFNPriceClassificationGlobal);
        CreatePriceClassification(BETFNPriceClassificationGlobal, PricingLabels.GetPriceClass5Tok(), PricingLabels.GetPriceRange0To1500Lbl());
        exit(BETFNPriceClassificationGlobal.Code);
    end;

    //Price Class Ranges
    procedure CreatePriceClassRange0To20(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To50(), 1, 0.00, 20.00, 0);

        // AreaInteger.Add(BETFNPriceClassRngsGlobal.Area);
        // Result.Add(BETFNPriceClassRngsGlobal."Price Class Code", AreaInteger);
        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange20To40(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To50(), 2, 20.01, 40.00, 1);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange40To50(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To50(), 3, 40.01, 50.00, 2);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange0To50(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To200(), 1, 0.00, 50.00, 0);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange50To100(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To200(), 2, 50.01, 100.00, 1);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange100To150(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To200(), 3, 100.01, 150.00, 2);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange150To200(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To200(), 4, 150.01, 200.00, 3);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange0To40(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To300(), 1, 0.00, 40.00, 0);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange40To80(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To300(), 2, 40.01, 80.00, 1);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange80To120(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To300(), 3, 80.01, 120.00, 1);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange120To160(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To300(), 4, 120.01, 160.00, 2);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange160To300(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To300(), 5, 160.01, 300.00, 3);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange0To100(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To600(), 1, 0.00, 100.00, 0);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange100To200(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To600(), 2, 100.01, 200.00, 1);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange200To300(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To600(), 3, 200.01, 300.00, 1);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange300To350(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To600(), 4, 300.01, 350.00, 2);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange350To400(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To600(), 5, 350.01, 400.00, 2);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange400To600(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To600(), 6, 400.01, 600.00, 3);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange0To300(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To1500(), 1, 0.00, 300.00, 0);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange300To600(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To1500(), 2, 300.01, 600.00, 1);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange600To900(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To1500(), 3, 600.01, 900.00, 2);

        exit(BETFNPriceClassRngsGlobal);
    end;

    procedure CreatePriceClassRange900To1500(): Record "BET FN Price Class Rngs"
    begin
        Clear(BETFNPriceClassRngsGlobal);
        CreatePriceClassRanges(BETFNPriceClassRngsGlobal, CreatePriceClassClassification0To1500(), 4, 900.01, 1500.00, 3);

        exit(BETFNPriceClassRngsGlobal);
    end;


    local procedure CreatePriceClassification(var BETFNPriceClassification: Record "BET FN Price Classification"; PriceClassCode: Code[10]; PriceClassDesc: Text[30])
    begin
        if BETFNPriceClassification.Get(PriceClassCode) then
            exit;
        BETFNPriceClassification.Init();
        BETFNPriceClassification.Validate(Code, PriceClassCode);
        BETFNPriceClassification.Validate(Description, PriceClassDesc);
        BETFNPriceClassification.Insert(true);
    end;

    local procedure CreatePriceClassRanges(var BETFNPriceClassRngs: Record "BET FN Price Class Rngs"; PriceClassCode: Code[10]; PriceClassArea: Integer; FromPrice: Decimal; ToPrice: Decimal; PriceClassSign: Integer)
    begin
        if BETFNPriceClassRngs.Get(PriceClassCode, PriceClassArea) then
            exit;
        BETFNPriceClassRngs.Init();
        BETFNPriceClassRngs.Validate("Price Class Code", PriceClassCode);
        BETFNPriceClassRngs.Validate("Area", PriceClassArea);
        BETFNPriceClassRngs.Validate("From Price", FromPrice);
        BETFNPriceClassRngs.Validate("To Price", ToPrice);
        BETFNPriceClassRngs.Validate("Price Class Range Sign", Enum::"BET FN Price Class Rngs Sign".FromInteger(PriceClassSign));
        BETFNPriceClassRngs.Insert(true);
    end;
}
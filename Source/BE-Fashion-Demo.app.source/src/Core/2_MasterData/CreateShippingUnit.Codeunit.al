namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;

codeunit 5240906 "Create Shipping Unit"
{
    Access = Internal;
    Permissions =
                    tabledata "BET FN Shipping Unit" = rimd;

    var
        BETFNShippingUnitGlobal: Record "BET FN Shipping Unit";
        LabelMgmt: Codeunit "Shipping Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateShippingUnitPackageSmall();
        CreateShippingUnitPackageMedium();
        CreateShippingUnitPackageLarge();
        CreateShippingUnitEuroPallet();
        CreateShippingUnitClothingBoxWithBar();
        CreateShippingUnitBag();
        CreateShippingUnitParcel();
        CreateShippingUnitParcel2();
    end;

    procedure CreateShippingUnitPackageSmall(): Code[10]
    begin
        Clear(BETFNShippingUnitGlobal);
        CreateShippingUnit(BETFNShippingUnitGlobal, LabelMgmt.GetShippingUnit001Tok(), LabelMgmt.GetPackage1SmallLbl(), 20.00, 30.00, 40.00, 0.20, 0.02400, Enum::"BET FN Type of Calculation"::Weight, Enum::"BET FN Basis of Calculation"::"Per Shipping Unit");
        exit(BETFNShippingUnitGlobal.Code);
    end;

    procedure CreateShippingUnitPackageMedium(): Code[10]
    begin
        Clear(BETFNShippingUnitGlobal);
        CreateShippingUnit(BETFNShippingUnitGlobal, LabelMgmt.GetShippingUnit002Tok(), LabelMgmt.GetPackage2MediumLbl(), 30.00, 50.00, 60.00, 0.35, 0.09000, Enum::"BET FN Type of Calculation"::Weight, Enum::"BET FN Basis of Calculation"::"Per Shipping Unit");
        exit(BETFNShippingUnitGlobal.Code);
    end;

    procedure CreateShippingUnitPackageLarge(): Code[10]
    begin
        Clear(BETFNShippingUnitGlobal);
        CreateShippingUnit(BETFNShippingUnitGlobal, LabelMgmt.GetShippingUnit003Tok(), LabelMgmt.GetPackage3LargeLbl(), 40.00, 60.00, 80.00, 0.55, 0.19200, Enum::"BET FN Type of Calculation"::Weight, Enum::"BET FN Basis of Calculation"::"Per Shipping Unit");
        exit(BETFNShippingUnitGlobal.Code);
    end;

    procedure CreateShippingUnitEuroPallet(): Code[10]
    begin
        Clear(BETFNShippingUnitGlobal);
        CreateShippingUnit(BETFNShippingUnitGlobal, LabelMgmt.GetShippingUnit010Tok(), LabelMgmt.GetEuroPalletLbl(), 120.00, 80.00, 100.00, 8.00, 0.96000, Enum::"BET FN Type of Calculation"::Volume, Enum::"BET FN Basis of Calculation"::"Per Shipping");
        exit(BETFNShippingUnitGlobal.Code);
    end;

    procedure CreateShippingUnitClothingBoxWithBar(): Code[10]
    begin
        Clear(BETFNShippingUnitGlobal);
        CreateShippingUnit(BETFNShippingUnitGlobal, LabelMgmt.GetShippingUnit020Tok(), LabelMgmt.GetClothingBoxWithBarLbl(), 50.00, 50.00, 100.00, 7.50, 0.25000, Enum::"BET FN Type of Calculation"::Weight, Enum::"BET FN Basis of Calculation"::"Per Shipping");
        exit(BETFNShippingUnitGlobal.Code);
    end;

    procedure CreateShippingUnitBag(): Code[10]
    begin
        Clear(BETFNShippingUnitGlobal);
        CreateShippingUnit(BETFNShippingUnitGlobal, LabelMgmt.GetShippingUnit030Tok(), LabelMgmt.GetBagLbl(), 33.50, 43.00, 5.50, 0.50, 0.00792, Enum::"BET FN Type of Calculation"::Weight, Enum::"BET FN Basis of Calculation"::"Per Shipping Unit");
        exit(BETFNShippingUnitGlobal.Code);
    end;

    procedure CreateShippingUnitParcel(): Code[10]
    begin
        Clear(BETFNShippingUnitGlobal);
        CreateShippingUnit(BETFNShippingUnitGlobal, LabelMgmt.GetShippingUnit080Tok(), LabelMgmt.GetParcelLbl(), 30.00, 30.00, 30.00, 1.50, 0.02700, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", Enum::"BET FN Basis of Calculation"::"Per Shipping Unit");
        exit(BETFNShippingUnitGlobal.Code);
    end;

    procedure CreateShippingUnitParcel2(): Code[10]
    begin
        Clear(BETFNShippingUnitGlobal);
        CreateShippingUnit(BETFNShippingUnitGlobal, LabelMgmt.GetShippingUnit081Tok(), LabelMgmt.GetParcel2Lbl(), 50.00, 50.00, 50.00, 0.90, 0.12500, Enum::"BET FN Type of Calculation"::"No. of Shipping Units", Enum::"BET FN Basis of Calculation"::"Per Shipping Unit");
        exit(BETFNShippingUnitGlobal.Code);
    end;

    local procedure CreateShippingUnit(var BETFNShippingUnit: Record "BET FN Shipping Unit"; Code: Code[10]; Description: Text[30];
    Length: Decimal; Width: Decimal; Height: Decimal; WeightKG: Decimal; Volume: Decimal; TypeofCalculation: Enum "BET FN Type of Calculation"; BasisofCalculation: Enum "BET FN Basis of Calculation")
    begin
        if BETFNShippingUnit.Get(Code) then
            exit; // Already exists, skip creation
        BETFNShippingUnit.Init();
        BETFNShippingUnit.Code := Code;
        BETFNShippingUnit.Description := Description;
        BETFNShippingUnit."Length (inside) cm" := Length;
        BETFNShippingUnit."Width (inside) cm" := Width;
        BETFNShippingUnit."Height (inside) cm" := Height;
        BETFNShippingUnit."Weight kg" := WeightKG;
        BETFNShippingUnit.Volume := Volume;
        BETFNShippingUnit."Type of Calculation" := TypeofCalculation;
        BETFNShippingUnit."Basis of Calculation" := BasisofCalculation;
        BETFNShippingUnit.Insert(true);
    end;

}

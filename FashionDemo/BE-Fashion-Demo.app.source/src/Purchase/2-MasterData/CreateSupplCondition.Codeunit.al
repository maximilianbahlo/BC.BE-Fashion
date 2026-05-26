namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240892 "Create Suppl. Condition"
{
    Access = Internal;
    Permissions = tabledata "BET FN Supplier Condition" = ri;

    var
        BETFNSupplierConditionGlobal: Record "BET FN Supplier Condition";
        PurchaseGeneralLabels: Codeunit "Purchase General Labels";
        SeasonModule: Codeunit "Create Season";
        VendorModule: Codeunit "Create Vendor";
        CustomerModule: Codeunit "Create Fashion Customer";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateSupplierConditionTest();
        CreateSupplierConditionStandard();
        CreateSupplierConditionDiscountsForSeason1602();
    end;

    procedure CreateSupplierConditionTest(): List of [Code[20]]
    var
        SupplierConditionCodes: List of [Code[20]];
    begin
        Clear(BETFNSupplierConditionGlobal);
        CreateSupplierCondition(BETFNSupplierConditionGlobal, 0, VendorModule.CreateVendorTrendsetterKG(), PurchaseGeneralLabels.GetSupplierCode1Tok(), PurchaseGeneralLabels.GetSupplierDescTestLbl(), '', SeasonModule.CreateSeasonSpringSummerInYear2010(), 1, 2.0, 2.0, 0.0, 0.0, 0.0, 0, Today(), 3.96, false);

        SupplierConditionCodes.Add(Format(BETFNSupplierConditionGlobal.Type)); //PK1
        SupplierConditionCodes.Add(BETFNSupplierConditionGlobal.Code);  //PK2
        SupplierConditionCodes.Add(BETFNSupplierConditionGlobal."Source No."); //PK3
        exit(SupplierConditionCodes);
    end;

    procedure CreateSupplierConditionStandard(): List of [Code[20]]
    var
        SupplierConditionCodes: List of [Code[20]];
    begin
        Clear(BETFNSupplierConditionGlobal);
        CreateSupplierCondition(BETFNSupplierConditionGlobal, 0, VendorModule.CreateVendorModehausZimmermannGmbH(), PurchaseGeneralLabels.GetSupplierCode001Tok(), PurchaseGeneralLabels.GetSupplierDescStandardConditionLbl(), '', SeasonModule.CreateSeasonFullYear2019(), 1, 5.0, 2.0, 0.0, 0.0, 0.0, 0, Today(), 6.9, true);

        SupplierConditionCodes.Add(Format(BETFNSupplierConditionGlobal.Type)); //PK1
        SupplierConditionCodes.Add(BETFNSupplierConditionGlobal.Code);  //PK2
        SupplierConditionCodes.Add(BETFNSupplierConditionGlobal."Source No."); //PK3
        exit(SupplierConditionCodes);
    end;

    procedure CreateSupplierConditionDiscountsForSeason1602(): List of [Code[20]]
    var
        SupplierConditionCodes: List of [Code[20]];
    begin
        Clear(BETFNSupplierConditionGlobal);
        CreateSupplierCondition(BETFNSupplierConditionGlobal, 1, CustomerModule.CreateCustomerTrendyWaysGmbH(), PurchaseGeneralLabels.GetSupplierCode01Tok(), PurchaseGeneralLabels.GetSupplierDescDiscountsFor1602Lbl(), '', SeasonModule.CreateSeasonAutumnWinterInYear2016(), 1, 2.0, 3.5, 0.0, 0.0, 0.0, 0, Today(), 5.43, true);

        SupplierConditionCodes.Add(Format(BETFNSupplierConditionGlobal.Type)); //PK1
        SupplierConditionCodes.Add(BETFNSupplierConditionGlobal.Code);  //PK2
        SupplierConditionCodes.Add(BETFNSupplierConditionGlobal."Source No."); //PK3
        exit(SupplierConditionCodes);
    end;


    // TODO: Replace Option with Enum once "BET FN Supplier Condition".Type and "Reducing Type" are migrated to Enum in the main app (LC0088)
#pragma warning disable LC0088
    local procedure CreateSupplierCondition(var BETFNSupplierCondition: Record "BET FN Supplier Condition"; Type: Option; SourceNo: Code[20];
    Code: Code[10]; Description: Text[30]; PaymentTermsCode: Code[10]; Season: Code[10]; ReducingType: Option; Reduce1: Decimal;
    Reduce2: Decimal; Reduce3: Decimal; Reduce4: Decimal; Reduce5: Decimal; ValutaDays: Integer; FixedDueDate: Date;
    WholeReduce: Decimal; VendorLabelling: Boolean)
#pragma warning restore LC0088
    begin
        if BETFNSupplierCondition.Get(Type, SourceNo, Code) then
            exit;
        BETFNSupplierCondition.Init();
        BETFNSupplierCondition.Validate(Type, Type);
        BETFNSupplierCondition.Validate("Source No.", SourceNo);
        BETFNSupplierCondition.Validate(Code, Code);
        BETFNSupplierCondition.Validate(Description, Description);
        BETFNSupplierCondition.Validate("Payment Terms Code", PaymentTermsCode);
        BETFNSupplierCondition.Validate(Season, Season);
        BETFNSupplierCondition.Validate("Reducing Type", ReducingType);
        BETFNSupplierCondition.Validate("1. Reduce %", Reduce1);
        BETFNSupplierCondition.Validate("2. Reduce %", Reduce2);
        BETFNSupplierCondition.Validate("3. Reduce %", Reduce3);
        BETFNSupplierCondition.Validate("4. Reduce %", Reduce4);
        BETFNSupplierCondition.Validate("5. Reduce %", Reduce5);
        BETFNSupplierCondition.Validate("Valuta Days", ValutaDays);
        BETFNSupplierCondition.Validate("Fixed Due Date", FixedDueDate);
        BETFNSupplierCondition.Validate("Whole Reduce %", WholeReduce);
        BETFNSupplierCondition.Validate("Vendor Labelling", VendorLabelling);
        BETFNSupplierCondition.Insert(true);
    end;
}

namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
codeunit 5240923 "Create Main Waregroup"
{
    Access = Internal;
    Permissions = tabledata "BET FN Main Waregroup" = RIMD,
                  tabledata "BET FN Fashion Setup" = RIMD;

    var
        BETFNMainWaregroupGlobal: Record "BET FN Main Waregroup";
        ItemLabels: Codeunit "Inventory Item Labels";
        InventoryLabelMgmt: Codeunit "Inventory General Label Mgmt";
        DivisionModule: Codeunit "Create Division";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateMainWaregroupWomensOuterWear();
        CreateMainWaregroupWomensBlousesKnitwear();
        CreateMainWaregroupWomensSportwear();
        CreateMainWaregroupWomensJeans();
        CreateMainWaregroupWomensAccesories();
        CreateMainWaregroupWomensShoe();
        CreateMainWaregroupMensPant();
        CreateMainWaregroupMensSuit();
        CreateMainWaregroupMensJacketCoat();
        CreateMainWaregroupMensShirt();
        CreateMainWaregroupMensKnitwear();
        CreateMainWaregroupMensUnderwear();
        CreateMainWaregroupMensJeans();
        CreateMainWaregroupMensAccesories();
        CreateMainWaregroupMensShoes();
        CreateMainWaregroupWomensSocks();
        CreateMainWaregroupMensSocks();
        CreateMainWaregroupHardware();
        CreateMainWaregroupAssortments();
        CreateMainWaregroupButtons();
        CreateMainWaregroupLabels();
        CreateMainWaregroupHangtags();
        CreateMainWaregroupBaby();
        CreateMainWaregroupWomensTights();
        CreateMainWaregroupWomensKneeSocks();
        CreateMainWaregroupMensKneeSocks();
        CreateMainWaregroupBook();
        CreateMainWaregroupYarns();
        CreateMainWaregroupElasticBands();
        CreateMainWaregroupZipper();
        CreateMainWaregroupOuterFabric();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateMainWaregroupWomensUnderwear();
        CreateMainWaregroupMensSportswear();
    end;

    procedure CreateMainWaregroupWomensOuterWear(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup10Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetWomensOuterWearLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensBlousesKnitwear(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup14Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetWomensBlousesKnitwearLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensUnderwear(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup15Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetWomensUnderwearLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensSportwear(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup16Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetWomensSportwearLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensJeans(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup17Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetWomensJeansLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensAccesories(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup18Tok(), DivisionModule.CreateAccessoriesDivision(), ItemLabels.GetWomensAccesoriesLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensShoe(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup19Tok(), DivisionModule.CreateShoesDivision(), ItemLabels.GetWomensShoeLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensPant(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup20Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetMensPantLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensSuit(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup21Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetMensSuitLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensJacketCoat(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup22Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetMensJacketCoatLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensShirt(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup23Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetMensShirtLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensKnitwear(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup24Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetMensKnitwearLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensUnderwear(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup25Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetMensUnderwearLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensSportswear(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup26Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetMensSportswearLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensJeans(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup27Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetMensJeansLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensAccesories(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup28Tok(), DivisionModule.CreateAccessoriesDivision(), ItemLabels.GetMensAccesoriesLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensShoes(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup29Tok(), DivisionModule.CreateShoesDivision(), ItemLabels.GetMensShoesLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensSocks(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup33Tok(), DivisionModule.CreateAccessoriesDivision(), ItemLabels.GetWomensSocksLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensSocks(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup34Tok(), DivisionModule.CreateAccessoriesDivision(), ItemLabels.GetMensSocksLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupHardware(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup40Tok(), DivisionModule.CreateHardwareDivision(), ItemLabels.GetHardwareLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupAssortments(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup60Tok(), DivisionModule.CreateAssortmentsDivision(), ItemLabels.GetAssortmentsLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupButtons(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup90Tok(), DivisionModule.CreateIngredientsDivision(), ItemLabels.GetButtonsLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupLabels(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup91Tok(), DivisionModule.CreateIngredientsDivision(), ItemLabels.GetLabelsLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupHangtags(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup92Tok(), DivisionModule.CreateIngredientsDivision(), ItemLabels.GetHangtagsLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupBaby(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup30Tok(), DivisionModule.CreateApparelDivision(), ItemLabels.GetBabyLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensTights(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup32Tok(), DivisionModule.CreateAccessoriesDivision(), ItemLabels.GetWomensTightsLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupWomensKneeSocks(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup35Tok(), DivisionModule.CreateAccessoriesDivision(), ItemLabels.GetWomensKneeSocksLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupMensKneeSocks(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup36Tok(), DivisionModule.CreateAccessoriesDivision(), ItemLabels.GetMensKneeSocksLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupBook(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup70Tok(), DivisionModule.CreateAccessoriesDivision(), ItemLabels.GetBookLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupYarns(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup94Tok(), DivisionModule.CreateIngredientsDivision(), ItemLabels.GetYarnsLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupElasticBands(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup95Tok(), DivisionModule.CreateIngredientsDivision(), ItemLabels.GetElasticBandsLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupZipper(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup96Tok(), DivisionModule.CreateIngredientsDivision(), ItemLabels.GetZipperLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;

    procedure CreateMainWaregroupOuterFabric(): Code[10]
    begin
        Clear(BETFNMainWaregroupGlobal);
        CreateMainWaregroup(BETFNMainWaregroupGlobal, InventoryLabelMgmt.GetMainWaregroup99Tok(), DivisionModule.CreateIngredientsDivision(), ItemLabels.GetOuterFabricLbl());
        exit(BETFNMainWaregroupGlobal.Code);
    end;


    local procedure CreateMainWaregroup(var BETFNMainWaregroup: Record "BET FN Main Waregroup"; MainWaregroupCode: Code[10]; DivisionCode: Code[10]; MainWaregroupDescription: Text[30])
    begin
        if BETFNMainWaregroup.Get(MainWaregroupCode) then
            exit;
        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Validate(Code, MainWaregroupCode);
        BETFNMainWaregroup.Validate(Division, DivisionCode);
        BETFNMainWaregroup.Validate(Description, MainWaregroupDescription);
        BETFNMainWaregroup.Insert();
    end;
}
namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Item;
using BeTerna.Fashion.Demo.Tool;
codeunit 5594417 "Create Item Category Size Run"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Item Category Size Run" = RI,
        tabledata Item = rimd;

    var
        BETFNItemCategorySizeRunGlobal: Record "BET FN Item Category Size Run";
        ItemCategoryModule: Codeunit "Create Item Category";
        SizeRunModule: Codeunit "Create Size Run";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateItemCategorySkirtsForSizeRunWomensSize34to36();
        CreateItemCategorySkirtsForSizeRunOV20SIZES();
        CreateItemCategorySkirtsForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryBlouseForSizeRunWomensSize34to56();
        CreateItemCategoryBlouseForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryPantForSizeRunWomensSize34to56();
        CreateItemCategoryPantForSizeRunWomens();
        CreateItemCategoryPantForSizeRunOV20SIZES();
        CreateItemCategoryPantForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryJeansForSizeRunJeansLength28();
        CreateItemCategoryJeansForSizeRunJeansLength29();
        CreateItemCategoryJeansForSizeRunJeansLength30();
        CreateItemCategoryJeansForSizeRunJeansLength31();
        CreateItemCategoryJeansForSizeRunJeansLength32();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeA();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeB();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeC();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeD();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeE();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeF();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeG();
        CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeH();
        CreateItemCategoryShortsBermudaCapriForSizeRunWomensSize34to56();
        CreateItemCategoryPulloverForSizeRunWomensSize34to56();
        CreateItemCategoryPulloverForSizeRunUnisexXxsToXxxl();
        CreateItemCategorySweatshirtForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryShirtForSizeRunWomensSize34to56();
        CreateItemCategoryShirtForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryTopLongTopForSizeRunWomensSize34to56();
        CreateItemCategoryVestForSizeRunWomensSize34to56();
        CreateItemCategoryJacketBlazerForSizeRunWomensSize34to56();
        CreateItemCategoryCostumeForSizeRunWomensSize34to56();
        CreateItemCategoryCoatForSizeRunWomensSize34to56();
        CreateItemCategoryJoggingSuitForSizeRunWomensSize34to56();
        CreateItemCategorySwimwearForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryBagForSizeRunUnisexXxsToXxxl();
        CreateItemCategoryMensPantForSizeRunMensSize44to66();
        CreateItemCategoryMensVestForSizeRunMensSize44to66();
        CreateItemCategoryMensCoatForSizeRunMensSize44to66();
    end;

    procedure CreateItemCategorySkirtsForSizeRunWomensSize34to36(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySkirts(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySkirtsForSizeRunOV20SIZES(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySkirts(), SizeRunModule.CreateSizeRunOV20SIZES());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySkirtsForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySkirts(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBlouseForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBlouse(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBlouseForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBlouse(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPant(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantForSizeRunWomens(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPant(), SizeRunModule.CreateSizeRunWomens());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantForSizeRunOV20SIZES(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPant(), SizeRunModule.CreateSizeRunOV20SIZES());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPantForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPant(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength28(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength28());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength29(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength29());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength30(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength30());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength31(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength31());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJeansForSizeRunJeansLength32(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJeans(), SizeRunModule.CreateSizeRunJeansLength32());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeA(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeA());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeB(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeB());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeC(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeC());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeD(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeD());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeE(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeE());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeF(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeF());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeG(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeG());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunCupsizeH(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunCupsizeH());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShortsBermudaCapriForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPulloverForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPullover(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryPulloverForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryPullover(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySweatshirtForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySweatshirt(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShirtForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShirt(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryShirtForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryShirt(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryTopLongTopForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryTopLongTop(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryVestForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryVest(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJacketBlazerForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJacketBlazer(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCostumeForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCostume(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryCoatForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryCoat(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryJoggingSuitForSizeRunWomensSize34to56(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryJoggingSuit(), SizeRunModule.CreateSizeRunWomensSize34to56());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategorySwimwearForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategorySwimwear(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryBagForSizeRunUnisexXxsToXxxl(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryBag(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensPantForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensPant(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensVestForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensVest(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    procedure CreateItemCategoryMensCoatForSizeRunMensSize44to66(): Code[10]
    begin
        Clear(BETFNItemCategorySizeRunGlobal);
        CreateItemCategorySizeRun(BETFNItemCategorySizeRunGlobal, ItemCategoryModule.CreateItemCategoryMensCoat(), SizeRunModule.CreateSizeRunMensSize44to66());
        exit(BETFNItemCategorySizeRunGlobal."Size Run");
    end;

    local procedure CreateItemCategorySizeRun(var BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run"; ItemCatCode: Code[20]; SizeRun: Code[10])
    begin
        if BETFNItemCategorySizeRun.Get(ItemCatCode, SizeRun) then
            exit;
        BETFNItemCategorySizeRun.Init();
        BETFNItemCategorySizeRun.Validate("Item Category Code", ItemCatCode);
        BETFNItemCategorySizeRun.Validate("Size Run", SizeRun);
        BETFNItemCategorySizeRun.Insert();
    end;
}
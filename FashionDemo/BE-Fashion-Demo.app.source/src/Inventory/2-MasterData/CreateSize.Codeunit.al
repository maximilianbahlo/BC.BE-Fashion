namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Foundation.Address;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240971 "Create Size"
{
    Access = Internal;
    Permissions = tabledata "BET FN Sizes Total" = rimd,
                  tabledata "BET FN Size Run Group" = rimd,
                  tabledata "BET FN Size Runs Total" = rimd,
                  tabledata "BET FN Sizes Assigned" = rimd,
                  tabledata "BET FN Country Size Tranln" = rimd,
                  tabledata "Country/Region" = rimd,
                  tabledata "BET FN Size Runs Assigned" = rimd,
                  tabledata "BET FN Item Category Size Run" = rimd,
                  tabledata Item = r;

    var
        BETFNSizesTotalGlobal: Record "BET FN Sizes Total";
        SizeModule: Codeunit "Inventory Label Sizes";
        SizeRunModule: Codeunit "Inventory Label Size Runs";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        //CreateSizesTotal
        CreateNoSize();
        CreateSize1();
        CreateSize10();
        CreateSize105Dec();
        CreateSize100();
        CreateSize100ML();
        CreateSize102();
        CreateSize104();
        CreateSize105();
        CreateSize106();
        CreateSize11();
        CreateSize115Dec();
        CreateSize110();
        CreateSize110_116();
        CreateSize114();
        CreateSize115();
        CreateSize116();
        CreateSize12();
        CreateSize125Dec();
        CreateSize120();
        CreateSize122();
        CreateSize122_128();
        CreateSize125();
        CreateSize128();
        CreateSize13();
        CreateSize130();
        CreateSize134();
        CreateSize134_140();
        CreateSize14();
        CreateSize140();
        CreateSize146();
        CreateSize146_152();
        CreateSize15();
        CreateSize152();
        CreateSize158();
        CreateSize16();
        CreateSize164();
        CreateSize17();
        CreateSize170();
        CreateSize176();
        CreateSize18();
        CreateSize19();
        CreateSize2();
        CreateSize200ML();
        CreateSize20();
        CreateSize21();
        CreateSize22();
        CreateSize23();
        CreateSize24();
        CreateSize25();
        CreateSize250ML();
        CreateSize26();
        CreateSize27();
        CreateSize28();
        CreateSize29();
        CreateSize3();
        CreateSize35Dec();
        CreateSize30();
        CreateSize300ML();
        CreateSize31();
        CreateSize32();
        CreateSize33();
        CreateSize34();
        CreateSize35();
        CreateSize36();
        CreateSize365Dec();
        CreateSize37();
        CreateSize375Dec();
        CreateSize38();
        CreateSize385Dec();
        CreateSize39();
        CreateSize395Dec();
        CreateSize4();
        CreateSize45Dec();
        CreateSize40();
        CreateSize405Dec();
        CreateSize41();
        CreateSize415Dec();
        CreateSize42();
        CreateSize43();
        CreateSize44();
        CreateSize45();
        CreateSize46();
        CreateSize47();
        CreateSize48();
        CreateSize5();
        CreateSize50();
        CreateSize55Dec();
        CreateSize51();
        CreateSize52();
        CreateSize53();
        CreateSize54();
        CreateSize55();
        CreateSize56();
        CreateSize57();
        CreateSize58();
        CreateSize59();
        CreateSize6();
        CreateSize65Dec();
        CreateSize60();
        CreateSize61();
        CreateSize62();
        CreateSize64();
        CreateSize65();
        CreateSize66();
        CreateSize68();
        CreateSize7();
        CreateSize75Dec();
        CreateSize70();
        CreateSize75();
        CreateSize8();
        CreateSize85Dec();
        CreateSize80();
        CreateSize85();
        CreateSize86();
        CreateSize9();
        CreateSize90();
        CreateSize95();
        CreateSize95Dec();
        CreateSize92();
        CreateSize94();
        CreateSize98();
        CreateSize98_104();
        CreateL();
        CreateM();
        CreateS();
        CreateXL();
        CreateSizeW28();
        CreateSizeW30();
        CreateSizeW32();
        CreateSizeW34();
        CreateSizeW36();
        CreateSizeW38();
        CreateSizeW40();
        CreateSizeW42();
        CreateSizeXS();
        CreateSizeXXL();
        CreateSizeXXS();
        CreateSizeXXXL();
        CreateSize35_38();
        CreateSize39_42();
        CreateSize43_46();
        CreateSize43_45();
        CreateSize45_47();
        CreateSize47_49();
        CreateSize49_51();
        CreateSize17Half();
        CreateSize18Half();
        CreateSize36_38();
        CreateSize38_40();
        CreateSize40_42();
        CreateSize42_44();
        CreateSize44_46();
        CreateSize48_50();
        CreateSize52_54();
        CreateSize155();
        CreateSize157();
        CreateSize159();
        CreateSize162();
        CreateSize165();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateSize49();
        CreateSizeLXL();
    end;

    //CreateSizesTotal
    procedure CreateNoSize(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSingleDashTok(), SizeRunModule.GetNoSizeLbl());
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize1(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize1Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize10(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize10Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize105Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize105DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize100(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize100Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize100ML(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize100MLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize102(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize102Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize104(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize104Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize105(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize105Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize106(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize106Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize11(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize11Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize115Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize115DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize110(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize110Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize110_116(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize110_116Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize114(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize114Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize115(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize115Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize116(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize116Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize12(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize12Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize125Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize125DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize120(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize120Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize122(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize122Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize122_128(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize122_128Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize125(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize125Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize128(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize128Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize13(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize13Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize130(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize130Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize134(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize134Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize134_140(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize134_140Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize14(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize14Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize140(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize140Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize146(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize146Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize146_152(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize146_152Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize15(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize15Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize152(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize152Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize158(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize158Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize16(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize16Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize164(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize164Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize17(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize17Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize170(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize170Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize176(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize176Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize18(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize18Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize19(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize19Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize2(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize2Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize200ML(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize200MLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize20(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize20Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize21(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize21Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize22(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize22Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize23(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize23Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize24(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize24Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize25(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize25Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize250ML(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize250MLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize26(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize26Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize27(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize27Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize28(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize28Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize29(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize29Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize3(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize3Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize35Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize35DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize30(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize30Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize300ML(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize300MLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize31(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize31Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize32(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize32Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize33(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize33Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize34(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize34Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize35(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize35Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize36(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize36Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize365Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize365DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize37(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize37Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize375Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize375DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize38(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize38Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize385Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize385DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize39(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize39Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize395Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize395DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize4(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize4Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize45Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize45DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize40(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize40Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize405Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize405DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize41(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize41Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize415Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize415DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize42(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize42Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize43(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize43Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize44(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize44Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize45(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize45Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize46(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize46Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize47(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize47Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize48(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize48Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize49(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize49Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize5(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize5Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize50(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize50Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize55Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize55DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize51(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize51Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize52(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize52Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize53(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize53Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize54(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize54Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize55(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize55Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize56(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize56Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize57(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize57Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize58(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize58Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize59(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize59Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize6(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize6Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize65Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize65DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize60(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize60Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize61(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize61Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize62(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize62Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize64(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize64Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize65(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize65Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize66(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize66Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize68(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize68Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize7(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize7Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize75Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize75DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize70(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize70Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize75(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize75Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize8(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize8Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize85Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize85DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize80(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize80Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize85(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize85Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize86(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize86Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize9(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize9Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize90(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize90Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize95(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize95Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize95Dec(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize95DecTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize92(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize92Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize94(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize94Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize98(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize98Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize98_104(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize98_104Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateL(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateM(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetMTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateS(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateXL(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetXLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeW28(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeW28Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeW30(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeW30Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeW32(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeW32Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeW34(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeW34Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeW36(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeW36Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeW38(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeW38Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeW40(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeW40Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeW42(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeW42Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeLXL(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeLXLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeXS(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeXSTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeXXL(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeXXLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeXXS(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeXXSTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSizeXXXL(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSizeXXXLTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize35_38(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize35_38Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize39_42(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize39_42Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize43_46(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize43_46Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize43_45(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize43_45Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize45_47(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize45_47Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize47_49(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize47_49Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize49_51(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize49_51Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize17Half(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize17HalfTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize18Half(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize18HalfTok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize36_38(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize36_38Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize38_40(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize38_40Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize40_42(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize40_42Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize42_44(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize42_44Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize44_46(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize44_46Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize48_50(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize48_50Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize52_54(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize52_54Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize155(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize155Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize157(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize157Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize159(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize159Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize162(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize162Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;

    procedure CreateSize165(): Code[10]
    begin
        Clear(BETFNSizesTotalGlobal);
        CreateSizesTotal(BETFNSizesTotalGlobal, SizeModule.GetSize165Tok(), '');
        exit(BETFNSizesTotalGlobal.Code);
    end;


    //Methoden
    local procedure CreateSizesTotal(var BETFNSizesTotal: Record "BET FN Sizes Total"; SizeCode: Code[10]; SizeDescription: Text[30])
    begin
        if not BETFNSizesTotal.Get(SizeCode) then begin
            BETFNSizesTotal.Init();
            BETFNSizesTotal.Validate(Code, SizeCode);
            BETFNSizesTotal.Validate(Description, SizeDescription);
            BETFNSizesTotal.Insert(true);
        end;
    end;
}
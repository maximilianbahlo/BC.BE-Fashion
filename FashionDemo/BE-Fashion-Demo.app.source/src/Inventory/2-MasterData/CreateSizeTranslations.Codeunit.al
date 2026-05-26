namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.Address;

codeunit 5240885 "Create Size Translations"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Country Size Tranln" = ri,
        tabledata "Country/Region" = rm;

    var
        BETFNCountrySizeTranlnGlobal: Record "BET FN Country Size Tranln";
        SizeModule: Codeunit "Create Size";
        SizeRunModule: Codeunit "Create Size Run";
        CountryModule: Codeunit "Country/Region";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        //CreateCountrySizeTranslations
        Create34_36DgFrTranslation();
        Create36_38DgFrTranslation();
        Create38_40DgFrTranslation();
        Create40_42DgFrTranslation();
        Create42_44DgFrTranslation();
        Create44_46DgFrTranslation();
        Create46_48DgFrTranslation();
        Create48_50DgFrTranslation();
        Create50_52DgFrTranslation();
        Create52_54DgFrTranslation();
        Create54_56DgFrTranslation();
        Create56_58DgFrTranslation();
        Create34_40DgItTranslation();
        Create36_42DgItTranslation();
        Create38_44DgItTranslation();
        Create40_46DgItTranslation();
        Create42_48DgItTranslation();
        Create44_50DgItTranslation();
        Create46_52DgItTranslation();
        Create48_54DgItTranslation();
        Create50_56DgItTranslation();
        Create52_58DgItTranslation();
        Create54_60DgItTranslation();
        Create56_62DgItTranslation();
    end;

    //CreateCountrySizeTranslations
    procedure Create34_36DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), CountryModule.CreateFrance(), SizeModule.CreateSize36(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create36_38DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), CountryModule.CreateFrance(), SizeModule.CreateSize38(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create38_40DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), CountryModule.CreateFrance(), SizeModule.CreateSize40(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create40_42DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), CountryModule.CreateFrance(), SizeModule.CreateSize42(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create42_44DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), CountryModule.CreateFrance(), SizeModule.CreateSize44(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create44_46DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), CountryModule.CreateFrance(), SizeModule.CreateSize46(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create46_48DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), CountryModule.CreateFrance(), SizeModule.CreateSize48(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create48_50DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), CountryModule.CreateFrance(), SizeModule.CreateSize50(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create50_52DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), CountryModule.CreateFrance(), SizeModule.CreateSize52(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create52_54DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), CountryModule.CreateFrance(), SizeModule.CreateSize54(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create54_56DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), CountryModule.CreateFrance(), SizeModule.CreateSize56(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create56_58DgFrTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), CountryModule.CreateFrance(), SizeModule.CreateSize58(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create34_40DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), CountryModule.CreateItaly(), SizeModule.CreateSize40(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create36_42DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), CountryModule.CreateItaly(), SizeModule.CreateSize42(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create38_44DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), CountryModule.CreateItaly(), SizeModule.CreateSize44(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create40_46DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), CountryModule.CreateItaly(), SizeModule.CreateSize46(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create42_48DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), CountryModule.CreateItaly(), SizeModule.CreateSize48(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create44_50DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), CountryModule.CreateItaly(), SizeModule.CreateSize50(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create46_52DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), CountryModule.CreateItaly(), SizeModule.CreateSize52(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create48_54DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), CountryModule.CreateItaly(), SizeModule.CreateSize54(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create50_56DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize50(), CountryModule.CreateItaly(), SizeModule.CreateSize56(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create52_58DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize52(), CountryModule.CreateItaly(), SizeModule.CreateSize58(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create54_60DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize54(), CountryModule.CreateItaly(), SizeModule.CreateSize60(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;

    procedure Create56_62DgItTranslation() Result: List of [Code[10]]
    begin
        Clear(BETFNCountrySizeTranlnGlobal);
        CreateCountrySizeTranslation(BETFNCountrySizeTranlnGlobal, SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize56(), CountryModule.CreateItaly(), SizeModule.CreateSize62(), '');

        Result.Add(BETFNCountrySizeTranlnGlobal."Size Run");
        Result.Add(BETFNCountrySizeTranlnGlobal.Size);
        Result.Add(BETFNCountrySizeTranlnGlobal."Country Code");
    end;


    local procedure CreateCountrySizeTranslation(var BETFNCountrySizeTranln: Record "BET FN Country Size Tranln"; SizeRunCode: Code[10]; SizeCode: Code[10]; CountryCode: Code[10]; RefSizeCode: Code[10]; Description: Text[50])
    var
        CountryRegion: Record "Country/Region";
    begin
        if BETFNCountrySizeTranln.Get(SizeRunCode, SizeCode, CountryCode) then
            exit;

        if CountryRegion.Get(CountryCode) then begin
            CountryRegion.Validate("BET FN Reference Size", true);
            CountryRegion.Modify(false);
        end;

        BETFNCountrySizeTranln.Init();
        BETFNCountrySizeTranln.Validate("Size Run", SizeRunCode);
        BETFNCountrySizeTranln.Validate(Size, SizeCode);
        BETFNCountrySizeTranln.Validate("Country Code", CountryCode);
        BETFNCountrySizeTranln.Validate("Reference Size", RefSizeCode);
        BETFNCountrySizeTranln.Validate(Description, Description);
        BETFNCountrySizeTranln.Insert(true);
    end;
}
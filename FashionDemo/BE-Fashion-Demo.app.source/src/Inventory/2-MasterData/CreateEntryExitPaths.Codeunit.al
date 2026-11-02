namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.Address;
using Microsoft.Inventory.Intrastat;
using Microsoft.Inventory.Item;
codeunit 5241222 "Create Entry/Exit Paths"
{

    Access = Internal;
    Permissions = tabledata "Entry/Exit Point" = ri;

    var
        EntryExitPointGlobal: Record "Entry/Exit Point";
        AdressLabels: Codeunit "All Address Labels";
        TokModul: Codeunit "Inventory Label Tok";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        // Entry/Exit Points used by Warehouse Receipts (always needed)
        CreateShanghaiEntryExitPoint();
        CreateNingboEntryExitPoint();
        CreateHongKongEntryExitPoint();
        CreateChittagongEntryExitPoint();
        CreateChennaiEntryExitPoint();
        CreateRotterdamEntryExitPoint();
        CreateHamburgEntryExitPoint();
        CreateFrankfurtAmMainEntryExitPoint();
        CreateAntwerpEntryExitPoint();
        CreateBremerhavenEntryExitPoint();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateDubaiEntryExitPoint();
        CreateIstanbulEntryExitPoint();

        // Additional Entry/Exit Points (0011-0100)
        CreateShenzhenEntryExitPoint();
        CreateBusanEntryExitPoint();
        CreateGuangzhouEntryExitPoint();
        CreateQingdaoEntryExitPoint();
        CreateTianjinEntryExitPoint();
        CreateXiamenEntryExitPoint();
        CreateKaohsiungEntryExitPoint();
        CreateKeelungEntryExitPoint();
        CreateYokohamaEntryExitPoint();
        CreateTokyoEntryExitPoint();
        CreateSingaporeEntryExitPoint();
        CreateHoChiMinhCityEntryExitPoint();
        CreateBangkokEntryExitPoint();
        CreateJakartaEntryExitPoint();
        CreateManilaEntryExitPoint();
        CreateMumbaiEntryExitPoint();
        CreateKolkataEntryExitPoint();
        CreateColomboEntryExitPoint();
        CreateKarachiEntryExitPoint();
        CreateDhakaEntryExitPoint();
        CreateJeddahEntryExitPoint();
        CreateAbuDhabiEntryExitPoint();
        CreateMuscatEntryExitPoint();
        CreateKuwaitCityEntryExitPoint();
        CreateDohaEntryExitPoint();
        CreateBahrainEntryExitPoint();
        CreateAqabaEntryExitPoint();
        CreateBeirutEntryExitPoint();
        CreateHaifaEntryExitPoint();
        CreateMersinEntryExitPoint();
        CreateFelixstoweEntryExitPoint();
        CreateGothenburgEntryExitPoint();
        CreateCopenhagenEntryExitPoint();
        CreateHelsinkiEntryExitPoint();
        CreateOsloEntryExitPoint();
        CreateStPetersburgEntryExitPoint();
        CreateGdanskEntryExitPoint();
        CreateRigaEntryExitPoint();
    end;

    procedure CreateShanghaiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0001Tok(), AdressLabels.GetShanghaiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateNingboEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0002Tok(), AdressLabels.GetNingboLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHongKongEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0003Tok(), AdressLabels.GetHongKongLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateChittagongEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0004Tok(), AdressLabels.GetChittagongLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateChennaiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0005Tok(), AdressLabels.GetChennaiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateDubaiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0006Tok(), AdressLabels.GetDubaiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateIstanbulEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0007Tok(), AdressLabels.GetIstanbulLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateRotterdamEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0008Tok(), AdressLabels.GetRotterdamLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHamburgEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0009Tok(), AdressLabels.GetHamburgLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateFrankfurtAmMainEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0010Tok(), AdressLabels.GetFrankfurtAmMainLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateShenzhenEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0011Tok(), AdressLabels.GetShenzhenLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBusanEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0012Tok(), AdressLabels.GetBusanLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateGuangzhouEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0013Tok(), AdressLabels.GetGuangzhouLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateQingdaoEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0014Tok(), AdressLabels.GetQingdaoLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateTianjinEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0015Tok(), AdressLabels.GetTianjinLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateXiamenEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0016Tok(), AdressLabels.GetXiamenLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateKaohsiungEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0017Tok(), AdressLabels.GetKaohsiungLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateKeelungEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0018Tok(), AdressLabels.GetKeelungLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateYokohamaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0019Tok(), AdressLabels.GetYokohamaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateTokyoEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0020Tok(), AdressLabels.GetTokyoLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateSingaporeEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0021Tok(), AdressLabels.GetSingaporeLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHoChiMinhCityEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0022Tok(), AdressLabels.GetHoChiMinhCityLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBangkokEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0023Tok(), AdressLabels.GetBangkokLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateJakartaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0024Tok(), AdressLabels.GetJakartaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateManilaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0025Tok(), AdressLabels.GetManilaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateMumbaiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0026Tok(), AdressLabels.GetMumbaiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateKolkataEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0027Tok(), AdressLabels.GetKolkataLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateColomboEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0028Tok(), AdressLabels.GetColomboLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateKarachiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0029Tok(), AdressLabels.GetKarachiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateDhakaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0030Tok(), AdressLabels.GetDhakaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateJeddahEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0031Tok(), AdressLabels.GetJeddahLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateAbuDhabiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0032Tok(), AdressLabels.GetAbuDhabiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateMuscatEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0033Tok(), AdressLabels.GetMuscatLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateKuwaitCityEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0034Tok(), AdressLabels.GetKuwaitCityLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateDohaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0035Tok(), AdressLabels.GetDohaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBahrainEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0036Tok(), AdressLabels.GetBahrainLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateAqabaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0037Tok(), AdressLabels.GetAqabaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBeirutEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0038Tok(), AdressLabels.GetBeirutLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHaifaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0039Tok(), AdressLabels.GetHaifaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateMersinEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0040Tok(), AdressLabels.GetMersinLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateAntwerpEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0041Tok(), AdressLabels.GetAntwerpLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBremerhavenEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0042Tok(), AdressLabels.GetBremerhavenLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateFelixstoweEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0043Tok(), AdressLabels.GetFelixstoweLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateGothenburgEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0044Tok(), AdressLabels.GetGothenburgLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateCopenhagenEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0045Tok(), AdressLabels.GetCopenhagenLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHelsinkiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0046Tok(), AdressLabels.GetHelsinkiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateOsloEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0047Tok(), AdressLabels.GetOsloLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateStPetersburgEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0048Tok(), AdressLabels.GetStPetersburgLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateGdanskEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0049Tok(), AdressLabels.GetGdanskLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateRigaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0050Tok(), AdressLabels.GetRigaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    local procedure CreateEntryExitPoint(var EntryExitPoint: Record "Entry/Exit Point"; EntryExitPointCode: Code[10]; Desc: Text[100])
    begin
        if not EntryExitPoint.Get(EntryExitPointCode) then begin
            EntryExitPoint.Init();
            EntryExitPoint.Validate(Code, EntryExitPointCode);
            EntryExitPoint.Validate(Description, Desc);
            EntryExitPoint.Insert(true);
        end;
    end;
}

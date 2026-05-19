namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Intrastat;
using Microsoft.Foundation.Address;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Demo.Tool;
codeunit 5240922 "Create Entry/Exit Paths"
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
                  tabledata Item = rimd,
                  tabledata "Entry/Exit Point" = rimd;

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
        CreateLeHavreEntryExitPoint();
        CreateMarseilleEntryExitPoint();
        CreateBarcelonaEntryExitPoint();
        CreateValenciaEntryExitPoint();
        CreateGenoaEntryExitPoint();
        CreateNaplesEntryExitPoint();
        CreatePiraeusEntryExitPoint();
        CreateLisbonEntryExitPoint();
        CreateAlgecirasEntryExitPoint();
        CreateGioiaTauroEntryExitPoint();
        CreateNewYorkEntryExitPoint();
        CreateLosAngelesEntryExitPoint();
        CreateLongBeachEntryExitPoint();
        CreateSavannahEntryExitPoint();
        CreateHoustonEntryExitPoint();
        CreateCharlestonEntryExitPoint();
        CreateSeattleEntryExitPoint();
        CreateMiamiEntryExitPoint();
        CreateMontrealEntryExitPoint();
        CreateVancouverEntryExitPoint();
        CreateSantosEntryExitPoint();
        CreateBuenosAiresEntryExitPoint();
        CreateCallaoEntryExitPoint();
        CreateCartagenaEntryExitPoint();
        CreateManzanilloMXEntryExitPoint();
        CreateBalboaEntryExitPoint();
        CreateKingstonEntryExitPoint();
        CreateSanJuanEntryExitPoint();
        CreateValparaisoEntryExitPoint();
        CreateGuayaquilEntryExitPoint();
        CreateDurbanEntryExitPoint();
        CreateCapeTownEntryExitPoint();
        CreateMombasaEntryExitPoint();
        CreateLagosEntryExitPoint();
        CreateDarEsSalaamEntryExitPoint();
        CreateDjiboutiEntryExitPoint();
        CreatePortSaidEntryExitPoint();
        CreateAlexandriaEntryExitPoint();
        CreateCasablancaEntryExitPoint();
        CreateTangerMedEntryExitPoint();
        CreateMelbourneEntryExitPoint();
        CreateSydneyEntryExitPoint();
        CreateAucklandEntryExitPoint();
        CreateBrisbaneEntryExitPoint();
        CreateTaurangaEntryExitPoint();
        CreateFremantleEntryExitPoint();
        CreatePortKlangEntryExitPoint();
        CreateTanjungPelepasEntryExitPoint();
        CreateLaemChabangEntryExitPoint();
        CreateHaiPhongEntryExitPoint();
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

    procedure CreateLeHavreEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0051Tok(), AdressLabels.GetLeHavreLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateMarseilleEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0052Tok(), AdressLabels.GetMarseilleLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBarcelonaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0053Tok(), AdressLabels.GetBarcelonaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateValenciaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0054Tok(), AdressLabels.GetValenciaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateGenoaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0055Tok(), AdressLabels.GetGenoaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateNaplesEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0056Tok(), AdressLabels.GetNaplesLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreatePiraeusEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0057Tok(), AdressLabels.GetPiraeusLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateLisbonEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0058Tok(), AdressLabels.GetLisbonLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateAlgecirasEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0059Tok(), AdressLabels.GetAlgecirasLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateGioiaTauroEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0060Tok(), AdressLabels.GetGioiaTauroLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateNewYorkEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0061Tok(), AdressLabels.GetNewYorkLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateLosAngelesEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0062Tok(), AdressLabels.GetLosAngelesLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateLongBeachEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0063Tok(), AdressLabels.GetLongBeachLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateSavannahEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0064Tok(), AdressLabels.GetSavannahLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHoustonEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0065Tok(), AdressLabels.GetHoustonLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateCharlestonEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0066Tok(), AdressLabels.GetCharlestonLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateSeattleEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0067Tok(), AdressLabels.GetSeattleLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateMiamiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0068Tok(), AdressLabels.GetMiamiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateMontrealEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0069Tok(), AdressLabels.GetMontrealLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateVancouverEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0070Tok(), AdressLabels.GetVancouverLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateSantosEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0071Tok(), AdressLabels.GetSantosLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBuenosAiresEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0072Tok(), AdressLabels.GetBuenosAiresLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateCallaoEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0073Tok(), AdressLabels.GetCallaoLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateCartagenaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0074Tok(), AdressLabels.GetCartagenaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateManzanilloMXEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0075Tok(), AdressLabels.GetManzanilloMXLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBalboaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0076Tok(), AdressLabels.GetBalboaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateKingstonEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0077Tok(), AdressLabels.GetKingstonLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateSanJuanEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0078Tok(), AdressLabels.GetSanJuanLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateValparaisoEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0079Tok(), AdressLabels.GetValparaisoLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateGuayaquilEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0080Tok(), AdressLabels.GetGuayaquilLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateDurbanEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0081Tok(), AdressLabels.GetDurbanLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateCapeTownEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0082Tok(), AdressLabels.GetCapeTownLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateMombasaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0083Tok(), AdressLabels.GetMombasaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateLagosEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0084Tok(), AdressLabels.GetLagosLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateDarEsSalaamEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0085Tok(), AdressLabels.GetDarEsSalaamLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateDjiboutiEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0086Tok(), AdressLabels.GetDjiboutiLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreatePortSaidEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0087Tok(), AdressLabels.GetPortSaidLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateAlexandriaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0088Tok(), AdressLabels.GetAlexandriaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateCasablancaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0089Tok(), AdressLabels.GetCasablancaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateTangerMedEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0090Tok(), AdressLabels.GetTangerMedLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateMelbourneEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0091Tok(), AdressLabels.GetMelbourneLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateSydneyEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0092Tok(), AdressLabels.GetSydneyLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateAucklandEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0093Tok(), AdressLabels.GetAucklandLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateBrisbaneEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0094Tok(), AdressLabels.GetBrisbaneLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateTaurangaEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0095Tok(), AdressLabels.GetTaurangaLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateFremantleEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0096Tok(), AdressLabels.GetFremantleLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreatePortKlangEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0097Tok(), AdressLabels.GetPortKlangLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateTanjungPelepasEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0098Tok(), AdressLabels.GetTanjungPelepasLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateLaemChabangEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0099Tok(), AdressLabels.GetLaemChabangLbl());
        exit(EntryExitPointGlobal.Code);
    end;

    procedure CreateHaiPhongEntryExitPoint(): Code[10]
    begin
        Clear(EntryExitPointGlobal);
        CreateEntryExitPoint(EntryExitPointGlobal, TokModul.GetEntryExitPoint0100Tok(), AdressLabels.GetHaiPhongLbl());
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
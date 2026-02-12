namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;

codeunit 5594409 "Create Brand"
{
    Access = Internal;
    Permissions = tabledata "BET FN Brand" = ir;

    var
        BETFNBrandGlobal: Record "BET FN Brand";
        LabelMgmt: Codeunit "Inventory Label Mgmt";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateCoutureBrand();
        CreateThreadsBrand();
        CreateNexusBrand();
        CreatePoshBrand();
        CreateChromaBrand();
        CreateRadiantBrand();
        CreateNovaBrand();
        CreateInStyleBrand();
        CreateDreamBrand();
        CreateVerveBrand();
        CreateZephyrBrand();
        CreateNebulaBrand();
        CreatePantheonBrand();
        CreateWhimsyBrand();
        CreateMirageBrand();
        CreateEpicBrand();
        CreateNectarBrand();
        CreateDrapesBrand();
        CreateZenithBrand();
        CreateCrazeBrand();
        CreateVelourBrand();
        CreateRaimentBrand();
        CreateEtherealBrand();
        CreateMystiqueBrand();
        CreateVortexBrand();
        CreateZestBrand();
        CreateCrestBrand();
        CreateEchoBrand();
        CreateVervoBrand();
        CreateVanguardBrand();
        CreateEmberBrand();
        CreateCrimsonBrand();
        CreateObsidianBrand();
        CreateMosaicBrand();
        CreatePulseBrand();
        CreateNoirBrand();
        CreateOpalBrand();
        CreateEnchantBrand();
        CreateArcaneBrand();
        CreateMytikasBrand();
        CreateVividBrand();
        CreateEnigmaBrand();
        CreateTrendyBrand();
        CreateRhapsodyBrand();
        CreateCrystalBrand();
        CreateSynergyBrand();
        CreateNouveauBrand();
        CreateEclatBrand();
        CreateElysiumBrand();
        CreateEonBrand();
        CreateCipherBrand();
        CreateQuasarBrand();
        CreateRiftBrand();
        CreatePetalBrand();
        CreateOdysseyBrand();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateFashionBrand();
        CreateVelvetBrand();
        CreateUrbanBrand();
        CreateQuirkBrand();
        CreateLuxeBrand();
        CreateFlareBrand();
        CreateEleganceBrand();
        CreateLushBrand();
        CreateStyleBrand();
        CreateStitchBrand();
        CreateVistaBrand();
        CreateStellarBrand();
        CreateOutdoorBrand();
        CreateSilhouetteBrand();
        CreateOasisBrand();
        CreateKoutureBrand();
        CreatePanacheBrand();
        CreateCeruleanBrand();
        CreateHarmonicBrand();
        CreateStrideBrand();
    end;

    procedure CreateFashionBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetFashionLbl(), LabelMgmt.GetBETernaFashionLbl());
        exit(BETFNBrandGlobal.Code)
    end;

    procedure CreateVelvetBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetVelvetLbl(), LabelMgmt.GetVelvetVistaLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateUrbanBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetUrbanLbl(), LabelMgmt.GetUrbanLoomLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateQuirkBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetQuirkLbl(), LabelMgmt.GetQuirkChicLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateLuxeBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetLuxeLbl(), LabelMgmt.GetLuminaLuxeLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateFlareBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetFlareLbl(), LabelMgmt.GetFlareFusionLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEleganceBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEleganceLbl(), LabelMgmt.GetEnigmaEleganceLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateLushBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetLushLbl(), LabelMgmt.GetLushLoomLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateStyleBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetStyleLbl(), LabelMgmt.GetAuroraStyleLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateCoutureBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetCoutureLbl(), LabelMgmt.GetCelestialCoutureLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateThreadsBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetThreadsLbl(), LabelMgmt.GetElysianThreadsLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateNexusBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetNexusLbl(), LabelMgmt.GetNexusVogueLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreatePoshBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetPoshLbl(), LabelMgmt.GetPoshAlchemyLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateStitchBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetStitchLbl(), LabelMgmt.GetSolsticeStitchLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateChromaBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetChromaLbl(), LabelMgmt.GetChromaCraftLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateVistaBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetVistaLbl(), LabelMgmt.GetVerveVistaLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateRadiantBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetRadiantLbl(), LabelMgmt.GetRadiantReverieLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateNovaBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetNovaLbl(), LabelMgmt.GetNovaNestLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateInStyleBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetInStyleLbl(), LabelMgmt.GetInfinityInStyleLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateDreamBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetDreamLbl(), LabelMgmt.GetDreamWeaveWearLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateVerveBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetVerveLbl(), LabelMgmt.GetVelvetVerveLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateZephyrBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetZephyrLbl(), LabelMgmt.GetZenithZephyrLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateNebulaBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetNebulaLbl(), LabelMgmt.GetNebulaNicheLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreatePantheonBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetPantheonLbl(), LabelMgmt.GetPantheonPulseLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateWhimsyBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetWhimsyLbl(), LabelMgmt.GetWhimsyWardrobeLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateStellarBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetStellarLbl(), LabelMgmt.GetStellarSartorialLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateMirageBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetMirageLbl(), LabelMgmt.GetMirageModeLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEpicBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEpicLbl(), LabelMgmt.GetEpicLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateNectarBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetNectarLbl(), LabelMgmt.GetNebulaNectarLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateDrapesBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetDrapesLbl(), LabelMgmt.GetDreamDrapesLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateZenithBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetZenithLbl(), LabelMgmt.GetZenithZaraLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateCrazeBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetCrazeLbl(), LabelMgmt.GetCelestiaCrazeLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateVelourBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetVelourLbl(), LabelMgmt.GetVelourVirtuosoLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateRaimentBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetRaimentLbl(), LabelMgmt.GetRadiantRaimentLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEtherealBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEtherealLbl(), LabelMgmt.GetEtherealEmbraceLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateMystiqueBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetMystiqueLbl(), LabelMgmt.GetMystiqueMingleLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateVortexBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetVortexLbl(), LabelMgmt.GetVogueVortexLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateOutdoorBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetOutdoorLbl(), LabelMgmt.GetOutdoorLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateZestBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetZestLbl(), LabelMgmt.GetZephyrZestLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateCrestBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetCrestLbl(), LabelMgmt.GetCrestCoutureLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEchoBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEchoLbl(), LabelMgmt.GetEchoEnsembleLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateVervoBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetVervoLbl(), LabelMgmt.GetVerveVortexLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateVanguardBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetVanguardLbl(), LabelMgmt.GetVelvetVanguardLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEmberBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEmberLbl(), LabelMgmt.GetEmberEmporiumLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateCrimsonBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetCrimsonLbl(), LabelMgmt.GetCrimsonCraftLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateObsidianBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetObsidianLbl(), LabelMgmt.GetObsidianOrbitLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateMosaicBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetMosaicLbl(), LabelMgmt.GetMosaicMingleLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateSilhouetteBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetSilhouetteLbl(), LabelMgmt.GetSableSilhouetteLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreatePulseBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetPulseLbl(), LabelMgmt.GetPulseParagonLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateNoirBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetNoirLbl(), LabelMgmt.GetNoirNicheLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateOpalBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetOpalLbl(), LabelMgmt.GetOpalOvationLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEnchantBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEnchantLbl(), LabelMgmt.GetEnchantEssenceLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateArcaneBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetApparelLbl(), LabelMgmt.GetArcaneApparelLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateMytikasBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetMytikasLbl(), LabelMgmt.GetMystikasLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateVividBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetVividLbl(), LabelMgmt.GetVividWhimLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEnigmaBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEnigmaLbl(), LabelMgmt.GetEnigmaEnsembleLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateTrendyBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetTrendyLbl(), LabelMgmt.GetTrendyLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateRhapsodyBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetRhapsodyLbl(), LabelMgmt.GetRhapsodyRaimentLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateCrystalBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetCrystalLbl(), LabelMgmt.GetCrystalDeluxeLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateSynergyBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetSynergyLbl(), LabelMgmt.GetSvelteSynergyLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateNouveauBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetNouveauLbl(), LabelMgmt.GetNebulaNouveauLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateOasisBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetOasisLbl(), LabelMgmt.GetOpulentOasisLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateKoutureBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetKoutureLbl(), LabelMgmt.GetKaleidoKoutureLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEclatBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEclatLbl(), LabelMgmt.GetEmberEclatLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateElysiumBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetElysiumLbl(), LabelMgmt.GetElysiumLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreatePanacheBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetPanacheLbl(), LabelMgmt.GetPinnaclePanacheLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateCeruleanBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetCeruleanLbl(), LabelMgmt.GetCeruleanCrazeLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateEonBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetEonLbl(), LabelMgmt.GetEnigmaEonLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateHarmonicBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetHarmonicLbl(), LabelMgmt.GetHarmonicHauteLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateCipherBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetCipherLbl(), LabelMgmt.GetCelestialCipherLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateQuasarBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetQuasarLbl(), LabelMgmt.GetQuasarQuintetLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateRiftBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetRiftLbl(), LabelMgmt.GetRadiantRiftLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreatePetalBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetPetalLbl(), LabelMgmt.GetPoshPetalLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateOdysseyBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetOdysseyLbl(), LabelMgmt.GetOdysseyOutfitLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    procedure CreateStrideBrand(): Code[10]
    begin
        Clear(BETFNBrandGlobal);
        CreateBrand(BETFNBrandGlobal, LabelMgmt.GetStrideLbl(), LabelMgmt.GetStellarStrideLbl());
        exit(BETFNBrandGlobal.Code);
    end;

    local procedure CreateBrand(var BETFNBrand: Record "BET FN Brand"; BrandCode: Code[10]; BrandDescription: Text[30])
    begin
        if not BETFNBrand.Get(BrandCode) then begin
            BETFNBrand.Init();
            BETFNBrand.Validate(Code, CopyStr(BrandCode, 1, MaxStrLen(BETFNBrand.Code)));
            BETFNBrand.Validate(Description, CopyStr(BrandDescription, 1, MaxStrLen(BETFNBrand.Description)));
            BETFNBrand.Insert(true);
        end;
    end;
}

namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5240942 "Contact Labels"
{
    Access = Internal;

    var
        // ========================================
        // CONTACT NAMES
        // ========================================
        AndreasBaumannLbl: Label 'Andreas Baumann';
        BarbaraSchneiderLbl: Label 'Barbara Schneider';
        BertGrimmigLbl: Label 'Bert Grimmig';
        ChristianeMeuserLbl: Label 'Christiane Meuser';
        ClaudiaPetersLbl: Label 'Claudia Peters';
        DanielHartmannLbl: Label 'Daniel Hartmann';
        EmmaMayerLbl: Label 'Emma Mayer';
        FranziskaLorenzLbl: Label 'Franziska Lorenz';
        FrThomäLbl: Label 'Fr. Thomä';
        HerrJuHuLbl: Label 'Herr Ju Hu';
        HerrMustermannLbl: Label 'Herr Mustermann';
        JohannesSchwarzLbl: Label 'Johannes Schwarz';
        LauraSchneiderLbl: Label 'Laura Schneider';
        MarieWachmannLbl: Label 'Marie Wachmann';
        MarkusKranzLbl: Label 'Markus Kranz';
        MonikaBüscherLbl: Label 'Monika Büscher';
        ReinerGrathwohlLbl: Label 'Reiner Grathwohl';
        SebastianPrankeLbl: Label 'Sebastian Pranke';
        SimoneGärtnerLbl: Label 'Simone Gärtner';
        SophieMüllerLbl: Label 'Sophie Müller';
        VanessaKleinLbl: Label 'Vanessa Klein';
        VincentGroßeLbl: Label 'Vincent Große';
        WinfriedWeberLbl: Label 'Winfried Weber';
        WolfgangKruseLbl: Label 'Wolfgang Kruse';

        // ========================================
        // CONTACT TOKENS
        // ========================================
        ContactBevadDavonTok: Label 'ContactBevadDavon', Locked = true;
        ContactBevadTok: Label 'ContactBevad', Locked = true;
        ContactBevadaVadinaTok: Label 'ContactBevadaVadina', Locked = true;
        ContactDevabaVadebaTok: Label 'ContactDevabaVadeba', Locked = true;

    // ========================================
    // GETTERS: CONTACT NAMES
    // ========================================

    procedure GetAndreasBaumannLbl(): Text[30]
    begin
        exit(AndreasBaumannLbl);
    end;

    procedure GetBarbaraSchneiderLbl(): Text[30]
    begin
        exit(BarbaraSchneiderLbl);
    end;

    procedure GetBertGrimmigLbl(): Text[30]
    begin
        exit(BertGrimmigLbl);
    end;

    procedure GetChristianeMeuserLbl(): Text[30]
    begin
        exit(ChristianeMeuserLbl);
    end;

    procedure GetClaudiaPetersLbl(): Text[30]
    begin
        exit(ClaudiaPetersLbl);
    end;

    procedure GetDanielHartmannLbl(): Text[30]
    begin
        exit(DanielHartmannLbl);
    end;

    procedure GetEmmaMayerLbl(): Text[30]
    begin
        exit(EmmaMayerLbl);
    end;

    procedure GetFranziskaLorenzLbl(): Text[30]
    begin
        exit(FranziskaLorenzLbl);
    end;

    procedure GetFrThomäLbl(): Text[30]
    begin
        exit(FrThomäLbl);
    end;

    procedure GetHerrJuHuLbl(): Text[30]
    begin
        exit(HerrJuHuLbl);
    end;

    procedure GetHerrMustermannLbl(): Text[30]
    begin
        exit(HerrMustermannLbl);
    end;

    procedure GetJohannesSchwarzLbl(): Text[30]
    begin
        exit(JohannesSchwarzLbl);
    end;

    procedure GetLauraSchneiderLbl(): Text[30]
    begin
        exit(LauraSchneiderLbl);
    end;

    procedure GetMarieWachmannLbl(): Text[30]
    begin
        exit(MarieWachmannLbl);
    end;

    procedure GetMarkusKranzLbl(): Text[30]
    begin
        exit(MarkusKranzLbl);
    end;

    procedure GetMonikaBüscherLbl(): Text[30]
    begin
        exit(MonikaBüscherLbl);
    end;

    procedure GetReinerGrathwohlLbl(): Text[30]
    begin
        exit(ReinerGrathwohlLbl);
    end;

    procedure GetSebastianPrankeLbl(): Text[30]
    begin
        exit(SebastianPrankeLbl);
    end;

    procedure GetSimoneGärtnerLbl(): Text[30]
    begin
        exit(SimoneGärtnerLbl);
    end;

    procedure GetSophieMüllerLbl(): Text[30]
    begin
        exit(SophieMüllerLbl);
    end;

    procedure GetVanessaKleinLbl(): Text[30]
    begin
        exit(VanessaKleinLbl);
    end;

    procedure GetVincentGroßeLbl(): Text[30]
    begin
        exit(VincentGroßeLbl);
    end;

    procedure GetWinfriedWeberLbl(): Text[30]
    begin
        exit(WinfriedWeberLbl);
    end;

    procedure GetWolfgangKruseLbl(): Text[30]
    begin
        exit(WolfgangKruseLbl);
    end;

    // ========================================
    // GETTERS: CONTACT TOKENS
    // ========================================

    procedure GetContactBevadDavonTok(): Text[100]
    begin
        exit(ContactBevadDavonTok);
    end;

    procedure GetContactBevadTok(): Text[100]
    begin
        exit(ContactBevadTok);
    end;

    procedure GetContactBevadaVadinaTok(): Text[100]
    begin
        exit(ContactBevadaVadinaTok);
    end;

    procedure GetContactDevabaVadebaTok(): Text[100]
    begin
        exit(ContactDevabaVadebaTok);
    end;
}

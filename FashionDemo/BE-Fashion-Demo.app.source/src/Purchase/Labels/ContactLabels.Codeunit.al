namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5241242 "Contact Labels"
{
    Access = Internal;

    var
        // ========================================
        // CONTACT NAMES
        // ========================================
        AndreasBaumannLbl: Label 'Andreas Baumann', MaxLength = 30;
        BarbaraSchneiderLbl: Label 'Barbara Schneider', MaxLength = 30;
        BertGrimmigLbl: Label 'Bert Grimmig', MaxLength = 30;
        ChristianeMeuserLbl: Label 'Christiane Meuser', MaxLength = 30;
        ClaudiaPetersLbl: Label 'Claudia Peters', MaxLength = 30;
        DanielHartmannLbl: Label 'Daniel Hartmann', MaxLength = 30;
        EmmaMayerLbl: Label 'Emma Mayer', MaxLength = 30;
        FranziskaLorenzLbl: Label 'Franziska Lorenz', MaxLength = 30;
        FrThomäLbl: Label 'Fr. Thomä', MaxLength = 30;
        HerrJuHuLbl: Label 'Herr Ju Hu', MaxLength = 30;
        HerrMustermannLbl: Label 'Herr Mustermann', MaxLength = 30;
        JohannesSchwarzLbl: Label 'Johannes Schwarz', MaxLength = 30;
        LauraSchneiderLbl: Label 'Laura Schneider', MaxLength = 30;
        MarieWachmannLbl: Label 'Marie Wachmann', MaxLength = 30;
        MarkusKranzLbl: Label 'Markus Kranz', MaxLength = 30;
        MonikaBüscherLbl: Label 'Monika Büscher', MaxLength = 30;
        ReinerGrathwohlLbl: Label 'Reiner Grathwohl', MaxLength = 30;
        SebastianPrankeLbl: Label 'Sebastian Pranke', MaxLength = 30;
        SimoneGärtnerLbl: Label 'Simone Gärtner', MaxLength = 30;
        SophieMüllerLbl: Label 'Sophie Müller', MaxLength = 30;
        VanessaKleinLbl: Label 'Vanessa Klein', MaxLength = 30;
        VincentGroßeLbl: Label 'Vincent Große', MaxLength = 30;
        WinfriedWeberLbl: Label 'Winfried Weber', MaxLength = 30;
        WolfgangKruseLbl: Label 'Wolfgang Kruse', MaxLength = 30;

        // ========================================
        // CONTACT TOKENS
        // ========================================
        ContactBevadDavonTok: Label 'ContactBevadDavon', Locked = true, MaxLength = 100;
        ContactBevadTok: Label 'ContactBevad', Locked = true, MaxLength = 100;
        ContactBevadaVadinaTok: Label 'ContactBevadaVadina', Locked = true, MaxLength = 100;
        ContactDevabaVadebaTok: Label 'ContactDevabaVadeba', Locked = true, MaxLength = 100;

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

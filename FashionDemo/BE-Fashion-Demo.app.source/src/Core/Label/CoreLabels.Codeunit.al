namespace BeTerna.Fashion.Demo.Core;

codeunit 5240908 "Core Labels"
{
    Access = Internal;

    var
        //Sakes PersonPurchaser
        KCTok: Label 'KC', Locked = true, MaxLength = 20;
        JRTok: Label 'JR', Locked = true, MaxLength = 20;
        LMTok: Label 'LM', Locked = true, MaxLength = 20;
        LGTok: Label 'LG', Locked = true, MaxLength = 20;
        SSTok: Label 'SS', Locked = true, MaxLength = 20;
        MaximilianBahloLbl: Label 'Maximilian Bahlo', MaxLength = 50;
        JoachimRichterLbl: Label 'Joachim Richter', MaxLength = 50;
        LindaMartinLbl: Label 'Linda Martin', MaxLength = 50;
        LisaGonzalezLbl: Label 'Lisa Gonzalez', MaxLength = 50;
        SamuelSmithLbl: Label 'Samuel Smith', MaxLength = 50;

    //Sales PersonPurchaser Getters
    procedure GetKCTok(): Code[20]
    begin
        exit(KCTok);
    end;

    procedure GetJRTok(): Code[20]
    begin
        exit(JRTok);
    end;

    procedure GetLMTok(): Code[20]
    begin
        exit(LMTok);
    end;

    procedure GetLGTok(): Code[20]
    begin
        exit(LGTok);
    end;

    procedure GetSSTok(): Code[20]
    begin
        exit(SSTok);
    end;

    procedure GetMaximilianBahloLbl(): Text[50]
    begin
        exit(MaximilianBahloLbl);
    end;

    procedure GetJoachimRichterLbl(): Text[50]
    begin
        exit(JoachimRichterLbl);
    end;

    procedure GetLindaMartinLbl(): Text[50]
    begin
        exit(LindaMartinLbl);
    end;

    procedure GetLisaGonzalezLbl(): Text[50]
    begin
        exit(LisaGonzalezLbl);
    end;

    procedure GetSamuelSmithLbl(): Text[50]
    begin
        exit(SamuelSmithLbl);
    end;
}

namespace BeTerna.Fashion.Demo.Core;

codeunit 5240908 "Core Labels"
{
    Access = Internal;

    var
        //Sakes PersonPurchaser
        KCTok: Label 'KC';
        JRTok: Label 'JR';
        LMTok: Label 'LM';
        LGTok: Label 'LG';
        SSTok: Label 'SS';
        KatarinaCvetkovicLbl: Label 'Katarina Cvetkovic';
        JoachimRichterLbl: Label 'Joachim Richter';
        LindaMartinLbl: Label 'Linda Martin';
        LisaGonzalezLbl: Label 'Lisa Gonzalez';
        SamuelSmithLbl: Label 'Samuel Smith';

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

    procedure GetKatarinaCvetkovicLbl(): Text[50]
    begin
        exit(KatarinaCvetkovicLbl);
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

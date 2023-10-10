codeunit 50535 "BET FN Create GLN"
{
    trigger OnRun()
    begin
        CreateGLNs();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo GLNs
    /// </summary>
    /// <param name="BETFNGLN"></param>
    /// <param name="GLN"></param>
    local procedure CreateGLN(var BETFNGLN: Record "BET FN GLN"; GLN: Text[13])
    begin
        BETFNGLN.Init();
        BETFNGLN.GLN := GLN;
        BETFNGLN.CalcFields("No. of GLN Participants");
        BETFNGLN.Insert(true);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo GLN participants
    /// </summary>
    /// <param name="BETFNGLNParticipants"></param>
    /// <param name="GLN"></param>
    /// <param name="LineNo"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="SourceNo2"></param>
    /// <param name="ParticipantName"></param>
    /// <param name="ParticipantName2"></param>
    /// <param name="AttachedToComapny"></param>
    /// <param name="BlockedForExport"></param>
    /// <param name="BrandCode"></param>
    /// <param name="BrandDescription"></param>
    local procedure CreateGLNParticipant(var BETFNGLNParticipants: Record "BET FN GLN Participants";
    GLN: Text[13]; LineNo: Integer; SourceType: Option; SourceNo: Code[20]; SourceNo2: Code[10];
    ParticipantName: Text[100]; ParticipantName2: Text[50]; AttachedToComapny: Text[30]; BlockedForExport: Boolean;
    BrandCode: Code[10]; BrandDescription: Code[10])
    begin
        BETFNGLNParticipants.Init();
        BETFNGLNParticipants.GLN := GLN;
        BETFNGLNParticipants."Line No." := LineNo;
        BETFNGLNParticipants."Source Type" := SourceType;
        BETFNGLNParticipants."Source No." := SourceNo;
        BETFNGLNParticipants."Source No. 2" := SourceNo2;
        BETFNGLNParticipants."Source Name" := ParticipantName;
        BETFNGLNParticipants."Source Name 2" := ParticipantName2;
        BETFNGLNParticipants."Attached to Company" := AttachedToComapny;
        BETFNGLNParticipants."Blocked For Export" := BlockedForExport;
        BETFNGLNParticipants."Parameter 1" := BrandCode;
        BETFNGLNParticipants."Parameter 2" := BrandDescription;
        BETFNGLNParticipants.Insert(true);
    end;

    /// <summary>
    /// Creates fashion GLNs
    /// </summary>
    local procedure CreateGLNs()
    var
        BETFNGLN: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
    begin
        //Create GLN Participans
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4042327000000', 0, 5, '', '', '', '', '', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4047355000008', 40000, 5, '', '', '', '', 'BE-Fashion', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4050276000002', 0, 0, 'K00100', '', 'Olymp Bezner GmbH & Co. KG ', '', 'Fashion AG', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000000', 10000, 1, '10200', '', 'Sports & Fun GmbH', '', 'BE-Fashion', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000000', 40000, 3, '10200', '01', 'Sports & Fun GmbH', '', '', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000001', 10000, 0, '70001', '', 'Gardeur AG', '', '', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000002', 30000, 1, '53608', '', 'Karstadt Leipzig', 'Fil. 300, Abt. 010', 'Fashion AG', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000002', 40000, 3, '53608', '001', 'Karstadt Leipzig', '', 'Fashion AG', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000003', 40000, 1, '11000', '', 'BEDAV GmbH', '', 'Fashion AG', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000003', 50000, 3, '11000', '1', 'BEDAV GmbH', '', 'Fashion AG', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000005', 60000, 1, '11000', '', 'BEDAV GmbH', '', 'Fashion AG', true, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4306286000106', 40000, 1, '90001', '', 'Peek & Cloppenburg KG', 'Zentraleinkauf ', 'Fashion AG', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4333099000009', 10000, 1, '54782', '', 'Karstadt Essen', 'Hauptverwaltung', 'Fashion AG', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4335051000515', 20000, 1, '53607', '', 'Karstadt Dresden', 'Fil. 271, Abt. 010', 'Fashion AG', false, '', '');
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4335324003243', 30000, 3, '53607', '001', 'Karstadt Dresden', '', 'Fashion AG', false, '', '');

        //Create GLNs
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4042327000000');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4047355000008');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4050276000002');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000000');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000001');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000002');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000003');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000004');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000005');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000006');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000007');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000008');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000009');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4056840000010');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4306286000106');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4333099000009');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4335051000515');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4335324003243');
    end;
}
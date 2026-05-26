#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594461 "BET FD Create GLN"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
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
    GLN: Text[13]; LineNo: Integer; SourceType: Enum "BET FN EDI Source Part. Type"; SourceNo: Code[20]; SourceNo2: Code[10];
    ParticipantName: Text[100]; ParticipantName2: Text[50]; AttachedToComapny: Text[30]; BlockedForExport: Boolean)
    begin
        BETFNGLNParticipants.Init();
        BETFNGLNParticipants.GLN := GLN;
        BETFNGLNParticipants."Line No." := LineNo;
        BETFNGLNParticipants.SourceType := SourceType;
        BETFNGLNParticipants."Source No." := SourceNo;
        BETFNGLNParticipants."Source No. 2" := SourceNo2;
        BETFNGLNParticipants."Source Name" := ParticipantName;
        BETFNGLNParticipants."Source Name 2" := ParticipantName2;
        BETFNGLNParticipants."Attached to Company" := AttachedToComapny;
        BETFNGLNParticipants."Blocked For Export" := BlockedForExport;
        BETFNGLNParticipants.Insert(true);
    end;

    /// <summary>
    /// Creates fashion GLNs
    /// </summary>
    local procedure CreateGLNs()
    var
        BETFNGLN: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNEDISourcePartType: Enum "BET FN EDI Source Part. Type";
    begin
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
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4045855218626');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4045855218627');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4045855218628');
        Clear(BETFNGLN);
        CreateGLN(BETFNGLN, '4045855218629');

        //Create GLN Participans
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4042327000000', 0, BETFNEDISourcePartType::"Own ILN", '', '', Format(CompanyName()), '', Format(CompanyName()), false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4050276000002', 0, BETFNEDISourcePartType::Vendor, 'K00100', '', 'Herrenhemd GmbH & Co. KG', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000000', 10000, BETFNEDISourcePartType::Customer, '10200', '', 'TrendyWays GmbH', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000000', 40000, BETFNEDISourcePartType::"Ship-to Address", '10200', '01', 'TrendyWays GmbH', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000001', 10000, BETFNEDISourcePartType::Vendor, '70001', '', 'Stilvoll Mode GmbH', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000002', 30000, BETFNEDISourcePartType::Customer, '53608', '', 'Leipzig Luxe', 'Fil. 300, Abt. 010', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000002', 40000, BETFNEDISourcePartType::"Ship-to Address", '53608', '001', 'Leipzig Luxe', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000003', 40000, BETFNEDISourcePartType::Customer, '11000', '', 'ActiveWear GmbH', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000003', 50000, BETFNEDISourcePartType::"Ship-to Address", '11000', '1', 'ActiveWear GmbH', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4056840000005', 60000, BETFNEDISourcePartType::Customer, '11000', '', 'ActiveWear GmbH', '', '', true);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4306286000106', 40000, BETFNEDISourcePartType::Customer, '90001', '', 'Ethereal Elegance KG', 'Central Purchase', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4333099000009', 10000, BETFNEDISourcePartType::Customer, '54782', '', 'Essen Elegance 3', 'Headquarters', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4335051000515', 20000, BETFNEDISourcePartType::Customer, '53607', '', 'Dresden Diva', 'Fil. 271, Abt. 010', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4335324003243', 30000, BETFNEDISourcePartType::"Ship-to Address", '53607', '001', 'Dresden Diva', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4045855218626', 0, BETFNEDISourcePartType::Location, '01', '', 'Central warehouse wholesale', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4045855218627', 0, BETFNEDISourcePartType::Location, '101', '', 'Leipzig', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4045855218628', 0, BETFNEDISourcePartType::Location, '102', '', 'Wien', '', '', false);
        Clear(BETFNGLNParticipants);
        CreateGLNParticipant(BETFNGLNParticipants, '4045855218629', 0, BETFNEDISourcePartType::Vendor, '81301', '', 'Elegance GMBH', '', '', false);
    end;
}
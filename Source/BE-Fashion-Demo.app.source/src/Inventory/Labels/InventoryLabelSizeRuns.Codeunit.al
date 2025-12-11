namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5240927 "Inventory Label Size Runs"
{
    Access = Internal;

    var
        // ========================================
        // GENERAL SIZE RUNS
        // ========================================
        ChainTok: Label 'Chain', Locked = true;
        NoSizeLbl: Label 'No Size';
        OV20SIZESTok: Label 'OV20SIZES';
        UniTok: Label 'Uni';

        // ========================================
        // WOMEN'S SIZE RUNS (D-Series)
        // ========================================
        DG2Tok: Label 'DG2';
        DgTok: Label 'Dg';
        DobTok: Label 'Dob';
        DsdTok: Label 'Dsd';
        DseTok: Label 'Dse';

        // ========================================
        // MEN'S SIZE RUNS (H-Series)
        // ========================================
        HakaTok: Label 'Haka';
        HgTok: Label 'Hg';
        HkTok: Label 'Hk';
        HSDTok: Label 'HSD';
        HSETok: Label 'HSE';
        HsTok: Label 'Hs';
        HÜTok: Label 'HÜ', Locked = true;
        HZTok: Label 'HZ', Locked = true;

        // ========================================
        // KIDS SIZE RUNS (K-Series)
        // ========================================
        KG1Tok: Label 'KG1', Locked = true;
        KG2Tok: Label 'KG2', Locked = true;
        KG3Tok: Label 'KG3', Locked = true;
        KG4Tok: Label 'KG4', Locked = true;
        KkTok: Label 'Kk';
        KSTok: Label 'KS', Locked = true;
        KSTTok: Label 'KST';
        KWTok: Label 'KWT';

        // ========================================
        // OTHER SIZE RUNS
        // ========================================
        EgTok: Label 'Eg';
        GÜTok: Label 'GÜ', Locked = true;
        IGTok: Label 'IG', Locked = true;
        NSTok: Label 'NS';
        RgTok: Label 'Rg';
        RvMidTok: Label 'RvMid';

        // ========================================
        // SOCKS SIZE RUNS (S-Series)
        // ========================================
        SodTok: Label 'Sod';
        SoeTok: Label 'Soe';
        SokTok: Label 'Sok';
        SONTok: Label 'SON';

        // ========================================
        // SPORT & SPECIAL
        // ========================================
        SportLbl: Label 'Sport';
        TubeTok: Label 'Tube';
        UNISTok: Label 'US';
        ZipperLbl: Label 'Zipper';

        // ========================================
        // CUP SIZES
        // ========================================
        CupATok: Label 'CUP A', Locked = true;
        CupBTok: Label 'CUP B', Locked = true;
        CupCTok: Label 'CUP C', Locked = true;
        CupDTok: Label 'CUP D', Locked = true;
        CupETok: Label 'CUP E', Locked = true;
        CupFTok: Label 'CUP F', Locked = true;
        CupGTok: Label 'CUP G', Locked = true;
        CupHTok: Label 'CUP H', Locked = true;
        CupTok: Label 'CUP', Locked = true;
        CupsizeLbl: Label 'Cupsize';
        CupsizesLbl: Label 'Cupsizes';

        // ========================================
        // JEANS LENGTHS (L-Series)
        // ========================================
        L28Tok: Label 'L28', Locked = true;
        L29Tok: Label 'L29', Locked = true;
        L30Tok: Label 'L30', Locked = true;
        L31Tok: Label 'L31', Locked = true;
        L32Tok: Label 'L32', Locked = true;
        L34Tok: Label 'L34', Locked = true;
        L36Tok: Label 'L36', Locked = true;
        L38Tok: Label 'L38', Locked = true;
        L40Tok: Label 'L40', Locked = true;
        L42Tok: Label 'L42', Locked = true;
        LengthsLbl: Label 'Lengths';

    procedure GetZipperLbl(): Code[10]
    begin
        exit(ZipperLbl);
    end;

    procedure GetOV20SIZESTok(): Code[10]
    begin
        exit(OV20SIZESTok);
    end;

    procedure GetGÜTok(): Text[10]
    begin
        exit(GÜTok);
    end;

    procedure GetHÜTok(): Text[10]
    begin
        exit(HÜTok);
    end;

    procedure GetHZTok(): Text[10]
    begin
        exit(HZTok);
    end;

    procedure GetIGTok(): Text[10]
    begin
        exit(IGTok);
    end;

    procedure GetSokTok(): Text[10]
    begin
        exit(SokTok);
    end;

    procedure GetChainTok(): Text[10]
    begin
        exit(ChainTok);
    end;

    procedure GetKG1Tok(): Text[10]
    begin
        exit(KG1Tok);
    end;

    procedure GetKG2Tok(): Text[10]
    begin
        exit(KG2Tok);
    end;

    procedure GetKG3Tok(): Text[10]
    begin
        exit(KG3Tok);
    end;

    procedure GetKG4Tok(): Text[10]
    begin
        exit(KG4Tok);
    end;

    procedure GetKSTok(): Text[10]
    begin
        exit(KSTok);
    end;

    procedure GetNoSizeLbl(): Text[30]
    begin
        exit(NoSizeLbl);
    end;

    // --- Getters for previously unused variables ---
    procedure GetHgTok(): Code[10]
    begin
        exit(HgTok);
    end;

    procedure GetDgTok(): Code[10]
    begin
        exit(DgTok);
    end;

    procedure GetDG2Tok(): Code[10]
    begin
        exit(DG2Tok);
    end;

    procedure GetUNISTok(): Code[10]
    begin
        exit(UNISTok);
    end;

    procedure GetHkTok(): Code[10]
    begin
        exit(HkTok);
    end;

    procedure GetHSDTok(): Code[10]
    begin
        exit(HSDTok);
    end;

    procedure GetHSETok(): Code[10]
    begin
        exit(HSETok);
    end;

    procedure GetHsTok(): Code[10]
    begin
        exit(HsTok);
    end;

    procedure GetRgTok(): Code[10]
    begin
        exit(RgTok);
    end;

    procedure GetEgTok(): Code[10]
    begin
        exit(EgTok);
    end;

    procedure GetDsdTok(): Code[10]
    begin
        exit(DsdTok);
    end;

    procedure GetDseTok(): Code[10]
    begin
        exit(DseTok);
    end;

    procedure GetDobTok(): Code[10]
    begin
        exit(DobTok);
    end;

    procedure GetHakaTok(): Code[10]
    begin
        exit(HakaTok);
    end;

    procedure GetUniTok(): Code[10]
    begin
        exit(UniTok);
    end;

    procedure GetSodTok(): Code[10]
    begin
        exit(SodTok);
    end;

    procedure GetSoeTok(): Code[10]
    begin
        exit(SoeTok);
    end;

    procedure GetTubeTok(): Code[10]
    begin
        exit(TubeTok);
    end;

    procedure GetRvMidTok(): Code[10]
    begin
        exit(RvMidTok);
    end;

    procedure GetNSTok(): Code[10]
    begin
        exit(NSTok);
    end;

    procedure GetSportLbl(): Code[10]
    begin
        exit(SportLbl);
    end;

    procedure GetSONTok(): Code[10]
    begin
        exit(SONTok);
    end;

    procedure GetKkTok(): Code[10]
    begin
        exit(KkTok);
    end;

    procedure GetKSTTok(): Code[10]
    begin
        exit(KSTTok);
    end;

    procedure GetKWTok(): Code[10]
    begin
        exit(KWTok);
    end;

    procedure GetCupATok(): Code[10]
    begin
        exit(CupATok);
    end;

    procedure GetCupBTok(): Code[10]
    begin
        exit(CupBTok);
    end;

    procedure GetCupCTok(): Code[10]
    begin
        exit(CupCTok);
    end;

    procedure GetCupDTok(): Code[10]
    begin
        exit(CupDTok);
    end;

    procedure GetCupETok(): Code[10]
    begin
        exit(CupETok);
    end;

    procedure GetCupFTok(): Code[10]
    begin
        exit(CupFTok);
    end;

    procedure GetCupGTok(): Code[10]
    begin
        exit(CupGTok);
    end;

    procedure GetCupHTok(): Code[10]
    begin
        exit(CupHTok);
    end;

    procedure GetCupTok(): Code[10]
    begin
        exit(CupTok);
    end;

    procedure GetCupsizeLbl(): Text[30]
    begin
        exit(CupsizeLbl);
    end;

    procedure GetCupsizesLbl(): Text[30]
    begin
        exit(CupsizesLbl);
    end;

    procedure GetL28Tok(): Code[10]
    begin
        exit(L28Tok);
    end;

    procedure GetL29Tok(): Code[10]
    begin
        exit(L29Tok);
    end;

    procedure GetL30Tok(): Code[10]
    begin
        exit(L30Tok);
    end;

    procedure GetL31Tok(): Code[10]
    begin
        exit(L31Tok);
    end;

    procedure GetL32Tok(): Code[10]
    begin
        exit(L32Tok);
    end;

    procedure GetL34Tok(): Code[10]
    begin
        exit(L34Tok);
    end;

    procedure GetL36Tok(): Code[10]
    begin
        exit(L36Tok);
    end;

    procedure GetL38Tok(): Code[10]
    begin
        exit(L38Tok);
    end;

    procedure GetL40Tok(): Code[10]
    begin
        exit(L40Tok);
    end;

    procedure GetL42Tok(): Code[10]
    begin
        exit(L42Tok);
    end;

    procedure GetLengthsLbl(): Code[10]
    begin
        exit(LengthsLbl);
    end;
}






namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5241227 "Inventory Label Size Runs"
{
    Access = Internal;

    var
        // ========================================
        // GENERAL SIZE RUNS
        // ========================================
        ChainTok: Label 'Chain', Locked = true, MaxLength = 10;
        NoSizeLbl: Label 'No Size', MaxLength = 30;
        OV20SIZESTok: Label 'OV20SIZES', Locked = true, MaxLength = 10;
        UniTok: Label 'Uni', Locked = true, MaxLength = 10;

        // ========================================
        // WOMEN'S SIZE RUNS (D-Series)
        // ========================================
        DG2Tok: Label 'DG2', Locked = true, MaxLength = 10;
        DgTok: Label 'Dg', Locked = true, MaxLength = 10;
        DobTok: Label 'Dob', Locked = true, MaxLength = 10;
        DsdTok: Label 'Dsd', Locked = true, MaxLength = 10;
        DseTok: Label 'Dse', Locked = true, MaxLength = 10;

        // ========================================
        // MEN'S SIZE RUNS (H-Series)
        // ========================================
        HakaTok: Label 'Haka', Locked = true, MaxLength = 10;
        HgTok: Label 'Hg', Locked = true, MaxLength = 10;
        HSDTok: Label 'HSD', Locked = true, MaxLength = 10;
        HSETok: Label 'HSE', Locked = true, MaxLength = 10;
        HsTok: Label 'Hs', Locked = true, MaxLength = 10;
        HÜTok: Label 'HÜ', Locked = true, MaxLength = 10;
        HZTok: Label 'HZ', Locked = true, MaxLength = 10;

        // ========================================
        // KIDS SIZE RUNS (K-Series)
        // ========================================
        KG1Tok: Label 'KG1', Locked = true, MaxLength = 10;
        KG2Tok: Label 'KG2', Locked = true, MaxLength = 10;
        KG3Tok: Label 'KG3', Locked = true, MaxLength = 10;
        KG4Tok: Label 'KG4', Locked = true, MaxLength = 10;
        KSTok: Label 'KS', Locked = true, MaxLength = 10;
        KSTTok: Label 'KST', Locked = true, MaxLength = 10;
        KWTok: Label 'KWT', Locked = true, MaxLength = 10;

        // ========================================
        // OTHER SIZE RUNS
        // ========================================
        EgTok: Label 'Eg', Locked = true, MaxLength = 10;
        GÜTok: Label 'GÜ', Locked = true, MaxLength = 10;
        IGTok: Label 'IG', Locked = true, MaxLength = 10;
        NSTok: Label 'NS', Locked = true, MaxLength = 10;
        RgTok: Label 'Rg', Locked = true, MaxLength = 10;
        RvMidTok: Label 'RvMid', Locked = true, MaxLength = 10;

        // ========================================
        // SOCKS SIZE RUNS (S-Series)
        // ========================================
        SodTok: Label 'Sod', Locked = true, MaxLength = 10;
        SoeTok: Label 'Soe', Locked = true, MaxLength = 10;
        SokTok: Label 'Sok', Locked = true, MaxLength = 10;
        SONTok: Label 'SON', Locked = true, MaxLength = 10;

        // ========================================
        // SPORT & SPECIAL
        // ========================================
        SportLbl: Label 'Sport', MaxLength = 10;
        TubeTok: Label 'Tube', Locked = true, MaxLength = 10;
        UNISTok: Label 'US', Locked = true, MaxLength = 10;
        ZipperLbl: Label 'Zipper', MaxLength = 10;

        // ========================================
        // CUP SIZES
        // ========================================
        CupATok: Label 'CUP A', Locked = true, MaxLength = 10;
        CupBTok: Label 'CUP B', Locked = true, MaxLength = 10;
        CupCTok: Label 'CUP C', Locked = true, MaxLength = 10;
        CupDTok: Label 'CUP D', Locked = true, MaxLength = 10;
        CupETok: Label 'CUP E', Locked = true, MaxLength = 10;
        CupFTok: Label 'CUP F', Locked = true, MaxLength = 10;
        CupGTok: Label 'CUP G', Locked = true, MaxLength = 10;
        CupHTok: Label 'CUP H', Locked = true, MaxLength = 10;
        CupTok: Label 'CUP', Locked = true, MaxLength = 10;
        CupsizeLbl: Label 'Cupsize', MaxLength = 30;
        CupsizesLbl: Label 'Cupsizes', MaxLength = 30;

        // ========================================
        // JEANS LENGTHS (L-Series)
        // ========================================
        L28Tok: Label 'L28', Locked = true, MaxLength = 10;
        L29Tok: Label 'L29', Locked = true, MaxLength = 10;
        L30Tok: Label 'L30', Locked = true, MaxLength = 10;
        L31Tok: Label 'L31', Locked = true, MaxLength = 10;
        L32Tok: Label 'L32', Locked = true, MaxLength = 10;
        L34Tok: Label 'L34', Locked = true, MaxLength = 10;
        L36Tok: Label 'L36', Locked = true, MaxLength = 10;
        L38Tok: Label 'L38', Locked = true, MaxLength = 10;
        L40Tok: Label 'L40', Locked = true, MaxLength = 10;
        L42Tok: Label 'L42', Locked = true, MaxLength = 10;
        LengthsLbl: Label 'Lengths', MaxLength = 10;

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






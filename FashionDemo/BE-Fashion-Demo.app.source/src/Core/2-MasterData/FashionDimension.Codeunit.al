namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
codeunit 5240907 "Fashion Dimension"
{
    Access = Internal;
    Permissions = tabledata "BET FN Fashion Dimension 1" = ri,
        tabledata "BET FN Fashion Dimension 2" = ri,
        tabledata "BET FN Fashion Dimension 3" = ri,
        tabledata "BET FN Fashion Dimension 4" = ri,
        tabledata "BET FN Fashion Dimension 5" = ri,
        tabledata "BET FN Fashion Dimension 6" = ri,
        tabledata "BET FN Fashion Dimension 7" = ri,
        tabledata "BET FN Fashion Dimensions" = ri,
        tabledata "BET FN Fashion Setup" = rm;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNFashionDimensionsGlobal: Record "BET FN Fashion Dimensions";
        // Fashion Dimension 1: Collar Shape
        CollarShapeTok: Label 'KF', Locked = true;
        CollarShapeLbl: Label 'Collar shape';
        CollarShapeCodeCaptionLbl: Label 'Collar shape Code';
        CollarShapeFilterCaptionLbl: Label 'Collar shape Filter';
        ButtonDownTok: Label 'BD', Locked = true;
        ButtonDownLbl: Label 'Button Down';
        KentTok: Label 'KENT', Locked = true;
        KentLbl: Label 'Kent';
        LapelTok: Label 'RV', Locked = true;
        LapelLbl: Label 'Lapel';
        StandUpTok: Label 'STEH', Locked = true;
        StandUpLbl: Label 'Stand-up';
        VNeckTok: Label 'VN', Locked = true;
        VNeckLbl: Label 'V-Neck';
        // Fashion Dimension 2: Sleeve Length
        SleeveLengthTok: Label 'AL', Locked = true;
        SleeveLengthLbl: Label 'Sleeve length';
        SleeveLengthCodeCaptionLbl: Label 'Sleeve length Code';
        SleeveLengthFilterCaptionLbl: Label 'Sleeve length Filter';
        HalfSleevesTok: Label 'HA', Locked = true;
        HalfSleevesLbl: Label 'Half sleeves';
        ShortSleeveTok: Label 'KA', Locked = true;
        ShortSleeveLbl: Label 'Short sleeve';
        LongSleeveTok: Label 'LA', Locked = true;
        LongSleeveLbl: Label 'Long sleeve';
        WithoutSleevesTok: Label 'OA', Locked = true;
        WithoutSleevesLbl: Label 'Without sleeves';
        // Fashion Dimension 3: Fit
        FitTok: Label 'PF', Locked = true;
        FitLbl: Label 'Fit shape';
        FitCodeCaptionLbl: Label 'Fit Code';
        FitFilterCaptionLbl: Label 'Fit Filter';
        ComfortFitTok: Label 'COMFORT', Locked = true;
        ComfortFitLbl: Label 'Comfort Fit';
        LooseFitTok: Label 'LOOSE', Locked = true;
        LooseFitLbl: Label 'Loose Fit';
        ModernFitTok: Label 'MODERN', Locked = true;
        ModernFitLbl: Label 'Modern Fit';
        RegularFitTok: Label 'REGULAR', Locked = true;
        RegularFitLbl: Label 'Regular Fit';
        SlimFitTok: Label 'SLIM', Locked = true;
        SlimFitLbl: Label 'Slim Fit';
        // Fashion Dimension 4: Pants Shape
        PantsShapeTok: Label 'HF', Locked = true;
        PantsShapeLbl: Label 'Pants shape';
        PantsShapeCodeCaptionLbl: Label 'Pants shape Code';
        PantsShapeFilterCaptionLbl: Label 'Pants shape Filter';
        RegularFitPantsTok: Label '10', Locked = true;
        RegularFitPantsLbl: Label 'Regular Fit';
        StraightFitTok: Label '11', Locked = true;
        StraightFitLbl: Label 'Straight Fit';
        SlimFitPantsTok: Label '12', Locked = true;
        SlimFitPantsLbl: Label 'Slim Fit';
        BootcutTok: Label '13', Locked = true;
        BootcutLbl: Label 'Bootcut';
        HighWaistTok: Label '21', Locked = true;
        HighWaistLbl: Label 'High Waist';
        LowWaistTok: Label '22', Locked = true;
        LowWaistLbl: Label 'Low Waist';
        // Fashion Dimension 5: Heel Height
        HeelHeightTok: Label 'AS', Locked = true;
        HeelHeightLbl: Label 'Heel height';
        HeelHeightCodeCaptionLbl: Label 'Heel height Code';
        HeelHeightFilterCaptionLbl: Label 'Heel height Filter';
        HeelHeight2CMTok: Label '2 CM', Locked = true;
        HeelHeight2CMLbl: Label '2 CM';
        HeelHeight3CMTok: Label '3 CM', Locked = true;
        HeelHeight3CMLbl: Label '3 CM';
        HeelHeight4CMTok: Label '4 CM', Locked = true;
        HeelHeight4CMLbl: Label '4 CM';
        HeelHeight5CMTok: Label '5 CM', Locked = true;
        HeelHeight5CMLbl: Label '5 CM';
        HeelHeight6CMTok: Label '6 CM', Locked = true;
        HeelHeight6CMLbl: Label '6 CM';
        HeelHeight7CMTok: Label '7 CM', Locked = true;
        HeelHeight7CMLbl: Label '7 CM';
        // Fashion Dimension 6: Soles
        SolesTok: Label 'SO', Locked = true;
        SolesLbl: Label 'Soles shape';
        SolesCodeCaptionLbl: Label 'Soles Code';
        SolesFilterCaptionLbl: Label 'Soles Filter';
        LeatherSoleTok: Label '01', Locked = true;
        LeatherSoleLbl: Label 'Leather sole';
        FauxLeatherSoleTok: Label '02', Locked = true;
        FauxLeatherSoleLbl: Label 'Faux leather sole';
        RubberSoleTok: Label '03', Locked = true;
        RubberSoleLbl: Label 'Rubber sole';
        // Fashion Dimension 7: Lining
        LiningTok: Label 'FU', Locked = true;
        LiningLbl: Label 'Lining';
        LiningCodeCaptionLbl: Label 'Lining Code';
        LiningFilterCaptionLbl: Label 'Lining Filter';
        SuedeTok: Label '01', Locked = true;
        SuedeLbl: Label 'Suede';
        CowhideTok: Label '02', Locked = true;
        CowhideLbl: Label 'Cowhide';
        TextilBreathableTok: Label '03', Locked = true;
        TextilBreathableLbl: Label 'Textil, breathable';
        JerseyTok: Label '04', Locked = true;
        JerseyLbl: Label 'Jersey';

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        // Create 7 required master dimensions BEFORE minimal mode check
        // These are foundational and must always be present
        CreateCollarDimension();      // KF - Collar shape
        CreateSleeveLengthDimension(); // AL - Sleeve length
        CreateFitDimension();         // PF - Fit shape
        CreatePantsShapeDimension();  // HF - Pants shape
        CreateHeelHeightDimension();  // AS - Heel height
        CreateSolesDimension();       // SO - Soles shape
        CreateLiningDimension();      // FU - Lining

        CreateComfortFitDimension();
        CreateLooseFitDimension();
        CreateModernFitDimension();
        CreateRegularFitPantsDimension();
        CreateSlimFitPantsDimension();

        // Update Fashion Setup with dimension codes, so that they are available when creating minimal demo data. The dimension records themselves will be created when the system tries to use them during demo data creation, but the setup record needs to be in place beforehand.
        UpdateFashionSetup();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateButtonDownDimension();
        CreateKentDimension();
        CreateLapelDimension();
        CreateStandUpDimension();
        CreateVNeckDimension();
        CreateHalfSleevesDimension();
        CreateShortSleeveDimension();
        CreateLongSleeveDimension();
        CreateWithoutSleevesDimension();
        CreateRegularFitDimension();
        CreateSlimFitDimension();
        CreateStraightFitDimension();
        CreateBootcutDimension();
        CreateHighWaistDimension();
        CreateLowWaistDimension();
        CreateHeelHeight2CMDimension();
        CreateHeelHeight3CMDimension();
        CreateHeelHeight4CMDimension();
        CreateHeelHeight5CMDimension();
        CreateHeelHeight6CMDimension();
        CreateHeelHeight7CMDimension();
        CreateLeatherSoleDimension();
        CreateFauxLeatherSoleDimension();
        CreateRubberSoleDimension();
        CreateSuedeDimension();
        CreateCowhideDimension();
        CreateTextilBreathableDimension();
        CreateJerseyDimension();
    end;

    procedure CreateCollarDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        CreateFashionDimension(BETFNFashionDimensionsGlobal, CollarShapeTok, CollarShapeLbl, CollarShapeCodeCaptionLbl, CollarShapeFilterCaptionLbl);
        exit(CollarShapeTok);
    end;

    procedure CreateButtonDownDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension1(ButtonDownTok, ButtonDownLbl);
        exit(ButtonDownTok);
    end;

    procedure CreateKentDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension1(KentTok, KentLbl);
        exit(KentTok);
    end;

    procedure CreateLapelDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension1(LapelTok, LapelLbl);
        exit(LapelTok);
    end;

    procedure CreateStandUpDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension1(StandUpTok, StandUpLbl);
        exit(StandUpTok);
    end;

    procedure CreateVNeckDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension1(VNeckTok, VNeckLbl);
        exit(VNeckTok);
    end;

    procedure CreateSleeveLengthDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        CreateFashionDimension(BETFNFashionDimensionsGlobal, SleeveLengthTok, SleeveLengthLbl, SleeveLengthCodeCaptionLbl, SleeveLengthFilterCaptionLbl);
        exit(SleeveLengthTok);
    end;

    procedure CreateHalfSleevesDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension2(HalfSleevesTok, HalfSleevesLbl);
        exit(HalfSleevesTok);
    end;

    procedure CreateShortSleeveDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension2(ShortSleeveTok, ShortSleeveLbl);
        exit(ShortSleeveTok);
    end;

    procedure CreateLongSleeveDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension2(LongSleeveTok, LongSleeveLbl);
        exit(LongSleeveTok);
    end;

    procedure CreateWithoutSleevesDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension2(WithoutSleevesTok, WithoutSleevesLbl);
        exit(WithoutSleevesTok);
    end;

    procedure CreateFitDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        CreateFashionDimension(BETFNFashionDimensionsGlobal, FitTok, FitLbl, FitCodeCaptionLbl, FitFilterCaptionLbl);
        exit(FitTok);
    end;

    procedure CreateComfortFitDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension3(ComfortFitTok, ComfortFitLbl);
        exit(ComfortFitTok);
    end;

    procedure CreateLooseFitDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension3(LooseFitTok, LooseFitLbl);
        exit(LooseFitTok);
    end;

    procedure CreateModernFitDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension3(ModernFitTok, ModernFitLbl);
        exit(ModernFitTok);
    end;

    procedure CreateRegularFitDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension3(RegularFitTok, RegularFitLbl);
        exit(RegularFitTok);
    end;

    procedure CreateSlimFitDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension3(SlimFitTok, SlimFitLbl);
        exit(SlimFitTok);
    end;

    procedure CreatePantsShapeDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        CreateFashionDimension(BETFNFashionDimensionsGlobal, PantsShapeTok, PantsShapeLbl, PantsShapeCodeCaptionLbl, PantsShapeFilterCaptionLbl);
        exit(PantsShapeTok);
    end;

    procedure CreateRegularFitPantsDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension4(RegularFitPantsTok, RegularFitPantsLbl);
        exit(RegularFitPantsTok);
    end;

    procedure CreateStraightFitDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension4(StraightFitTok, StraightFitLbl);
        exit(StraightFitTok);
    end;

    procedure CreateSlimFitPantsDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension4(SlimFitPantsTok, SlimFitPantsLbl);
        exit(SlimFitPantsTok);
    end;

    procedure CreateBootcutDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension4(BootcutTok, BootcutLbl);
        exit(BootcutTok);
    end;

    procedure CreateHighWaistDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension4(HighWaistTok, HighWaistLbl);
        exit(HighWaistTok);
    end;

    procedure CreateLowWaistDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension4(LowWaistTok, LowWaistLbl);
        exit(LowWaistTok);
    end;

    procedure CreateHeelHeightDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        CreateFashionDimension(BETFNFashionDimensionsGlobal, HeelHeightTok, HeelHeightLbl, HeelHeightCodeCaptionLbl, HeelHeightFilterCaptionLbl);
        exit(HeelHeightTok);
    end;

    procedure CreateHeelHeight2CMDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension5(HeelHeight2CMTok, HeelHeight2CMLbl);
        exit(HeelHeight2CMTok);
    end;

    procedure CreateHeelHeight3CMDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension5(HeelHeight3CMTok, HeelHeight3CMLbl);
        exit(HeelHeight3CMTok);
    end;

    procedure CreateHeelHeight4CMDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension5(HeelHeight4CMTok, HeelHeight4CMLbl);
        exit(HeelHeight4CMTok);
    end;

    procedure CreateHeelHeight5CMDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension5(HeelHeight5CMTok, HeelHeight5CMLbl);
        exit(HeelHeight5CMTok);
    end;

    procedure CreateHeelHeight6CMDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension5(HeelHeight6CMTok, HeelHeight6CMLbl);
        exit(HeelHeight6CMTok);
    end;

    procedure CreateHeelHeight7CMDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension5(HeelHeight7CMTok, HeelHeight7CMLbl);
        exit(HeelHeight7CMTok);
    end;

    procedure CreateSolesDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        CreateFashionDimension(BETFNFashionDimensionsGlobal, SolesTok, SolesLbl, SolesCodeCaptionLbl, SolesFilterCaptionLbl);
        exit(SolesTok);
    end;

    procedure CreateLeatherSoleDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension6(LeatherSoleTok, LeatherSoleLbl);
        exit(LeatherSoleTok);
    end;

    procedure CreateFauxLeatherSoleDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension6(FauxLeatherSoleTok, FauxLeatherSoleLbl);
        exit(FauxLeatherSoleTok);
    end;

    procedure CreateRubberSoleDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension6(RubberSoleTok, RubberSoleLbl);
        exit(RubberSoleTok);
    end;

    procedure CreateLiningDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        CreateFashionDimension(BETFNFashionDimensionsGlobal, LiningTok, LiningLbl, LiningCodeCaptionLbl, LiningFilterCaptionLbl);
        exit(LiningTok);
    end;

    procedure CreateSuedeDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension7(SuedeTok, SuedeLbl);
        exit(SuedeTok);
    end;

    procedure CreateCowhideDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension7(CowhideTok, CowhideLbl);
        exit(CowhideTok);
    end;

    procedure CreateTextilBreathableDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension7(TextilBreathableTok, TextilBreathableLbl);
        exit(TextilBreathableTok);
    end;

    procedure CreateJerseyDimension(): Code[10]
    begin
        Clear(BETFNFashionDimensionsGlobal);
        InsertFashionDimension7(JerseyTok, JerseyLbl);
        exit(JerseyTok);
    end;


    procedure UpdateFashionSetup()
    begin
        if BETFNFashionSetup.Get() then begin
            BETFNFashionSetup.Validate(FDim1, CollarShapeTok);
            BETFNFashionSetup.Validate(FDim2, SleeveLengthTok);
            BETFNFashionSetup.Validate(FDim3, FitTok);
            BETFNFashionSetup.Validate(FDim4, PantsShapeTok);
            BETFNFashionSetup.Validate(FDim5, HeelHeightTok);
            BETFNFashionSetup.Validate(FDim6, SolesTok);
            BETFNFashionSetup.Validate(FDim7, LiningTok);
            BETFNFashionSetup.Modify(false);
        end;
    end;

    procedure CreateFashionDimension(var BETFNFashionDimensions: Record "BET FN Fashion Dimensions"; FNDimCode: Code[20]; FNDimName: Text[30]; FNDimCodeCaption: Text[30]; FNDimFilterCaption: Text[30])
    begin
        if not BETFNFashionDimensions.Get(FNDimCode) then begin
            BETFNFashionDimensions.Init();
            BETFNFashionDimensions.Validate(Code, FNDimCode);
            BETFNFashionDimensions.Validate(Name, FNDimName);
            BETFNFashionDimensions.Validate("Code Caption", FNDimCodeCaption);
            BETFNFashionDimensions.Validate("Filter Caption", FNDimFilterCaption);
            BETFNFashionDimensions.Insert(true);
        end;
    end;

    local procedure InsertFashionDimension1(FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension1: Record "BET FN Fashion Dimension 1";
    begin
        if not BETFNFashionDimension1.Get(FNDimCode) then begin
            BETFNFashionDimension1.Init();
            BETFNFashionDimension1.Validate(Code, FNDimCode);
            BETFNFashionDimension1.Validate(Description, FNDimDesc);
            BETFNFashionDimension1.Insert(true);
        end;
    end;

    local procedure InsertFashionDimension2(FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension2: Record "BET FN Fashion Dimension 2";
    begin
        if not BETFNFashionDimension2.Get(FNDimCode) then begin
            BETFNFashionDimension2.Init();
            BETFNFashionDimension2.Validate(Code, FNDimCode);
            BETFNFashionDimension2.Validate(Description, FNDimDesc);
            BETFNFashionDimension2.Insert(true);
        end;
    end;

    local procedure InsertFashionDimension3(FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension3: Record "BET FN Fashion Dimension 3";
    begin
        if not BETFNFashionDimension3.Get(FNDimCode) then begin
            BETFNFashionDimension3.Init();
            BETFNFashionDimension3.Validate(Code, FNDimCode);
            BETFNFashionDimension3.Validate(Description, FNDimDesc);
            BETFNFashionDimension3.Insert(true);
        end;
    end;

    local procedure InsertFashionDimension4(FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension4: Record "BET FN Fashion Dimension 4";
    begin
        if not BETFNFashionDimension4.Get(FNDimCode) then begin
            BETFNFashionDimension4.Init();
            BETFNFashionDimension4.Validate(Code, FNDimCode);
            BETFNFashionDimension4.Validate(Description, FNDimDesc);
            BETFNFashionDimension4.Insert(true);
        end;
    end;

    local procedure InsertFashionDimension5(FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension5: Record "BET FN Fashion Dimension 5";
    begin
        if not BETFNFashionDimension5.Get(FNDimCode) then begin
            BETFNFashionDimension5.Init();
            BETFNFashionDimension5.Validate(Code, FNDimCode);
            BETFNFashionDimension5.Validate(Description, FNDimDesc);
            BETFNFashionDimension5.Insert(true);
        end;
    end;

    local procedure InsertFashionDimension6(FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension6: Record "BET FN Fashion Dimension 6";
    begin
        if not BETFNFashionDimension6.Get(FNDimCode) then begin
            BETFNFashionDimension6.Init();
            BETFNFashionDimension6.Validate(Code, FNDimCode);
            BETFNFashionDimension6.Validate(Description, FNDimDesc);
            BETFNFashionDimension6.Insert(true);
        end;
    end;

    local procedure InsertFashionDimension7(FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension7: Record "BET FN Fashion Dimension 7";
    begin
        if not BETFNFashionDimension7.Get(FNDimCode) then begin
            BETFNFashionDimension7.Init();
            BETFNFashionDimension7.Validate(Code, FNDimCode);
            BETFNFashionDimension7.Validate(Description, FNDimDesc);
            BETFNFashionDimension7.Insert(true);
        end;
    end;
}
namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
codeunit 5594418 "Create Season Colour"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Season Colour" = RI;

    var
        BETFNSeasonColourGlobal: Record "BET FN Season Colour";
        ColourModule: Codeunit "Create Colour";
        SeasonModule: Codeunit "Create Season";
        ItemModule: Codeunit "Create Fashion Item";



    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateItemJeggingsSlimFitEnigmaWithColourGreenForSeasonAutumnWinterInYear2021();
        CreateItemJeggingsSlimFitEnigmaWithColourBlueForSeasonAutumnWinterInYear2021();
        CreateItemJeggingsSlimFitEnigmaWithColourBrownForSeasonAutumnWinterInYear2021();
        CreateItemJeggingsSlimFitEnigmaWithColourGreenForSeasonSpringSummerInYear2021();
        CreateItemJeggingsSlimFitEnigmaWithColourGreenForSeasonAutumnWinterInYear2019();
        CreateItemJeggingsSlimFitEnigmaWithColourBlueForSeasonAutumnWinterInYear2019();
        CreateItemJeggingsSlimFitEnigmaWithColourBrownForSeasonAutumnWinterInYear2019();
        CreateItemJeggingsSlimFitEnigmaWithColourBrownForSeasonSpringSummerInYear2021();
        CreateItemPantsSlimRiftWithColourBlueForSeasonSpringSummerInYear2024();
        CreateItemPantsSlimRiftWithColourRedForSeasonSpringSummerInYear2024();
        CreateItemTshirtGreenLawRhapsodyWithColourWhiteForSeasonAutumnWinterInYear2019();
        CreateItemTshirtGreenLawRhapsodyWithColourYellowForSeasonAutumnWinterInYear2019();
        CreateItemTshirtGreenLawRhapsodyWithColourLightGreenForSeasonAutumnWinterInYear2019();
        CreateItemTshirtClassicWithColourWhiteForSeasonAutumnWinterInYear2024();
        CreateItemTshirtClassicWithColourYellowForSeasonAutumnWinterInYear2024();
        CreateItemTshirtClassicWithColourLightGreenForSeasonAutumnWinterInYear2024();
        CreateItemTshirtWithPrintWithColourWhiteForSeasonAutumnWinterInYear2019();
        CreateItemTshirtWithPrintWithColourNavyForSeasonAutumnWinterInYear2019();
        CreateItemTshirtWithPrintWithColourOrangeForSeasonAutumnWinterInYear2019();
        CreateItemTshirtWithPrintWithColourBlackWhiteForSeasonAutumnWinterInYear2019();
        CreateItemTshirtWithPrintWithColourBlackForSeasonAutumnWinterInYear2019();
        CreateItemSkirtSapporoCrestWithColourWhiteForSeasonAutumnWinterInYear2025();
        CreateItemSkirtSapporoCrestWithColourBeigeForSeasonSpringSummerInYear2024();
        CreateItemSkirtSapporoCrestWithColourYellowForSeasonSpringSummerInYear2024();
        CreateItemSkirtSapporoCrestWithColourBlueForSeasonSpringSummerInYear2024();
        CreateItemSkirtSapporoCrestWithColourEspressoForSeasonSpringSummerInYear2024();
        CreateItemTshirtBasicRaimentWithColourWhiteForSeasonSpringSummerInYear2024();
        CreateItemTshirtBasicRaimentWithColourBlackForSeasonSpringSummerInYear2024();
        CreateItemTwitchUnisexChromaWithColourWhiteForSeasonAutumnWinterInYear2021();
        CreateItemFivePocketPantZenithWithColourBlackForSeasonSpringSummerInYear2024();
        CreateItemJeansVividWithColourSkyBlueForSeasonAutumnWinterInYear2010();
        CreateItemSkirtRhapsodyWithColourLightGreenForSeasonAutumnWinterInYear2010();
        CreateItemSkirtRhapsodyWithColourPinkForSeasonAutumnWinterInYear2010();
        CreateItemTShirtDenserPoshWithColourWhiteForSeasonAutumnWinterInYear2025();
        CreateItemTShirtDenserPoshWithColourPeaGreenForSeasonAutumnWinterInYear2025();
        CreateItemTShirtDenserPoshWithColourAnthraciteForSeasonAutumnWinterInYear2025();
        CreateItemShirtZenithWithColourBeigeForSeasonSpringSummerInYear2024();
        CreateItemShirtZenithWithColourLightGreenForSeasonSpringSummerInYear2024();
        CreateItemShirtZenithWithColourNavyForSeasonSpringSummerInYear2024();
        CreateItemShirtZenithWithColourRedForSeasonSpringSummerInYear2024();
        CreateItemShirtZenithWithColourBeigeForSeasonAutumnWinterInYear2023();
        CreateItemTshirtZenith6WithColourGreyForSeasonSpringSummerInYear2024();
        CreateItemPantsPaninoRhapsodyWithColourWhiteForSeasonAutumnWinterInYear2024();
        CreateItemPantsPaninoRhapsodyWithColourBeigeForSeasonAutumnWinterInYear2024();
        CreateItemPantsPaninoRhapsodyWithColourGreenForSeasonAutumnWinterInYear2024();
        CreateItemTestTshirtZenithWithColourPeaGreenForSeasonFullYearInYear2024();
        CreateItemTestTshirtZenithWithColourGoldForSeasonSpringSummerInYear2024();
        CreateItemTestTshirtZenithWithColourGoldForSeasonAutumnWinterInYear2024();
        CreateItemShirtPatternedMytikasWithColourYellowForSeasonSpringSummerInYear2024();
        CreateItemShirtZenithWithColourBlackMistForSeasonSpringSummerInYear2024();
        CreateItemShirtZenithWithColourAnthraciteForSeasonSpringSummerInYear2024();
        CreateItemPantsPaninoRhapsodyWithColourTurquoiseForSeasonAutumnWinterInYear2024();
    end;

    procedure CreateItemJeggingsSlimFitEnigmaWithColourGreenForSeasonAutumnWinterInYear2021(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), ColourModule.CreateColourGreen(), SeasonModule.CreateSeasonAutumnWinterInYear2021());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaWithColourBlueForSeasonAutumnWinterInYear2021(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), ColourModule.CreateColourBlue(), SeasonModule.CreateSeasonAutumnWinterInYear2021());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaWithColourBrownForSeasonAutumnWinterInYear2021(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), ColourModule.CreateColourBrown(), SeasonModule.CreateSeasonAutumnWinterInYear2021());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaWithColourGreenForSeasonSpringSummerInYear2021(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), ColourModule.CreateColourGreen(), SeasonModule.CreateSeasonSpringSummerInYear2021());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaWithColourGreenForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), ColourModule.CreateColourGreen(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaWithColourBlueForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), ColourModule.CreateColourBlue(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaWithColourBrownForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), ColourModule.CreateColourBrown(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemJeggingsSlimFitEnigmaWithColourBrownForSeasonSpringSummerInYear2021(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeggingsSlimFitEnigma(), ColourModule.CreateColourBrown(), SeasonModule.CreateSeasonSpringSummerInYear2021());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemPantsSlimRiftWithColourBlueForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemPantsSlimRift(), ColourModule.CreateColourBlue(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemPantsSlimRiftWithColourRedForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemPantsSlimRift(), ColourModule.CreateColourRed(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtGreenLawRhapsodyWithColourWhiteForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtGreenLawRhapsody(), ColourModule.CreateColourWhite(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtGreenLawRhapsodyWithColourYellowForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtGreenLawRhapsody(), ColourModule.CreateColourYellow(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtGreenLawRhapsodyWithColourLightGreenForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtGreenLawRhapsody(), ColourModule.CreateColourLightGreen(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtClassicWithColourWhiteForSeasonAutumnWinterInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtClassic(), ColourModule.CreateColourWhite(), SeasonModule.CreateSeasonAutumnWinterInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtClassicWithColourYellowForSeasonAutumnWinterInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtClassic(), ColourModule.CreateColourYellow(), SeasonModule.CreateSeasonAutumnWinterInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtClassicWithColourLightGreenForSeasonAutumnWinterInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtClassic(), ColourModule.CreateColourLightGreen(), SeasonModule.CreateSeasonAutumnWinterInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtWithPrintWithColourWhiteForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtWithPrint(), ColourModule.CreateColourWhite(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtWithPrintWithColourNavyForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtWithPrint(), ColourModule.CreateColourNavy(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtWithPrintWithColourOrangeForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtWithPrint(), ColourModule.CreateColourOrange(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtWithPrintWithColourBlackWhiteForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtWithPrint(), ColourModule.CreateColourBlackWhite(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtWithPrintWithColourBlackForSeasonAutumnWinterInYear2019(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtWithPrint(), ColourModule.CreateColourBlack(), SeasonModule.CreateSeasonAutumnWinterInYear2019());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemSkirtSapporoCrestWithColourWhiteForSeasonAutumnWinterInYear2025(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemSkirtSapporoCrest(), ColourModule.CreateColourWhite(), SeasonModule.CreateSeasonAutumnWinterInYear2025());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemSkirtSapporoCrestWithColourBeigeForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemSkirtSapporoCrest(), ColourModule.CreateColourBeige(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemSkirtSapporoCrestWithColourYellowForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemSkirtSapporoCrest(), ColourModule.CreateColourYellow(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemSkirtSapporoCrestWithColourBlueForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemSkirtSapporoCrest(), ColourModule.CreateColourBlue(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemSkirtSapporoCrestWithColourEspressoForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemSkirtSapporoCrest(), ColourModule.CreateColourEspresso(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtBasicRaimentWithColourWhiteForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtBasicRaiment(), ColourModule.CreateColourWhite(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtBasicRaimentWithColourBlackForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtBasicRaiment(), ColourModule.CreateColourBlack(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTwitchUnisexChromaWithColourWhiteForSeasonAutumnWinterInYear2021(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTwitchUnisexChroma(), ColourModule.CreateColourWhite(), SeasonModule.CreateSeasonAutumnWinterInYear2021());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemFivePocketPantZenithWithColourBlackForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemFivePocketPantZenith(), ColourModule.CreateColourBlack(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemJeansVividWithColourSkyBlueForSeasonAutumnWinterInYear2010(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemJeansVivid(), ColourModule.CreateColourSkyBlue(), SeasonModule.CreateSeasonAutumnWinterInYear2010());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemSkirtRhapsodyWithColourLightGreenForSeasonAutumnWinterInYear2010(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemSkirtRhapsody(), ColourModule.CreateColourLightGreen(), SeasonModule.CreateSeasonAutumnWinterInYear2010());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemSkirtRhapsodyWithColourPinkForSeasonAutumnWinterInYear2010(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemSkirtRhapsody(), ColourModule.CreateColourPink(), SeasonModule.CreateSeasonAutumnWinterInYear2010());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTShirtDenserPoshWithColourWhiteForSeasonAutumnWinterInYear2025(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTShirtDenserPosh(), ColourModule.CreateColourWhite(), SeasonModule.CreateSeasonAutumnWinterInYear2025());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTShirtDenserPoshWithColourPeaGreenForSeasonAutumnWinterInYear2025(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTShirtDenserPosh(), ColourModule.CreateColourPeaGreen(), SeasonModule.CreateSeasonAutumnWinterInYear2025());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTShirtDenserPoshWithColourAnthraciteForSeasonAutumnWinterInYear2025(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTShirtDenserPosh(), ColourModule.CreateColourAnthracite(), SeasonModule.CreateSeasonAutumnWinterInYear2025());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemShirtZenithWithColourBeigeForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemShirtZenith(), ColourModule.CreateColourBeige(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemShirtZenithWithColourLightGreenForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemShirtZenith(), ColourModule.CreateColourLightGreen(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemShirtZenithWithColourBlackMistForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemShirtZenith(), ColourModule.CreateColourBlack(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemShirtZenithWithColourAnthraciteForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemShirtZenith(), ColourModule.CreateColourAnthracite(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemShirtZenithWithColourBeigeForSeasonAutumnWinterInYear2023(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemShirtZenith(), ColourModule.CreateColourBeige(), SeasonModule.CreateSeasonAutumnWinterInYear2023());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTshirtZenith6WithColourGreyForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTshirtZenith6(), ColourModule.CreateColourAnthracite(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemPantsPaninoRhapsodyWithColourWhiteForSeasonAutumnWinterInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemPantsPaninoRhapsody(), ColourModule.CreateColourWhite(), SeasonModule.CreateSeasonAutumnWinterInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemPantsPaninoRhapsodyWithColourBeigeForSeasonAutumnWinterInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemPantsPaninoRhapsody(), ColourModule.CreateColourBeige(), SeasonModule.CreateSeasonAutumnWinterInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemPantsPaninoRhapsodyWithColourTurquoiseForSeasonAutumnWinterInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemPantsPaninoRhapsody(), ColourModule.CreateColourTurquoise(), SeasonModule.CreateSeasonAutumnWinterInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTestTshirtZenithWithColourPeaGreenForSeasonFullYearInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTestTshirtZenith(), ColourModule.CreateColourPeaGreen(), SeasonModule.CreateSeasonFullYearInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemShirtZenithWithColourRedForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemShirtZenith(), ColourModule.CreateColourRed(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemShirtPatternedMytikasWithColourYellowForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemShirtPatternedMytikas(), ColourModule.CreateColourYellow(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemShirtZenithWithColourNavyForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemShirtZenith(), ColourModule.CreateColourNavy(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemPantsPaninoRhapsodyWithColourGreenForSeasonAutumnWinterInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemPantsPaninoRhapsody(), ColourModule.CreateColourGreen(), SeasonModule.CreateSeasonAutumnWinterInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTestTshirtZenithWithColourGoldForSeasonSpringSummerInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTestTshirtZenith(), ColourModule.CreateColourGold(), SeasonModule.CreateSeasonSpringSummerInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;

    procedure CreateItemTestTshirtZenithWithColourGoldForSeasonAutumnWinterInYear2024(): List of [Code[35]]
    var
        Result: List of [Code[35]];
    begin
        Clear(BETFNSeasonColourGlobal);
        CreateSeasonColour(BETFNSeasonColourGlobal, ItemModule.CreateItemTestTshirtZenith(), ColourModule.CreateColourGold(), SeasonModule.CreateSeasonAutumnWinterInYear2024());

        Result.Add(BETFNSeasonColourGlobal."Item No."); //PK1
        Result.Add(BETFNSeasonColourGlobal."Colour Code"); //PK2
        Result.Add(BETFNSeasonColourGlobal."Season Code"); //PK3
        exit(Result);
    end;


    local procedure CreateSeasonColour(var BETFNSeasonColour: Record "BET FN Season Colour"; ItemNo: Code[20]; ColourCode: Code[35]; SeasonCode: Code[10])
    begin
        if BETFNSeasonColour.Get(ItemNo, ColourCode, SeasonCode) then
            exit;
        BETFNSeasonColour.Init();
        BETFNSeasonColour.Validate("Item No.", ItemNo);
        BETFNSeasonColour.Validate("Colour Code", ColourCode);
        BETFNSeasonColour.Validate("Season Code", SeasonCode);
        BETFNSeasonColour.Insert(true);
    end;
}
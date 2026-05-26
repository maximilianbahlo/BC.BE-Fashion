namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Inventory.Lot;
using BeTerna.Fashion.Inventory.Lot.Document;

codeunit 5240981 "Create Fashion Demo Lot"
{
    Access = Internal;
    Permissions = tabledata "Default Lot Detail Line" = rim,
        tabledata "Default Lot Header" = ri;

    var
        BETFNDefaultLotHeader: Record "Default Lot Header";
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        SizeRunModule: Codeunit "Create Size Run";
        LotLabelModule: Codeunit "Lot Labels";
        SizeModule: Codeunit "Create Size";
        SizeCodeByKey: Dictionary of [Text, Code[10]];
        SizeCodeCacheInitialized: Boolean;


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateLot001();
        CreateLot002();
        CreateLot005();
        CreateLot008();
        CreateLot009();
        CreateLot010();
        CreateLot011();
        CreateLot012();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateLot003();
        CreateLot004();
        CreateLot006();
        CreateLot007();
    end;



    internal procedure CreateLot001(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunWomensSize34to56();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode001Tok(), 'Default Lot 001', 1, SizeRunCode));
    end;

    internal procedure CreateLot002(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunWomensSize34to56();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode002Tok(), 'Default Lot 002', 2, SizeRunCode));
    end;

    internal procedure CreateLot003(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunMensSize44to66();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode003Tok(), 'Default Lot 003', 3, SizeRunCode));
    end;

    internal procedure CreateLot004(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunWomensShoesEu36to42();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode004Tok(), 'Default Lot 004', 4, SizeRunCode));
    end;

    internal procedure CreateLot005(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunWomensSize34to56();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode005Tok(), 'Default Lot 005', 5, SizeRunCode));
    end;

    internal procedure CreateLot006(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunMensSize44to66();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode006Tok(), 'Default Lot 006', 6, SizeRunCode));
    end;

    internal procedure CreateLot007(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunWomensShoesEu36to42();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode007Tok(), 'Default Lot 007', 7, SizeRunCode));
    end;

    internal procedure CreateLot008(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunWomensSize34to56();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode008Tok(), 'Default Lot 008', 8, SizeRunCode));
    end;

    internal procedure CreateLot009(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunMensShoesEu39to47();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode009Tok(), 'Default Lot 009', 9, SizeRunCode));
    end;

    internal procedure CreateLot010(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunWomensSize34to56();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode010Tok(), 'Default Lot 010', 10, SizeRunCode));
    end;

    internal procedure CreateLot011(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunUnisexXxsToXxxl();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode011Tok(), 'Default Lot 011', 11, SizeRunCode));
    end;

    internal procedure CreateLot012(): Code[10]
    var
        SizeRunCode: Code[10];
    begin
        SizeRunCode := SizeRunModule.CreateSizeRunUnisexXxsToXxxl();
        exit(CreateLotByVariant(LotLabelModule.GetLotCode012Tok(), 'Default Lot 012', 12, SizeRunCode));
    end;

    local procedure CreateLotByVariant(LotCode: Code[20]; LotDescription: Text[50]; LotVariant: Integer; SizeRunCode: Code[10]): Code[10]
    begin
        Clear(BETFNDefaultLotHeader);
        CreateLot(BETFNDefaultLotHeader, LotCode, LotDescription, Enum::"Lot Size Run Type"::"Size Run", SizeRunCode);
        CreateLotSizes(BETFNDefaultLotHeader."No.", SizeRunCode, LotVariant);
        exit(CopyStr(BETFNDefaultLotHeader."No.", 1, 10));
    end;

    internal procedure CreateLot(var DefaultLotHeader: Record "Default Lot Header"; LotCode: Code[20]; LotDescription: Text[50]; SourceType: Enum "Lot Size Run Type"; SourceCode: Code[10])
    begin
        if not DefaultLotHeader.Get(LotCode) then begin
            DefaultLotHeader.Init();
            DefaultLotHeader.Validate("No.", LotCode);
            DefaultLotHeader.Validate(Description, LotDescription);
            DefaultLotHeader.Validate("Source Type", SourceType);
            DefaultLotHeader.Validate("Source Code", SourceCode);
            DefaultLotHeader.Insert(true);
        end;
    end;

    local procedure CreateLotSizes(LotCode: Code[20]; SizeRun: Code[10]; LotVariant: Integer)
    var
        LotSizeKeys: List of [Text];
        LotQuantities: List of [Decimal];
        SizeCode: Code[10];
        PairIndex: Integer;
        Quantity: Decimal;
    begin
        BuildLotVariantLines(LotVariant, LotSizeKeys, LotQuantities);

        for PairIndex := 1 to LotSizeKeys.Count() do begin
            SizeCode := GetSizeCodeByKey(LotSizeKeys.Get(PairIndex));
            Quantity := LotQuantities.Get(PairIndex);

            if SizeCode <> '' then
                CreateLotDetailLine(LotCode, SizeRun, SizeCode, Quantity);
        end;
    end;

    local procedure BuildLotVariantLines(LotVariant: Integer; var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        Clear(LotSizeKeys);
        Clear(LotQuantities);

        if LotVariant <= 6 then
            BuildLotVariantLinesGroup1(LotVariant, LotSizeKeys, LotQuantities)
        else
            if LotVariant <= 12 then
                BuildLotVariantLinesGroup2(LotVariant, LotSizeKeys, LotQuantities)
            else
                BuildVariantDefaultLines(LotSizeKeys, LotQuantities);
    end;

    local procedure BuildLotVariantLinesGroup1(LotVariant: Integer; var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        case LotVariant of
            1:
                BuildVariant1Lines(LotSizeKeys, LotQuantities);
            2:
                BuildVariant2Lines(LotSizeKeys, LotQuantities);
            3:
                BuildVariant3Lines(LotSizeKeys, LotQuantities);
            4:
                BuildVariant4Lines(LotSizeKeys, LotQuantities);
            5:
                BuildVariant5Lines(LotSizeKeys, LotQuantities);
            6:
                BuildVariant6Lines(LotSizeKeys, LotQuantities);
        end;
    end;

    local procedure BuildLotVariantLinesGroup2(LotVariant: Integer; var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        case LotVariant of
            7:
                BuildVariant7Lines(LotSizeKeys, LotQuantities);
            8:
                BuildVariant8Lines(LotSizeKeys, LotQuantities);
            9:
                BuildVariant9Lines(LotSizeKeys, LotQuantities);
            10:
                BuildVariant10Lines(LotSizeKeys, LotQuantities);
            11:
                BuildVariant11Lines(LotSizeKeys, LotQuantities);
            12:
                BuildVariant12Lines(LotSizeKeys, LotQuantities);
        end;
    end;

    local procedure BuildVariant1Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '34', 8);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '36', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '38', 14);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 16);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '42', 14);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '44', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '46', 8);
    end;

    local procedure BuildVariant2Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '34', 6);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '36', 9);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '38', 12);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 14);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '42', 12);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '44', 9);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '46', 6);
    end;

    local procedure BuildVariant3Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '44', 10);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '46', 13);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '48', 16);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '50', 18);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '52', 16);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '54', 13);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '56', 10);
    end;

    local procedure BuildVariant4Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '36', 7);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '38', 10);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '39', 13);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 13);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '41', 10);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '42', 7);
    end;

    local procedure BuildVariant5Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '34', 7);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '36', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '38', 14);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 15);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '42', 13);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '44', 10);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '46', 7);
    end;

    local procedure BuildVariant6Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '44', 9);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '46', 12);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '48', 15);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '50', 17);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '52', 15);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '54', 12);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '56', 9);
    end;

    local procedure BuildVariant7Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '36', 5);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '38', 8);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '39', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '41', 8);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '42', 5);
    end;

    local procedure BuildVariant8Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '34', 8);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '36', 10);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '38', 13);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 15);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '42', 13);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '44', 10);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '46', 8);
    end;

    local procedure BuildVariant9Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '39', 8);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '41', 14);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '42', 16);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '43', 14);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '44', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '45', 8);
    end;

    local procedure BuildVariant10Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '34', 5);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '36', 8);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '38', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 13);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '42', 11);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '44', 8);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '46', 5);
    end;

    local procedure BuildVariant11Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, 'S', 6);
        AddSizeQuantity(LotSizeKeys, LotQuantities, 'M', 8);
        AddSizeQuantity(LotSizeKeys, LotQuantities, 'L', 7);
        AddSizeQuantity(LotSizeKeys, LotQuantities, 'XL', 5);
    end;

    local procedure BuildVariant12Lines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, 'S', 5);
        AddSizeQuantity(LotSizeKeys, LotQuantities, 'M', 7);
        AddSizeQuantity(LotSizeKeys, LotQuantities, 'L', 6);
        AddSizeQuantity(LotSizeKeys, LotQuantities, 'XL', 4);
    end;

    local procedure BuildVariantDefaultLines(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal])
    begin
        AddSizeQuantity(LotSizeKeys, LotQuantities, '36', 5);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '38', 5);
        AddSizeQuantity(LotSizeKeys, LotQuantities, '40', 5);
    end;

    local procedure AddSizeQuantity(var LotSizeKeys: List of [Text]; var LotQuantities: List of [Decimal]; SizeKey: Text; Quantity: Decimal)
    begin
        LotSizeKeys.Add(UpperCase(DelChr(SizeKey, '=', ' ')));
        LotQuantities.Add(Quantity);
    end;

    local procedure GetSizeCodeByKey(SizeKey: Text): Code[10]
    var
        SizeCode: Code[10];
        NormalizedSizeKey: Text;
    begin
        InitializeSizeCodeCache();
        NormalizedSizeKey := UpperCase(DelChr(SizeKey, '=', ' '));

        if SizeCodeByKey.Get(NormalizedSizeKey, SizeCode) then
            exit(SizeCode);

        exit('');
    end;

    local procedure InitializeSizeCodeCache()
    begin
        if SizeCodeCacheInitialized then
            exit;

        Clear(SizeCodeByKey);
        SizeCodeByKey.Add('34', SizeModule.CreateSize34());
        SizeCodeByKey.Add('36', SizeModule.CreateSize36());
        SizeCodeByKey.Add('38', SizeModule.CreateSize38());
        SizeCodeByKey.Add('39', SizeModule.CreateSize39());
        SizeCodeByKey.Add('40', SizeModule.CreateSize40());
        SizeCodeByKey.Add('41', SizeModule.CreateSize41());
        SizeCodeByKey.Add('42', SizeModule.CreateSize42());
        SizeCodeByKey.Add('43', SizeModule.CreateSize43());
        SizeCodeByKey.Add('44', SizeModule.CreateSize44());
        SizeCodeByKey.Add('45', SizeModule.CreateSize45());
        SizeCodeByKey.Add('46', SizeModule.CreateSize46());
        SizeCodeByKey.Add('48', SizeModule.CreateSize48());
        SizeCodeByKey.Add('50', SizeModule.CreateSize50());
        SizeCodeByKey.Add('52', SizeModule.CreateSize52());
        SizeCodeByKey.Add('54', SizeModule.CreateSize54());
        SizeCodeByKey.Add('56', SizeModule.CreateSize56());
        SizeCodeByKey.Add('S', SizeModule.CreateS());
        SizeCodeByKey.Add('M', SizeModule.CreateM());
        SizeCodeByKey.Add('L', SizeModule.CreateL());
        SizeCodeByKey.Add('XL', SizeModule.CreateXL());

        SizeCodeCacheInitialized := true;
    end;

    local procedure CreateLotDetailLine(LotCode: Code[20]; SizeRun: Code[10]; Size: Code[10]; Quantity: Decimal)
    begin
        if Size <> '' then begin
            if DefaultLotDetailLine.Get(LotCode, SizeRun, Size) then begin
                if DefaultLotDetailLine.Quantity <> Quantity then begin
                    DefaultLotDetailLine.Validate(Quantity, Quantity);
                    DefaultLotDetailLine.Modify(true);
                end;
                exit;
            end;

            DefaultLotDetailLine.Init();
            DefaultLotDetailLine.Validate("Default Lot No.", LotCode);
            DefaultLotDetailLine.Validate("Size Run", SizeRun);
            DefaultLotDetailLine.Validate(Size, Size);
            DefaultLotDetailLine.Validate(Quantity, Quantity);
            DefaultLotDetailLine.Insert(true);
        end;
    end;
}
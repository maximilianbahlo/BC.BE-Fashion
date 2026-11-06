namespace BeTerna.Fashion.Demo.Planning;

using Microsoft.Inventory.Item;

codeunit 5399191 "NOS Planning Scenario"
{
    Access = Internal;
    Permissions =
        tabledata Item = r,
        tabledata "Item Variant" = r;

    var
        ScenarioItemNo: Code[20];
        ScenarioVendorNo: Code[20];
        ScenarioCode: Code[10];
        ScenarioOpeningLocation: Code[10];
        ScenarioArticleIndex: Integer;
        ScenarioVariantCodes: List of [Code[10]];
        ScenarioVariantColours: Dictionary of [Code[10], Code[35]];
        ScenarioVariantQuantities: Dictionary of [Code[10], Integer];
        ScenarioLocationCodes: List of [Code[10]];
        ScenarioConfigurationErr: Label 'Configure a NOS demo scenario with an item, vendor, reference code, opening location, at least one variant and at least one location.';
        ScenarioQuantityErr: Label 'The quantity for NOS demo variant %1 must be greater than zero.', Comment = '%1 = variant code';
        MissingItemErr: Label 'The NOS demo item with search description %1 was not found. Run Planning master data first.', Comment = '%1 = stable article search description';
        InvalidArticleErr: Label 'NOS demo article index %1 is not configured.', Comment = '%1 = article index';
        InvalidSizeErr: Label 'Size %1 is not configured for NOS demo data. Use XS, S, M, L or XL.', Comment = '%1 = size code';
        NosScenarioReferenceCodeLbl: Label 'NOS%1', Comment = '%1 = article index';

    internal procedure GetArticleCount(): Integer
    begin
        exit(3);
    end;

    internal procedure GetArticleSearchDescription(ArticleIndex: Integer): Code[100]
    begin
        case ArticleIndex of
            1:
                exit('NOS-DEMO-TEE');
            2:
                exit('NOS-DEMO-HOODIE');
            3:
                exit('NOS-DEMO-POLO');
            else
                Error(InvalidArticleErr, ArticleIndex);
        end;
    end;

    internal procedure InitializeArticleScenario(ArticleIndex: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        Item.SetLoadFields("No.");
        Item.SetRange("Search Description", GetArticleSearchDescription(ArticleIndex));
        if not Item.FindFirst() then
            Error(MissingItemErr, GetArticleSearchDescription(ArticleIndex));
        InitializeScenario(Item."No.", '10000', CopyStr(StrSubstNo(NosScenarioReferenceCodeLbl, ArticleIndex), 1, 10), '101');
        ScenarioArticleIndex := ArticleIndex;
        ItemVariant.SetLoadFields(Code, "BET FN Size", "BET FN Colour");
        ItemVariant.SetRange("Item No.", Item."No.");
        if ItemVariant.FindSet() then
            repeat
                AddScenarioVariant(ItemVariant.Code, ItemVariant."BET FN Size", ItemVariant."BET FN Colour", GetSizeQuantity(ItemVariant."BET FN Size"));
            until ItemVariant.Next() = 0;
        AddScenarioLocation('101');
        AddScenarioLocation('102');
        AddScenarioLocation('103');
        CheckConfiguration();
    end;

    internal procedure InitializeScenario(ItemNo: Code[20]; VendorNo: Code[20]; ReferenceCode: Code[10]; OpeningLocationCode: Code[10])
    begin
        if (ItemNo = '') or (VendorNo = '') or (ReferenceCode = '') or (OpeningLocationCode = '') then
            Error(ScenarioConfigurationErr);
        ScenarioItemNo := ItemNo;
        ScenarioVendorNo := VendorNo;
        ScenarioCode := ReferenceCode;
        ScenarioOpeningLocation := OpeningLocationCode;
        ScenarioArticleIndex := 0;
        Clear(ScenarioVariantCodes);
        Clear(ScenarioVariantColours);
        Clear(ScenarioVariantQuantities);
        Clear(ScenarioLocationCodes);
    end;

    internal procedure AddScenarioVariant(VariantCode: Code[10]; SizeCode: Code[10]; ColourCode: Code[35]; Quantity: Integer)
    begin
        if (VariantCode = '') or (SizeCode = '') or (ColourCode = '') then
            Error(ScenarioConfigurationErr);
        if Quantity <= 0 then
            Error(ScenarioQuantityErr, VariantCode);
        ScenarioVariantQuantities.Add(VariantCode, Quantity);
        ScenarioVariantColours.Add(VariantCode, ColourCode);
        ScenarioVariantCodes.Add(VariantCode);
    end;

    internal procedure AddScenarioLocation(LocationCode: Code[10])
    begin
        if LocationCode = '' then
            Error(ScenarioConfigurationErr);
        if not ScenarioLocationCodes.Contains(LocationCode) then
            ScenarioLocationCodes.Add(LocationCode);
    end;

    internal procedure CheckConfiguration()
    begin
        if (ScenarioItemNo = '') or (ScenarioVariantCodes.Count() = 0) or (ScenarioLocationCodes.Count() = 0) then
            Error(ScenarioConfigurationErr);
    end;

    internal procedure GetItemNo(): Code[20]
    begin
        exit(ScenarioItemNo);
    end;

    internal procedure GetVendorNo(): Code[20]
    begin
        exit(ScenarioVendorNo);
    end;

    internal procedure GetVariantColour(VariantIndex: Integer): Code[35]
    begin
        exit(ScenarioVariantColours.Get(GetVariantCode(VariantIndex)));
    end;

    internal procedure GetReferenceCode(): Code[10]
    begin
        exit(ScenarioCode);
    end;

    internal procedure GetOpeningLocationCode(): Code[10]
    begin
        exit(ScenarioOpeningLocation);
    end;

    internal procedure GetVariantCount(): Integer
    begin
        exit(ScenarioVariantCodes.Count());
    end;

    internal procedure GetLocationCount(): Integer
    begin
        exit(ScenarioLocationCodes.Count());
    end;

    internal procedure GetPeriodDate(PeriodIndex: Integer): Date
    begin
        exit(CalcDate('<-CW>', WorkDate()) + (PeriodIndex - 7) * 7 + 2);
    end;

    internal procedure GetVariantQuantity(VariantIndex: Integer): Integer
    begin
        exit(ScenarioVariantQuantities.Get(GetVariantCode(VariantIndex)));
    end;

    internal procedure GetVariantQuantity(VariantIndex: Integer; PeriodIndex: Integer; QuantityPercent: Integer) Quantity: Integer
    var
        PeriodAdjustment: Integer;
    begin
        PeriodAdjustment := 0;
        if PeriodIndex > 0 then begin
            PeriodAdjustment := ((PeriodIndex * 7 + VariantIndex * 3 + ScenarioArticleIndex * 2 + QuantityPercent div 10) mod 5 - 2) * 5;
            if (PeriodIndex + VariantIndex + ScenarioArticleIndex + QuantityPercent div 10) mod 11 = 0 then
                PeriodAdjustment += 35;
        end;
        Quantity := Round(GetVariantQuantity(VariantIndex) * QuantityPercent * (100 + PeriodAdjustment) / 10000, 1, '=');
        if Quantity < 1 then
            Quantity := 1;
    end;

    internal procedure GetLocationQuantity(VariantIndex: Integer; LocationIndex: Integer; PeriodIndex: Integer; QuantityPercent: Integer) Quantity: Decimal
    var
        VariantQuantity: Integer;
    begin
        VariantQuantity := GetVariantQuantity(VariantIndex, PeriodIndex, QuantityPercent);
        Quantity := VariantQuantity div ScenarioLocationCodes.Count();
        if LocationIndex <= VariantQuantity mod ScenarioLocationCodes.Count() then
            Quantity += 1;
    end;

    internal procedure GetLocationCode(LocationIndex: Integer): Code[10]
    begin
        exit(ScenarioLocationCodes.Get(LocationIndex));
    end;

    internal procedure GetVariantCode(VariantIndex: Integer): Code[10]
    begin
        exit(ScenarioVariantCodes.Get(VariantIndex));
    end;

    internal procedure GetSizeCode(SizeIndex: Integer): Code[10]
    begin
        case SizeIndex of
            1:
                exit('XS');
            2:
                exit('S');
            3:
                exit('M');
            4:
                exit('L');
            5:
                exit('XL');
            else
                Error(InvalidSizeErr, Format(SizeIndex));
        end;
    end;

    local procedure GetSizeQuantity(SizeCode: Code[10]): Integer
    begin
        case SizeCode of
            'XS', 'XL':
                exit(6);
            'S', 'L':
                exit(18);
            'M':
                exit(30);
            else
                Error(InvalidSizeErr, SizeCode);
        end;
    end;
}
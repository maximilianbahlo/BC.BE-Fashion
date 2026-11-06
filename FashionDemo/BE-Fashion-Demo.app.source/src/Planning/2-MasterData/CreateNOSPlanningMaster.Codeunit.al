namespace BeTerna.Fashion.Demo.Planning;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Purchase;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Tracking;

codeunit 5399190 "Create NOS Planning Master"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Colours Assigned" = rm,
        tabledata Item = m;

    trigger OnRun()
    var
        Scenario: Codeunit "NOS Planning Scenario";
        ArticleIndex: Integer;
    begin
        CreateNOSTShirt();
        CreateNOSHoodie();
        CreateNOSPolo();
        for ArticleIndex := 1 to Scenario.GetArticleCount() do begin
            Scenario.InitializeArticleScenario(ArticleIndex);
            PrepareScenarioMasterData(Scenario);
        end;
    end;

    local procedure CreateNOSTShirt()
    var
        CreateColour: Codeunit "Create Colour";
        CreateItemCategory: Codeunit "Create Item Category";
        ItemNo: Code[20];
        DescriptionLbl: Label 'NOS Demo T-Shirt';
    begin
        ItemNo := CreateArticle(1, DescriptionLbl, 29.90, 9.90, CreateItemCategory.CreateItemCategoryShirt());
        CreateColourVariants(ItemNo, CreateColour.CreateColourWhite(), CreateColour.CreateStatisticColourWhite());
        CreateColourVariants(ItemNo, CreateColour.CreateColourNavy(), CreateColour.CreateStatisticColourBlue());
    end;

    local procedure CreateNOSHoodie()
    var
        CreateColour: Codeunit "Create Colour";
        CreateItemCategory: Codeunit "Create Item Category";
        ItemNo: Code[20];
        DescriptionLbl: Label 'NOS Demo Hoodie';
    begin
        ItemNo := CreateArticle(2, DescriptionLbl, 69.90, 24.90, CreateItemCategory.CreateItemCategorySweatshirt());
        CreateColourVariants(ItemNo, CreateColour.CreateColourBlack(), CreateColour.CreateStatisticColourBlack());
        CreateColourVariants(ItemNo, CreateColour.CreateColourGray(), CreateColour.CreateStatisticColourGray());
    end;

    local procedure CreateNOSPolo()
    var
        CreateColour: Codeunit "Create Colour";
        CreateItemCategory: Codeunit "Create Item Category";
        ItemNo: Code[20];
        DescriptionLbl: Label 'NOS Demo Polo';
    begin
        ItemNo := CreateArticle(3, DescriptionLbl, 39.90, 14.90, CreateItemCategory.CreateItemCategoryShirt());
        CreateColourVariants(ItemNo, CreateColour.CreateColourBlue(), CreateColour.CreateStatisticColourBlue());
        CreateColourVariants(ItemNo, CreateColour.CreateColourRed(), CreateColour.CreateStatisticColourRed());
    end;

    local procedure CreateArticle(ArticleIndex: Integer; Description: Text[100]; UnitPrice: Decimal; UnitCost: Decimal; ItemCategoryCode: Code[20]): Code[20]
    var
        Item: Record Item;
        SizeRunsAssigned: Record "BET FN Size Runs Assigned";
        Scenario: Codeunit "NOS Planning Scenario";
        CreateFashionItem: Codeunit "Create Fashion Item";
        CreateUnitOfMeasure: Codeunit "Create Unit of Measure Codes";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        CreateSeason: Codeunit "Create Season";
        CreateBrand: Codeunit "Create Brand";
        CreateDivision: Codeunit "Create Division";
        CreateMainWaregroup: Codeunit "Create Main Waregroup";
        CreateSizeRun: Codeunit "Create Size Run";
        CreateSizeRunsAssigned: Codeunit "Create SizeRuns Assigned";
    begin
        CreateFashionItem.InsertStandardData(Item, Description, Scenario.GetArticleSearchDescription(ArticleIndex), CreateUnitOfMeasure.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), UnitPrice, 0, Enum::"Costing Method"::FIFO, UnitCost, UnitCost, UnitCost, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, CreateUnitOfMeasure.CreatePieceUnitOfMeasure(), CreateUnitOfMeasure.CreatePieceUnitOfMeasure(), ItemCategoryCode, '', true, '', '', false);
        CreateFashionItem.InsertFashionData(Item, Enum::"BET FN Identification Nos Type"::GTIN, CreateSeason.CreateSeasonAutumnWinterInYear2026(), CreateBrand.CreateRhapsodyBrand(), CreateDivision.CreateApparelDivision(), CreateMainWaregroup.CreateMainWaregroupWomensBlousesKnitwear(), UnitPrice, '', true, true, false, '');
        Item.Validate("BET FN NOS", true);
        Item.Modify(true);
        CreateSizeRunsAssigned.CreateSizeRunAssigned(SizeRunsAssigned, CreateSizeRun.CreateSizeRunUnisexXxsToXxxl(), Item."No.", 0);
        exit(Item."No.");
    end;

    local procedure CreateColourVariants(ItemNo: Code[20]; ColourCode: Code[35]; StatisticColourCode: Code[10])
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
        ItemVariant: Record "Item Variant";
        CreateColour: Codeunit "Create Colour";
        CreateItemVariant: Codeunit "Create Item Variant";
        CreateSizeRun: Codeunit "Create Size Run";
        Scenario: Codeunit "NOS Planning Scenario";
        SizeRunCode: Code[10];
        SizeCode: Code[10];
        VariantCode: Code[10];
        SizeIndex: Integer;
        VariantCodeTok: Label '%1-%2', Locked = true;
    begin
        CreateColour.CreateColourAssigned(ColoursAssigned, ItemNo, ColourCode);
        ColoursAssigned.Validate(NOS, true);
        ColoursAssigned.Validate("Active For Replenishment", true);
        ColoursAssigned.Modify(true);
        SizeRunCode := CreateSizeRun.CreateSizeRunUnisexXxsToXxxl();
        for SizeIndex := 1 to 5 do begin
            SizeCode := Scenario.GetSizeCode(SizeIndex);
            VariantCode := CopyStr(StrSubstNo(VariantCodeTok, ColourCode, SizeCode), 1, MaxStrLen(VariantCode));
            CreateItemVariant.CreateItemVariant(ItemVariant, VariantCode, ItemNo, SizeRunCode, SizeCode, SizeIndex * 10, ColourCode, StatisticColourCode, SizeIndex);
        end;
    end;

    local procedure PrepareScenarioMasterData(Scenario: Codeunit "NOS Planning Scenario")
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
        ModifyFashionItemVendor: Codeunit "Modify Fashion Item Vendor";
    begin
        ModifyFashionItemVendor.ModifyItemVendor(Scenario.GetItemNo(), Scenario.GetVendorNo(), '');
        ColoursAssigned.SetRange("Item No.", Scenario.GetItemNo());
        if ColoursAssigned.FindSet(true) then
            repeat
                ColoursAssigned.Validate(NOS, true);
                ColoursAssigned.Modify(true);
            until ColoursAssigned.Next() = 0;
    end;
}
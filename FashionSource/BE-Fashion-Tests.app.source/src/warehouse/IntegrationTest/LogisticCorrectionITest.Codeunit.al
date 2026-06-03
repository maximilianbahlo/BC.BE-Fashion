namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Inventory.Item;
using Microsoft.Warehouse.Setup;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Structure;
using BeTerna.Fashion.Test.Inventory;
using Microsoft.Warehouse.Ledger;
using System.Security.User;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Warehouse.Journal;
using BeTerna.Fashion.Test.LazySetup;
codeunit 92118 "Logistic Correction ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        LogisticCorrectionPrefix: Label 'LC';

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure TestLogisticCorrectionPostingCreatesWarehouseEntries()
    var
        BETFNCorrectionHeader: Record "BET FN Logistic Correction Hdr";
        BETFNCorrectionLine: Record "BET FN Logistic Correction Ln";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseClass: Record "Warehouse Class";
        AdjustWarehouseClass: Record "Warehouse Class";
        Bin: Record Bin;
        AdjustmentBin: Record Bin;
        Zone: Record Zone;
        AdjustZone: Record Zone;
        ReasonCode: Record "Reason Code";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryUtility: Codeunit "Library - Utility";
        InventoryScenario: Codeunit "InventoryScenario";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Location is created; with Bin Mandatory enabled
        LibraryWarehouse.CreateLocationWMS(Location, true, true, false, false, false);
        Location.Validate("Directed Put-away and Pick", true);
        Location.Modify(true);

        // [GIVEN] Create Setup Data and update the Fashion Setup
        SetupNoSeries();
        SetupReasonCode(ReasonCode);
        SetupGeneralPostingSetup();
        SetupWarehouseJournalBatch(Location.Code);
        InitializeUserSettings();


        // [GIVEN] Bin is created; with Adjustment Bin Code set on Location
        LibraryWarehouse.CreateWarehouseClass(WarehouseClass);
        LibraryWarehouse.CreateZone(Zone, 'TestZone', Location.Code, LibraryWarehouse.SelectBinType(false, false, true, true), WarehouseClass.Code, '', 1, false);
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), Zone.Code, LibraryWarehouse.SelectBinType(false, false, true, true));

        LibraryWarehouse.CreateWarehouseClass(AdjustWarehouseClass);
        LibraryWarehouse.CreateZone(AdjustZone, 'TestAdZone', Location.Code, LibraryWarehouse.SelectBinType(false, false, false, false), AdjustWarehouseClass.Code, '', 1, false);
        LibraryWarehouse.CreateBin(AdjustmentBin, Location.Code, LibraryUtility.GenerateGUID(), AdjustZone.Code, LibraryWarehouse.SelectBinType(false, false, false, false));
        Location.Validate("Adjustment Bin Code", AdjustmentBin.Code);
        Location.Modify(true);

        // [GIVEN] Fashion Item + Variant is created
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        //  [GIVEN] Logistic Correction Header is created
        CreateLogisticCorrectionHeader(BETFNCorrectionHeader, Location.Code, ReasonCode.Code);

        // [GIVEN] Logistic Correction Lines are created
        CreateLogisticCorrectionLine(
            BETFNCorrectionLine,
            BETFNCorrectionHeader,
            Bin.Code,
            Item."No.",
            ReasonCode.Code,
            ItemVariant.Code,
            10, // Quantity
            BETFNCorrectionHeader."Gen. Bus. Posting Group"
        );

        // [WHEN] Release the Logistic Correction Document
        SetStatusToRelease(BETFNCorrectionHeader);

        // [WHEN] Posting the Logistic Correction Document
        PostLogisticCorrectionDocument(BETFNCorrectionHeader);

        // [THEN] Verify that warehouse entries are created correctly
        ValidateWarehouseEntries4AdjustmentBin(Location.Code, AdjustmentBin.Code, Item."No.", 10);
        ValidateWarehouseEntries4Bin(Location.Code, Bin.Code, Item."No.", 10);
    end;

    local procedure ValidateWarehouseEntries4AdjustmentBin(LocationCode: Code[10]; BinCode: Code[20]; ItemNo: Code[20]; Quantity: Decimal)
    var
        WarehouseEntry: Record "Warehouse Entry";
        Assert: Codeunit Assert;
        NoEntryErr: Label 'Warehouse Entry not found for Item %1 in Bin %2 at Location %3 with Quantity %4';
    begin
        WarehouseEntry.SetRange("Location Code", LocationCode);
        WarehouseEntry.SetRange("Bin Code", BinCode);
        WarehouseEntry.SetRange("Item No.", ItemNo);
        WarehouseEntry.SetRange(Quantity, Quantity);
        WarehouseEntry.SetRange("Entry Type", WarehouseEntry."Entry Type"::"Positive Adjmt.");

        Assert.IsTrue(
            WarehouseEntry.FindFirst(),
            StrSubstNo(NoEntryErr, ItemNo, BinCode, LocationCode, Quantity));

        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Location Code", LocationCode);
        WarehouseEntry.SetRange("Bin Code", BinCode);
        WarehouseEntry.SetRange("Item No.", ItemNo);
        WarehouseEntry.SetRange(Quantity, -Quantity);
        WarehouseEntry.SetRange("Entry Type", WarehouseEntry."Entry Type"::"Negative Adjmt.");

        Assert.IsTrue(
            WarehouseEntry.FindFirst(),
            StrSubstNo(NoEntryErr, ItemNo, BinCode, LocationCode, Quantity));
    end;

    local procedure ValidateWarehouseEntries4Bin(LocationCode: Code[10]; BinCode: Code[20]; ItemNo: Code[20]; Quantity: Decimal)
    var
        WarehouseEntry: Record "Warehouse Entry";
        Assert: Codeunit Assert;
        NoEntryErr: Label 'Warehouse Entry not found for Item %1 in Bin %2 at Location %3 with Quantity %4';
    begin
        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Location Code", LocationCode);
        WarehouseEntry.SetRange("Bin Code", BinCode);
        WarehouseEntry.SetRange("Item No.", ItemNo);
        WarehouseEntry.SetRange(Quantity, Quantity);
        WarehouseEntry.SetRange("Entry Type", WarehouseEntry."Entry Type"::"Positive Adjmt.");

        Assert.IsTrue(
            WarehouseEntry.FindFirst(),
            StrSubstNo(NoEntryErr, ItemNo, BinCode, LocationCode, Quantity));
    end;

    local procedure SetupNoSeries()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LibraryERM: Codeunit "Library - ERM";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Logistic Corr. Nos.", LibraryERM.CreateNoSeriesCode(LogisticCorrectionPrefix));
        BETFNFashionSetup.Validate("Posted Logistic Corr. Nos.", LibraryERM.CreateNoSeriesCode(LogisticCorrectionPrefix));
        BETFNFashionSetup.Modify(true);
    end;

    procedure InitializeUserSettings()
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get(UserId()) then begin
            UserSetup.Validate("BET FN Allowance Post Log Cor", true);
            UserSetup.Modify();
        end else begin
            UserSetup.Init();
            UserSetup.Validate("User ID", UserId());
            UserSetup.Validate("BET FN Allowance Post Log Cor", true);
            UserSetup.Insert(true);
        end;
    end;

    local procedure SetupReasonCode(var ReasonCode: Record "Reason Code")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        CodeLbl: Label 'LC001', Locked = true;
        DescriptionLbl: Label 'Test Reason Code', Locked = true;
    begin
        ReasonCode.Init();
        ReasonCode.Validate("Code", CodeLbl);
        ReasonCode.Validate("Description", DescriptionLbl);
        ReasonCode.Insert(true);

        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Logistic Corr. Reason Code", ReasonCode.Code);
        BETFNFashionSetup.Modify(true);
    end;

    local procedure SetupGeneralPostingSetup()
    var
        GeneralPostingSetup: Record "General Posting Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
        GenProductPostingGroup: Record "Gen. Product Posting Group";
        LibraryERM: Codeunit "Library - ERM";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryERM.CreateGenBusPostingGroup(GenBusinessPostingGroup);
        LibraryERM.CreateGenProdPostingGroup(GenProductPostingGroup);
        LibraryERMCountryData.UpdateGeneralPostingSetup();

        if not GeneralPostingSetup.Get(GenBusinessPostingGroup.Code, GenProductPostingGroup.Code) then begin
            GeneralPostingSetup.Init();
            GeneralPostingSetup.Validate("Gen. Bus. Posting Group", GenBusinessPostingGroup.Code);
            GeneralPostingSetup.Validate("Gen. Prod. Posting Group", GenProductPostingGroup.Code);
            GeneralPostingSetup.Insert(true);
        end;

        LibraryERM.FindGenBusinessPostingGroup(GenBusinessPostingGroup);

        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Logistic Corr. PostingGroup", GenBusinessPostingGroup.Code);
        BETFNFashionSetup.Modify(true);
    end;

    local procedure SetupWarehouseJournalBatch(LocationCode: Code[10])
    var
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        SourceCode: Record "Source Code";
        LibraryERM: Codeunit "Library - ERM";
        TemplateNameTok: Label 'ITEM', Locked = true;
        TemplateDescTok: Label 'Adjustment', Locked = true;
        BatchNameTok: Label 'DEFAULT', Locked = true;
        BatchDescTok: Label 'Default Warehouse Journal Batch', Locked = true;
    begin
        if not WarehouseJournalTemplate.Get(TemplateNameTok) then begin
            LibraryERM.CreateSourceCode(SourceCode);

            WarehouseJournalTemplate.Init();
            WarehouseJournalTemplate.Validate(Name, TemplateNameTok);
            WarehouseJournalTemplate.Validate("Description", TemplateDescTok);
            WarehouseJournalTemplate.Validate(Type, WarehouseJournalTemplate.Type::Item);
            WarehouseJournalTemplate.Validate("No. Series", LibraryERM.CreateNoSeriesCode());
            WarehouseJournalTemplate.Insert(true);

            WarehouseJournalTemplate.Validate("Source Code", SourceCode.Code);
            WarehouseJournalTemplate.Modify(true);
        end;

        if not WarehouseJournalBatch.Get(TemplateNameTok, BatchNameTok, LocationCode) then begin
            WarehouseJournalBatch.Init();
            WarehouseJournalBatch.Validate("Journal Template Name", TemplateNameTok);
            WarehouseJournalBatch.Validate(Name, BatchNameTok);
            WarehouseJournalBatch.Validate("Location Code", LocationCode);
            WarehouseJournalBatch.Validate("Description", BatchDescTok);
            WarehouseJournalBatch.Insert(true);
        end;

        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup.Validate("Whse. Cor. J. Template", TemplateNameTok);
        BETFNBEWarehouseSetup.Validate("Whse. Cor. J. Batch Name", BatchNameTok);
        BETFNBEWarehouseSetup.Modify(true);
    end;

    local procedure CreateLogisticCorrectionHeader(var BETFNCorrectionHeader: Record "BET FN Logistic Correction Hdr"; LocationCode: Code[10]; ReasonCode: Code[10])
    var
        DescriptionLbl: Label 'Test Logistic Correction', Locked = true;
    begin
        BETFNCorrectionHeader.Init();
        BETFNCorrectionHeader.Validate("Location Code", LocationCode);
        BETFNCorrectionHeader.Validate("Description", DescriptionLbl);
        BETFNCorrectionHeader.Validate("Entry Type", BETFNCorrectionHeader."Entry Type"::"Positive Adjmt.");
        BETFNCorrectionHeader.Validate("Reason Code", ReasonCode);
        BETFNCorrectionHeader.Insert(true);
    end;

    local procedure CreateLogisticCorrectionLine(
        var BETFNCorrectionLine: Record "BET FN Logistic Correction Ln";
        var BETFNCorrectionHeader: Record "BET FN Logistic Correction Hdr";
        BinCode: Code[20];
        ItemNo: Code[20];
        ReasonCode: Code[10];
        ItemVariantCode: Code[10];
        Quantity: Decimal;
        GenBusPostingGroup: Code[20]
    )
    var
        BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
        NextLineNo: Integer;
        EntryType: Option "Positive Adjmt.","Negative Adjmt.";
    begin
        NextLineNo := 0;

        BETFNLogisticCorrectionMgt.CreateLogisticCorrectionLine(
            BETFNCorrectionHeader,
            BETFNCorrectionLine,
            NextLineNo,
            BETFNCorrectionHeader."Location Code",
            BinCode,
            EntryType::"Positive Adjmt.",
            ReasonCode,
            GenBusPostingGroup,
            ItemNo,
            ItemVariantCode,
            Quantity,
            0,
            0,
            '',
            0
        );
    end;

    local procedure PostLogisticCorrectionDocument(var BETFNCorrectionHeader: Record "BET FN Logistic Correction Hdr")
    var
        PostLogisticCorrection: Codeunit "BET FN Posting Logistic Cor";
    begin
        PostLogisticCorrection.PostCorrectionDoc(BETFNCorrectionHeader);
    end;

    local procedure SetStatusToRelease(var BETFNCorrectionHeader: Record "BET FN Logistic Correction Hdr")
    var
        PostLogisticCorrection: Codeunit "BET FN Posting Logistic Cor";
    begin
        PostLogisticCorrection.SetStatus(BETFNCorrectionHeader, BETFNCorrectionHeader.Status::Released);
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNLazySetup.Run();

        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Skip Stock Value Entries", true);
        BETFNFashionSetup.Modify();
    end;
}


#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594468 "BET FD Create Posting"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateGLAccounts();
        SetPostingGroupSetup();
        CreateInventoryPostingGroups();
        SetupAdviceProcess();
        CreateGenBusPostingGroups();
        CreateGenPostingSetup();
        CreateInventoryPostingSetup();
        CreateItemJournalTemplateAndBatch();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo G/L account
    /// </summary>
    /// <param name="GLAccount"></param>
    /// <param name="No"></param>
    /// <param name="Name"></param>
    /// <param name="AccountType"></param>
    /// <param name="IncomeBalance"></param>
    /// <param name="AccountCategory"></param>
    local procedure CreateGLAccount(var GLAccount: Record "G/L Account"; No: Code[20]; Name: Text[100]; AccountType: Enum "G/L Account Type"; IncomeBalance: Enum "G/L Account Income/Balance"; AccountCategory: Enum "G/L Account Category")
    begin
        if not GLAccount.Get(No) then begin
            GLAccount.Init();
            GLAccount."No." := No;
            GLAccount.Name := Name;
            GLAccount."Account Type" := AccountType;
            GLAccount."Account Category" := AccountCategory;
            GLAccount."Income/Balance" := IncomeBalance;
            GLAccount.Insert(true);
        end;
    end;

    /// <summary>
    /// Creates fashion g/l accounts
    /// </summary>
    local procedure CreateGLAccounts()
    var
        GLAccount: Record "G/L Account";
    begin
        Clear(GLAccount);
        CreateGLAccount(GLAccount, '3982', 'Finished goods', Enum::"G/L Account Type"::Posting, Enum::"G/L Account Income/Balance"::"Income Statement", Enum::"G/L Account Category"::Assets);
        Clear(GLAccount);
        CreateGLAccount(GLAccount, '3985', 'Finished goods (Interim)', Enum::"G/L Account Type"::Posting, Enum::"G/L Account Income/Balance"::"Income Statement", Enum::"G/L Account Category"::Assets);
        Clear(GLAccount);
        CreateGLAccount(GLAccount, '3960', 'Inventory changes', Enum::"G/L Account Type"::Posting, Enum::"G/L Account Income/Balance"::"Income Statement", Enum::"G/L Account Category"::Assets);
    end;

    /// <summary>
    /// Sets posting group setup
    /// </summary>
    local procedure SetPostingGroupSetup()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // update Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."PostWithemptGen.Bus.PosGr.allo" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Sets up advice process
    /// </summary>
    local procedure SetupAdviceProcess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Dif. AdviceGenB. Posting Group" := 'INLAND';
        BETFNFashionSetup."Dif. Advice Reason Code" := 'AVISDIFF';
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo inventory posting groups
    /// </summary>
    /// <param name="InventoryPostingGroup"></param>
    /// <param name="InvPostGroupCode"></param>
    /// <param name="Description"></param>
    local procedure CreateInventoryPostingGroup(var InventoryPostingGroup: Record "Inventory Posting Group"; InvPostGroupCode: Code[20]; Description: Text[50])
    begin
        InventoryPostingGroup.Init();
        InventoryPostingGroup.Code := InvPostGroupCode;
        InventoryPostingGroup.Description := Description;
        InventoryPostingGroup.Insert(true);
    end;

    /// <summary>
    /// Creates fashion inventory posting groups
    /// </summary>
    local procedure CreateInventoryPostingGroups()
    var
        InventoryPostingGroup: Record "Inventory Posting Group";
    begin
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '1', 'Merchandise');
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '2', 'In-house production');
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '3', 'Serial');
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo gen. business posting group
    /// </summary>
    /// <param name="GenBusinessPostingGroup"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    local procedure CreateGenBusPostingGroup(var GenBusinessPostingGroup: Record "Gen. Business Posting Group"; Code: Code[10]; Description: Text[100])
    begin
        GenBusinessPostingGroup.Init();
        GenBusinessPostingGroup.Code := Code;
        GenBusinessPostingGroup.Description := Description;
        GenBusinessPostingGroup.Insert();
    end;

    /// <summary>
    /// Creates fashion gen. business posting groups
    /// </summary>
    local procedure CreateGenBusPostingGroups()
    var
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
    begin
        Clear(GenBusinessPostingGroup);
        CreateGenBusPostingGroup(GenBusinessPostingGroup, 'FN DEMO', 'Fashion Demonstration Data');
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo gen. business posting group
    /// </summary>
    /// <param name="GenBusinessPostingGroup"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    local procedure CreateGenPostingSetup(var GeneralPostingSetup: Record "General Posting Setup"; GenBusPostingGroup: Code[20]; GenProdPostingGroup: Code[20])
    begin
        GeneralPostingSetup.Init();
        GeneralPostingSetup."Gen. Bus. Posting Group" := GenBusPostingGroup;
        GeneralPostingSetup."Gen. Prod. Posting Group" := GenProdPostingGroup;
        GeneralPostingSetup."Inventory Adjmt. Account" := '3960';
        GeneralPostingSetup.Insert();
    end;

    /// <summary>
    /// Creates fashion gen. business posting groups
    /// </summary>
    local procedure CreateGenPostingSetup()
    var
        GeneralPostingSetup: Record "General Posting Setup";
    begin
        Clear(GeneralPostingSetup);
        CreateGenPostingSetup(GeneralPostingSetup, 'FN DEMO', 'HANDEL');
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo inventory posting setup
    /// </summary>
    /// <param name="CustomerPostingGroup"></param>
    /// <param name="CustPostGrCode"></param>
    /// <param name="Desc"></param>
    local procedure CreateInvtPostingSetup(var InventoryPostingSetup: Record "Inventory Posting Setup"; LocationCode: Code[10]; InventoryPostingGroupCode: Code[20]; InventoryAcc: Code[20]; InventoryAccInterim: Code[20]; WIPAcc: Code[20]; MatVarAcc: Code[20]; CapVarAcc: Code[20]; SubVarAcc: Code[20]; CapOverVarAcc: Code[20]; MfgOverVarAcc: Code[20])
    begin
        InventoryPostingSetup.Init();
        InventoryPostingSetup."Location Code" := LocationCode;
        InventoryPostingSetup."Invt. Posting Group Code" := InventoryPostingGroupCode;
        InventoryPostingSetup.Validate("Inventory Account", InventoryAcc);
        InventoryPostingSetup.Validate("Inventory Account (Interim)", InventoryAccInterim);
        InventoryPostingSetup."WIP Account" := WIPAcc;
        InventoryPostingSetup."Material Variance Account" := MatVarAcc;
        InventoryPostingSetup."Capacity Variance Account" := CapVarAcc;
        InventoryPostingSetup."Subcontracted Variance Account" := SubVarAcc;
        InventoryPostingSetup."Cap. Overhead Variance Account" := CapOverVarAcc;
        InventoryPostingSetup."Mfg. Overhead Variance Account" := MfgOverVarAcc;
        InventoryPostingSetup.Insert();
    end;

    /// <summary>
    /// Creates fashion inventory posting setup
    /// </summary>
    local procedure CreateInventoryPostingSetup()
    var
        InventoryPostingSetup: Record "Inventory Posting Setup";
    begin
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01A', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01A', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01A', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '02', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '02', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '02', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '101', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '101', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '101', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '102', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '102', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '102', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '103', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '103', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '103', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '104', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '104', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '104', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '105', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '105', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '105', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '106', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '106', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '106', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '107', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '107', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '107', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '108', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '108', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '108', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '109', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '109', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '109', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '110', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '110', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '110', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '111', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '111', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '111', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '112', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '112', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '112', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#101', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#101', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#101', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#102', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#102', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#102', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#103', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#103', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#103', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
    end;

    /// <summary>
    /// Create Journal Template and Batch
    /// </summary>
    local procedure CreateItemJournalTemplateAndBatch()
    var
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
    begin
        ItemJournalTemplate.Init();
        ItemJournalTemplate.Name := 'ITEM';
        ItemJournalTemplate.Description := 'Item';
        ItemJournalTemplate.Insert(true);

        ItemJournalBatch.Init();
        ItemJournalBatch."Journal Template Name" := 'ITEM';
        ItemJournalBatch.SetupNewBatch();
        ItemJournalBatch.Name := 'DEFAULT';
        ItemJournalBatch.Description := 'Default';
        ItemJournalBatch.Insert(true);
    end;
}
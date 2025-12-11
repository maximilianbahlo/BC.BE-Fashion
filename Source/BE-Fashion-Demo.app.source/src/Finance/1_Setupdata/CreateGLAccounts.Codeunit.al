namespace BeTerna.Fashion.Demo.Finance;
using Microsoft.Finance.GeneralLedger.Account;
using Microsoft.Finance.GeneralLedger.Setup;
using BeTerna.Fashion.Demo.Inventory;

codeunit 5240916 "Create GL Accounts"
{
    Access = Internal;
    Permissions =
        tabledata "G/L Account" = RI,
        tabledata "BET FN Fashion Setup" = RM,
        tabledata "General Posting Setup" = RI;


    var
        GLAccountGlobal: Record "G/L Account";
        FinanceLabels: Codeunit "Finance Labels";
        InventoryLabelMgmt: Codeunit "Inventory Label Mgmt";

    trigger OnRun()
    begin
        CreateGLAccountFinishedGoods();
        CreateGLAccountInventoryChanges();
        CreateGLAccountFinishedGoodsInterim();
        CreateGenPostingSetups();
    end;

    local procedure CreateGLAccountFinishedGoods()
    begin
        CreateGLAccount(
            GLAccountGlobal,
            FinanceLabels.GetGLAccountNo3982Tok(),
            FinanceLabels.GetGLAccountFinishedGoodsLbl(),
            Enum::"G/L Account Type"::Posting,
            Enum::"G/L Account Report Type"::"Balance Sheet",
            Enum::"G/L Account Category"::Assets
        );
    end;

    local procedure CreateGLAccountInventoryChanges()
    begin
        CreateGLAccount(
            GLAccountGlobal,
            FinanceLabels.GetGLAccountNo3960Tok(),
            FinanceLabels.GetGLAccountInventoryChangesLbl(),
            Enum::"G/L Account Type"::Posting,
            Enum::"G/L Account Report Type"::"Balance Sheet",
            Enum::"G/L Account Category"::Assets
        );
    end;

    local procedure CreateGLAccountFinishedGoodsInterim()
    begin
        CreateGLAccount(
            GLAccountGlobal,
            FinanceLabels.GetGLAccountNo3985Tok(),
            FinanceLabels.GetGLAccountFinishedGoodsInterimLbl(),
            Enum::"G/L Account Type"::Posting,
            Enum::"G/L Account Report Type"::"Balance Sheet",
            Enum::"G/L Account Category"::Assets
        );
    end;

    local procedure CreateGLAccount(
        var GLAccount: Record "G/L Account";
        No: Code[20];
        Name: Text[100];
        AccountType: Enum "G/L Account Type";
                         IncomeBalance: Enum "G/L Account Report Type";
                         AccountCategory: Enum "G/L Account Category"
    )
    begin
        if not GLAccount.Get(No) then begin
            GLAccount.Init();
            GLAccount.Validate("No.", No);
            GLAccount.Validate("Name", Name);
            GLAccount.Validate("Account Type", AccountType);
            GLAccount.Validate("Account Category", AccountCategory);
            GLAccount.Validate("Income/Balance", IncomeBalance);
            GLAccount.Insert(true);
        end;
    end;
    //General Posting Setup
    local procedure CreateGenPostingSetup(var GeneralPostingSetup: Record "General Posting Setup"; GenBusPostingGroup: Code[20]; GenProdPostingGroup: Code[20])
    begin
        if GeneralPostingSetup.Get(GenBusPostingGroup, GenProdPostingGroup) then
            exit;
        GeneralPostingSetup.Init();
        GeneralPostingSetup.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
        GeneralPostingSetup.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
        GeneralPostingSetup.Validate("Inventory Adjmt. Account", '3960');
        GeneralPostingSetup.Insert();
    end;

    local procedure CreateGenPostingSetups()
    var
        GeneralPostingSetup: Record "General Posting Setup";
    begin
        Clear(GeneralPostingSetup);
        CreateGenPostingSetup(GeneralPostingSetup, InventoryLabelMgmt.GetFNDemoGenPostingGroupTok(), InventoryLabelMgmt.GetHandelLbl());
    end;
}
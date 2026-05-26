namespace BeTerna.Fashion.Demo.Finance;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Finance.GeneralLedger.Account;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Finance.VAT.Setup;

codeunit 5240916 "Create GL Accounts"
{
    Access = Internal;
    Permissions =
        tabledata "G/L Account" = RI,
        tabledata "Gen. Product Posting Group" = ri,
        tabledata "General Posting Setup" = RI,
        tabledata "VAT Business Posting Group" = ri;


    var
        GLAccountGlobal: Record "G/L Account";
        FinanceLabels: Codeunit "Finance Labels";
        SharedLabelProvider: Codeunit "Shared Label Provider";

    trigger OnRun()
    begin
        CreateGenProdPostingGroupHandel();
        CreateGenPostingGroupRohmat();
        CreateVATBusPostingGroupInland();

        CreateGLAccountFinishedGoods();
        CreateGLAccountInventoryChanges();
        CreateGLAccountFinishedGoodsInterim();
        CreateGenPostingSetups();
    end;

    #region Posting Groups
    local procedure CreateVATBusPostingGroupInland()
    var
        VATBusPostingGroup: Record "VAT Business Posting Group";
    begin
        if VATBusPostingGroup.Get(SharedLabelProvider.GetInlandLbl()) then
            exit;

        VATBusPostingGroup.Init();
        VATBusPostingGroup.Validate("Code", SharedLabelProvider.GetInlandLbl());
        VATBusPostingGroup.Validate("Description", SharedLabelProvider.GetInlandLbl());
        VATBusPostingGroup.Insert(true);
    end;

    local procedure CreateGenProdPostingGroupHandel()

    begin
        CreateGenPostingGroup(
            SharedLabelProvider.GetHandelLbl(),
            SharedLabelProvider.GetHandelLbl(),
            SharedLabelProvider.GetVAT19Tok()
        );
    end;

    local procedure CreateGenPostingGroupRohmat()
    begin
        CreateGenPostingGroup(
            SharedLabelProvider.GetRohmatTok(),
            SharedLabelProvider.GetRohmatTok(),
            SharedLabelProvider.GetVAT19Tok()
        );
    end;

    local procedure CreateGenPostingGroup(Code: Code[20]; Description: Text[100]; DefaultVATProdPostingGroup: Code[20])
    var
        GenProductPostingGroup: Record "Gen. Product Posting Group";
    begin
        if GenProductPostingGroup.Get(Code) then
            exit;

        GenProductPostingGroup.Validate(Code, Code);
        GenProductPostingGroup.Validate("Description", Description);
        GenProductPostingGroup.Validate("Def. VAT Prod. Posting Group", DefaultVATProdPostingGroup);
        GenProductPostingGroup.Validate("Auto Insert Default", true);
        GenProductPostingGroup.Insert(true);
    end;
    #endregion

    #region Account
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
    #endregion
    #region General Posting Setup
    local procedure CreateGenPostingSetup(var GeneralPostingSetup: Record "General Posting Setup"; GenBusPostingGroup: Code[20]; GenProdPostingGroup: Code[20])
    begin
        if GeneralPostingSetup.Get(GenBusPostingGroup, GenProdPostingGroup) then
            exit;

        GeneralPostingSetup.Init();
        GeneralPostingSetup.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
        GeneralPostingSetup.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
        GeneralPostingSetup.Validate("Inventory Adjmt. Account", '3960');
        GeneralPostingSetup.Insert(false);
    end;

    local procedure CreateGenPostingSetups()
    var
        GeneralPostingSetup: Record "General Posting Setup";
    begin
        Clear(GeneralPostingSetup);
        CreateGenPostingSetup(GeneralPostingSetup, SharedLabelProvider.GetFNDemoGenPostingGroupTok(), SharedLabelProvider.GetHandelLbl());
    end;
    #endregion
}

namespace BeTerna.Fashion.Commission.Test;

using Microsoft.Finance.GeneralLedger.Account;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Inventory.Item;

codeunit 91041 FixCronusHelper
{
    Access = Internal;
    Permissions =
    tabledata "G/L Account" = ri,
    tabledata "Gen. Business Posting Group" = ri,
    tabledata "Gen. Product Posting Group" = ri,
    tabledata "General Posting Setup" = rim,
    tabledata "Inventory Posting Group" = ri,
    tabledata "VAT Business Posting Group" = ri,
    tabledata "VAT Posting Setup" = rim,
    tabledata "VAT Product Posting Group" = ri;

    var
        LibraryERM: Codeunit "Library - ERM";


    trigger OnRun()
    var
        FertigPostingGroupTok: Label 'FERTIG', Locked = true;
    begin
        // CreateMissingGenPostingSetup();
        CreateInventoryPostingGroup(FertigPostingGroupTok);
        CreateGenBusPostingGroup(FertigPostingGroupTok);
        CreateInventoryPostingGLAccounts();
        CreateFashionPostingGroups();
        CreateFashionVATPostingSetup();
        CreateFashionGeneralPostingSetup();
    end;

    local procedure CreateFashionPostingGroups()
    var
        GenProductPostingGroup: Record "Gen. Product Posting Group";
        VATBusinessPostingGroup: Record "VAT Business Posting Group";
        VATProductPostingGroup: Record "VAT Product Posting Group";
    begin
        if not GenProductPostingGroup.Get('HANDEL') then begin
            GenProductPostingGroup.Init();
            GenProductPostingGroup.Validate(Code, 'HANDEL');
            GenProductPostingGroup.Insert(true);
        end;
        if not VATBusinessPostingGroup.Get('INLAND') then begin
            VATBusinessPostingGroup.Init();
            VATBusinessPostingGroup.Validate(Code, 'INLAND');
            VATBusinessPostingGroup.Insert(true);
        end;
        if not VATProductPostingGroup.Get('VAT19') then begin
            VATProductPostingGroup.Init();
            VATProductPostingGroup.Validate(Code, 'VAT19');
            VATProductPostingGroup.Insert(true);
        end;
    end;

    local procedure CreateFashionVATPostingSetup()
    var
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        if VATPostingSetup.Get('INLAND', 'VAT19') then
            exit;

        LibraryERM.CreateVATPostingSetup(VATPostingSetup, 'INLAND', 'VAT19');
        VATPostingSetup.Validate("VAT Identifier", 'VAT19');
        VATPostingSetup.Validate("VAT %", 19);
        VATPostingSetup.Validate("Sales VAT Account", LibraryERM.CreateGLAccountNo());
        VATPostingSetup.Validate("Purchase VAT Account", LibraryERM.CreateGLAccountNo());
        VATPostingSetup.Modify(true);
    end;

    local procedure CreateFashionGeneralPostingSetup()
    var
        GeneralPostingSetup: Record "General Posting Setup";
    begin
        if GeneralPostingSetup.Get('FERTIG', 'HANDEL') then
            exit;

        LibraryERM.CreateGeneralPostingSetup(GeneralPostingSetup, 'FERTIG', 'HANDEL');
        GeneralPostingSetup.Validate("Sales Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Sales Credit Memo Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Sales Prepayments Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Purch. Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Purch. Credit Memo Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Purch. Prepayments Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("COGS Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("COGS Account (Interim)", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Inventory Adjmt. Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Direct Cost Applied Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Overhead Applied Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Purchase Variance Account", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Validate("Invt. Accrual Acc. (Interim)", LibraryERM.CreateGLAccountNo());
        GeneralPostingSetup.Modify(true);
    end;

    local procedure CreateInventoryPostingGroup(InvPostGroupCode: Code[20])
    var
        InventoryPostingGroup: Record "Inventory Posting Group";
    begin
        if not InventoryPostingGroup.Get(InvPostGroupCode) then begin
            InventoryPostingGroup.Init();
            InventoryPostingGroup.Validate(Code, InvPostGroupCode);
            InventoryPostingGroup.Insert(true);
        end;
    end;

    local procedure CreateGenBusPostingGroup(GenBusPostGroupCode: Code[20])
    var
        GenBusPostingGroup: Record "Gen. Business Posting Group";
    begin
        if not GenBusPostingGroup.Get(GenBusPostGroupCode) then begin
            GenBusPostingGroup.Init();
            GenBusPostingGroup.Validate(Code, GenBusPostGroupCode);
            GenBusPostingGroup.Insert(true);
        end;
    end;

    local procedure CreateInventoryPostingGLAccounts()
    begin
        // GL accounts used by Inventory Posting Setup records created for the 'FERTIG' group (see InventoryScenario.CreateInvtPostingSetup callers).
        CreateGLAccount('1101');
        CreateGLAccount('1102');
        CreateGLAccount('1085');
        CreateGLAccount('5021');
        CreateGLAccount('5032');
        CreateGLAccount('5033');
        CreateGLAccount('5034');
        CreateGLAccount('5035');
        CreateGLAccount('5036');
    end;

    local procedure CreateGLAccount(AccountNo: Code[20])
    var
        GLAccount: Record "G/L Account";
    begin
        if not GLAccount.Get(AccountNo) then begin
            GLAccount.Init();
            GLAccount.Validate("No.", AccountNo);
            GLAccount.Insert(true);
        end;
    end;
}
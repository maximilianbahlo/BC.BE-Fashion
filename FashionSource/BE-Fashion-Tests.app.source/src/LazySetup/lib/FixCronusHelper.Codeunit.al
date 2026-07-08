namespace BeTerna.Fashion.Test.LazySetup;

using Microsoft.Finance.GeneralLedger.Account;
using Microsoft.Inventory.Posting;

codeunit 92079 FixCronusHelper
{
    Access = Internal;


    trigger OnRun()
    begin
        // CreateMissingGenPostingSetup();
        CreateInventoryPostingGroupFertig();
        CreateInventoryPostingGLAccounts();
    end;

    local procedure CreateInventoryPostingGroupFertig()
    var
        InventoryPostingGroup: Record "Inventory Posting Group";
    begin
        if not InventoryPostingGroup.Get('FERTIG') then begin
            InventoryPostingGroup.Init();
            InventoryPostingGroup.Validate(Code, 'FERTIG');
            InventoryPostingGroup.Insert(true);
        end;
    end;

    local procedure CreateInventoryPostingGLAccounts()
    begin
        // GL accounts used by Inventory Posting Setup records created for the 'FERTIG' group (see InventoryScenario.CreateInvtPostingSetup callers).
        CreateGLAccount('1101');
        CreateGLAccount('1102');
        CreateGLAccount('1085');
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
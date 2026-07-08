namespace BeTerna.Fashion.Test.LazySetup;

using Microsoft.Finance.GeneralLedger.Account;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Inventory.Item;

codeunit 92079 FixCronusHelper
{
    Access = Internal;


    trigger OnRun()
    var
        FertigPostingGroupLbl: Label 'FERTIG', Locked = true;
    begin
        // CreateMissingGenPostingSetup();
        CreateInventoryPostingGroup(FertigPostingGroupLbl);
        CreateGenBusPostingGroup(FertigPostingGroupLbl);
        CreateInventoryPostingGLAccounts();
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
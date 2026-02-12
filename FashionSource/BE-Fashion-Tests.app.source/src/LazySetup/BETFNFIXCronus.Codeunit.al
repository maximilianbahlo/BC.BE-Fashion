namespace BeTerna.Fashion.Test.LazySetup;

using Microsoft.Finance.GeneralLedger.Account;
codeunit 92079 "BET FN FIX Cronus"
{
    Access = Internal;


    trigger OnRun()
    begin
        // CreateMissingGenPostingSetup();
        CreateGLAccount1085()
    end;

    local procedure CreateGLAccount1085()
    var
        GLAccount: Record "G/L Account";
    begin
        if not GLAccount.Get('1085') then begin
            GLAccount."No." := '1085';
            GLAccount.Insert();
        end;
    end;
}
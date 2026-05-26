namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.AuditCodes;
codeunit 5240902 "Create Return Reason"
{
    Access = Internal;
    Permissions = tabledata "Return Reason" = ri;

    var
        ReturnReasonGlobal: Record "Return Reason";
        IncorrectLbl: Label 'INCORRECT';
        MisdeliveryLbl: Label 'Misdelivery';

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateMissdeliveryReason();
    end;

    procedure CreateMissdeliveryReason(): Code[10]
    begin
        Clear(ReturnReasonGlobal);
        CreateReturnReason(ReturnReasonGlobal, IncorrectLbl, MisdeliveryLbl);
        exit(ReturnReasonGlobal.Code);
    end;

    local procedure CreateReturnReason(var ReturnReason: Record "Return Reason"; ReturnReasonCode: Code[10]; Description: Text[100])
    begin
        if not ReturnReason.Get(ReturnReasonCode) then begin
            ReturnReason.Init();
            ReturnReason.Validate(Code, ReturnReasonCode);
            ReturnReason.Validate(Description, Description);
            ReturnReason.Insert(true);
        end;
    end;
}
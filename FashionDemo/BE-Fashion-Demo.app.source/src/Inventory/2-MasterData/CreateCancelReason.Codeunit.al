namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;

codeunit 5594410 "Create Cancel Reason"
{
    Access = Internal;
    Permissions = tabledata "BET FN Cancel Reason" = ri;

    var
        BETFNCancelReasonGlobal: Record "BET FN Cancel Reason";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateNotAvailableCancelReason();
    end;

    procedure CreateNotAvailableCancelReason(): Code[10]
    begin
        Clear(BETFNCancelReasonGlobal);
        CreateCancelReason(BETFNCancelReasonGlobal, LabelMgmt.GetNLTok(), LabelMgmt.GetNotAvailableLbl());
        exit(BETFNCancelReasonGlobal.Code);
    end;

    local procedure CreateCancelReason(var BETFNCancelReason: Record "BET FN Cancel Reason"; CancelReasonCode: Code[10]; Description: Text[50])
    begin
        if not BETFNCancelReason.Get(CancelReasonCode) then begin
            BETFNCancelReason.Init();
            BETFNCancelReason.Validate(Code, CancelReasonCode);
            BETFNCancelReason.Validate(Description, Description);
            BETFNCancelReason.Insert(false);
        end;
    end;
}
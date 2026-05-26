#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594405 "BET FD Create Return Reason"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateReturnReasons();
    end;

    /// <summary>
    /// Creates Return Reason
    /// </summary>
    /// <param name="ReturnReason"></param>
    /// <param name="ReturnReasonCode"></param>
    /// <param name="Description"></param>
    local procedure CreateReturnReason(var ReturnReason: Record "Return Reason"; ReturnReasonCode: Code[10]; Description: Text[100])
    begin
        if not ReturnReason.Get(ReturnReasonCode) then begin
            ReturnReason.Init();
            ReturnReason.Code := ReturnReasonCode;
            ReturnReason.Description := Description;
            ReturnReason.Insert(true);
        end;
    end;

    /// <summary>
    /// Creates Return Reasons
    /// </summary>
    local procedure CreateReturnReasons()
    var
        ReturnReason: Record "Return Reason";
    begin
        Clear(ReturnReason);
        CreateReturnReason(ReturnReason, 'INCORRECT', 'Misdelivery');
    end;
}
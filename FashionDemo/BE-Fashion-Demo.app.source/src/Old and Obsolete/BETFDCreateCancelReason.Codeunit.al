#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247

codeunit 5594443 "BET FD Create Cancel Reason"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateCancelReasons();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo cancel reasons
    /// </summary>
    /// <param name="BETFNCancelReason"></param>
    /// <param name="CancelReasonCode"></param>
    /// <param name="Description"></param>
    local procedure CreateCancelReason(var BETFNCancelReason: Record "BET FN Cancel Reason"; CancelReasonCode: Code[10]; Description: Text[50])
    begin
        BETFNCancelReason.Init();
        BETFNCancelReason.Code := CancelReasonCode;
        BETFNCancelReason.Description := Description;
        // BETFNCancelReason.Insert();
    end;

    /// <summary>
    /// Creates fashion cancel reasons
    /// </summary>
    local procedure CreateCancelReasons()
    var
        BETFNCancelReason: Record "BET FN Cancel Reason";
    begin
        Clear(BETFNCancelReason);
        CreateCancelReason(BETFNCancelReason, 'NL', 'Not available');
    end;
}
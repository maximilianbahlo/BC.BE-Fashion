codeunit 50505 "BET FN Create Cancel Reason"
{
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
        BETFNCancelReason.Insert();
    end;

    /// <summary>
    /// Creates fashion cancel reasons
    /// </summary>
    local procedure CreateCancelReasons()
    var
        CancelReason: Record "BET FN Cancel Reason";
    begin
        Clear(CancelReason);
        CreateCancelReason(CancelReason, 'NL', 'Nicht lieferbar');
    end;
}
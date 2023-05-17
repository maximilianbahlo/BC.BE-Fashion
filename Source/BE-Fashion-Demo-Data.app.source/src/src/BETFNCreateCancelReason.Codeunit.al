codeunit 50505 "BET FN Create Cancel Reason"
{
    trigger OnRun()
    begin
        CreateCancelReasons();
    end;

    /// <summary>
    /// creates BE-Fashion Demo cancel reasons
    /// </summary>
    local procedure CreateCancelReason(var BETFNCancelReason: Record "BET FN Cancel Reason"; CancelReasonCode: Code[10]; Description: Text[50])
    begin
        BETFNCancelReason.Init();
        BETFNCancelReason.Code := CancelReasonCode;
        BETFNCancelReason.Description := Description;
        BETFNCancelReason.Insert();
    end;

    /// <summary>
    /// Create cancel reasons
    /// </summary>
    local procedure CreateCancelReasons()
    var
        CancelReason: Record "BET FN Cancel Reason";
    begin
        Clear(CancelReason);
        CreateCancelReason(CancelReason, 'NL', 'Nicht lieferbar');
    end;
}
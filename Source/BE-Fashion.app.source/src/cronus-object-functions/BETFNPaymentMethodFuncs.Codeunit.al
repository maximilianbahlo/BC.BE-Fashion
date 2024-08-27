/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232549 "BET FN Payment Method Funcs"
{


    /// <summary>
    /// CheckIfDeletionIsAllowed.
    /// </summary>
    /// <param name="PaymentMethod_PT">VAR Record "Payment Method".</param>
    /// <param name="RunTrigger_P">Boolean.</param>
    procedure CheckIfDeletionIsAllowed(var PaymentMethod_PT: Record "Payment Method"; RunTrigger_P: Boolean)
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 14.08.2019
        // Übernommen aus TAB289 - OnDelete().
        // Fashion BEDAV THK 10.02.16
        RecRefToCheck_LTR.GetTable(PaymentMethod_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}


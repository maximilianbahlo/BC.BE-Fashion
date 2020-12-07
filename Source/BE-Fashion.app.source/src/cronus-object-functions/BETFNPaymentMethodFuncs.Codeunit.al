/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232549 "BET FN Payment Method Funcs"
{
    // beterna KWE 14.08.2019 - angelegt

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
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


/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232543 "Payment Terms Functions"
{
    // beterna KWE 06.08.2019 - angelegt

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckDelete(PaymentTerms_PT: Record "Payment Terms")
    var
        FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB3 OnDelete()
        // BEDAV THK 10.02.16
        RecRefToCheck_LTR.GetTable(PaymentTerms_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}


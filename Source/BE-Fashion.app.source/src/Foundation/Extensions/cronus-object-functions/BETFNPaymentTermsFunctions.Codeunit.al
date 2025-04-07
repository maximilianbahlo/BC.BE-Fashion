/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232543 "BET FN Payment Terms Functions"
{
    Access = Public;

    /// <summary>
    /// CheckDelete.
    /// </summary>
    /// <param name="PaymentTerms_PT">Record "Payment Terms".</param>
    procedure CheckDelete(PaymentTerms_PT: Record "Payment Terms")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // Übernommen aus TAB3 OnDelete()
        RecRefToCheck_LTR.GetTable(PaymentTerms_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}


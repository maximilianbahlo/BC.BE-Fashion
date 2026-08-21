/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232574 "BET FN Bin Functions"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37876 Pending removal - Not useful anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;

    /// <summary>
    /// OnBeforeValidateCode_FN.
    /// </summary>
    /// <param name="Bin_PT">VAR Record Bin.</param>
    /// <param name="xBin_PT">VAR Record Bin.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    [Obsolete('#37876 Pending removal - Not useful anymore (will be removed in 30.4)', '28.4')]
    procedure OnBeforeValidateCode_FN(var Bin_PT: Record Bin; var xBin_PT: Record Bin; CurrFieldNo_P: Integer)
    begin
    end;
}


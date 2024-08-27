/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232574 "BET FN Bin Functions"
{


    /// <summary>
    /// OnBeforeValidateCode_FN.
    /// </summary>
    /// <param name="Bin_PT">VAR Record Bin.</param>
    /// <param name="xBin_PT">VAR Record Bin.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateCode_FN(var Bin_PT: Record Bin; var xBin_PT: Record Bin; CurrFieldNo_P: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7354 "Bin" Code - OnValidate().

        // Fashion WHS...
        WHSGoodDataMgt_LC.CreateBinDescription(Bin_PT);
        // ...Fashion WHS
    end;
}


/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138711 "BET FN Currency Functions"
{
    Access = Public;
    Permissions = tabledata "Currency" = r,
                      tabledata "General Ledger Setup" = r;

    /// <summary>
    /// CheckCurrency_FN.
    /// </summary>
    /// <param name="Currency_PT">Record Currency.</param>
    procedure CheckCurrency_FN(Currency_PT: Record Currency)
    var
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        IsCompanyCurrencyErr: Label '%1 is company currency.', Comment = '%1';
    begin
        // Übernommen aus TAB4
        if GeneralLedgerSetup_LT.Get() then
            if GeneralLedgerSetup_LT."LCY Code" <> '' then
                if GeneralLedgerSetup_LT."LCY Code" = Currency_PT.Code then
                    Error(IsCompanyCurrencyErr, Currency_PT.Code);
    end;

    /// <summary>
    /// ValidateISOCode_FN.
    /// </summary>
    /// <param name="Currency_PT">VAR Record Currency.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure ValidateISOCode_FN(var Currency_PT: Record Currency; CurrFieldNo: Integer)
    var
        Currency_LT: Record Currency;
        AlreadyInUseForErr: Label '%1 %2 is already in use for %3 %4.', Comment = '%1 %2 %3 %4';
    begin
        // Übernommen aus TAB4 ISO Code - OnValidate()
        if Currency_PT."ISO Code" <> '' then begin
            Currency_LT.Reset();
            Currency_LT.SetFilter(Code, '<>%1', Currency_PT.Code);
            Currency_LT.SetRange("ISO Code", Currency_PT."ISO Code");
            if Currency_LT.FindFirst() then
                Error(AlreadyInUseForErr, Currency_PT.FieldCaption(Currency_PT."ISO Code"), Currency_PT."ISO Code", Currency_PT.TableCaption(), Currency_LT.Code);
        end;
    end;
}


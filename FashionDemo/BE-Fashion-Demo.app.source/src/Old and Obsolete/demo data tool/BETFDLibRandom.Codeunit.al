#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247

/// <summary>
/// Codeunit BET FD Lib. Random (ID 5594411).
/// </summary>
codeunit 5594411 "BET FD Lib. Random"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    // Pseudo random number generator.

    SingleInstance = true;


    var
        Seed: Integer;

    /// <summary>
    /// RandDec.
    /// </summary>
    /// <param name="Range">Integer.</param>
    /// <param name="Decimals">Integer.</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure RandDec(Range: Integer; Decimals: Integer): Decimal
    begin
        exit(RandInt(Range * Power(10, Decimals)) / Power(10, Decimals));
    end;

    /// <summary>
    /// RandDecInRange.
    /// </summary>
    /// <param name="Min">Integer.</param>
    /// <param name="Max">Integer.</param>
    /// <param name="Decimals">Integer.</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure RandDecInRange("Min": Integer; "Max": Integer; Decimals: Integer): Decimal
    begin
        // Returns a pseudo random decimal in the interval (Min,Max]
        exit(Min + RandDec(Max - Min, Decimals));
    end;

    /// <summary>
    /// RandDecInDecimalRange.
    /// </summary>
    /// <param name="Min">Decimal.</param>
    /// <param name="Max">Decimal.</param>
    /// <param name="Precision">Integer.</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure RandDecInDecimalRange("Min": Decimal; "Max": Decimal; Precision: Integer): Decimal
    var
        Max2: Integer;
        Min2: Integer;
        Pow: Integer;
    begin
        Pow := Power(10, Precision);
        Min2 := Round(Min * Pow, 1, '>');
        Max2 := Round(Max * Pow, 1, '<');
        exit(RandIntInRange(Min2, Max2) / Pow);
    end;

    /// <summary>
    /// RandInt.
    /// </summary>
    /// <param name="Range">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure RandInt(Range: Integer): Integer
    begin
        // Returns a pseudo random integer in the interval [1,Range]
        if Range < 1 then
            exit(1);
        exit(1 + Round(Uniform() * (Range - 1), 1));
    end;

    /// <summary>
    /// RandIntInRange.
    /// </summary>
    /// <param name="Min">Integer.</param>
    /// <param name="Max">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure RandIntInRange("Min": Integer; "Max": Integer): Integer
    begin
        exit(Min - 1 + RandInt(Max - Min + 1));
    end;

    /// <summary>
    /// RandDate.
    /// </summary>
    /// <param name="Delta">Integer.</param>
    /// <returns>Return value of type Date.</returns>
    procedure RandDate(Delta: Integer): Date
    begin
        if Delta = 0 then
            exit(WorkDate());
#pragma warning disable AA0217
        exit(CalcDate(StrSubstNo('<%1D>', Delta / Abs(Delta) * RandInt(Abs(Delta))), WorkDate()));
#pragma warning restore AA0217
    end;

    /// <summary>
    /// RandDateFrom.
    /// </summary>
    /// <param name="FromDate">Date.</param>
    /// <param name="Range">Integer.</param>
    /// <returns>Return value of type Date.</returns>
    procedure RandDateFrom(FromDate: Date; Range: Integer): Date
    begin
        if Range = 0 then
            exit(FromDate);
#pragma warning disable AA0217
        exit(CalcDate(StrSubstNo('<%1D>', Range / Abs(Range) * RandInt(Range)), FromDate));
#pragma warning restore AA0217
    end;

    /// <summary>
    /// RandDateFromInRange.
    /// </summary>
    /// <param name="FromDate">Date.</param>
    /// <param name="FromRange">Integer.</param>
    /// <param name="ToRange">Integer.</param>
    /// <returns>Return value of type Date.</returns>
    procedure RandDateFromInRange(FromDate: Date; FromRange: Integer; ToRange: Integer): Date
    begin
        if FromRange >= ToRange then
            exit(FromDate);
#pragma warning disable AA0217
        exit(CalcDate(StrSubstNo('<+%1D>', RandIntInRange(FromRange, ToRange)), FromDate));
#pragma warning restore AA0217
    end;

    /// <summary>
    /// RandPrecision.
    /// </summary>
    /// <returns>Return value of type Decimal.</returns>
    procedure RandPrecision(): Decimal
    begin
        exit(1 / Power(10, RandInt(5)));
    end;

    /// <summary>
    /// RandText.
    /// </summary>
    /// <param name="Length">Integer.</param>
    /// <returns>Return value of type Text.</returns>
    procedure RandText(Length: Integer): Text
    var
        GuidTxt: Text;
    begin
        while StrLen(GuidTxt) < Length do
            GuidTxt += LowerCase(DelChr(Format(CreateGuid()), '=', '{}-'));
        exit(CopyStr(GuidTxt, 1, Length));
    end;

    /// <summary>
    /// Init.
    /// </summary>
    /// <returns>Return value of type Integer.</returns>
    procedure Init(): Integer
    begin
        // Updates the seed from the current Time()
        exit(SetSeed(Time() - 000000T));
    end;

    /// <summary>
    /// SetSeed.
    /// </summary>
    /// <param name="Val">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure SetSeed(Val: Integer): Integer
    begin
        // Set the random seed to reproduce pseudo random sequence
        Seed := Val;
        Seed := Seed mod 10000;  // Overflow protection
        exit(Seed);
    end;

    local procedure UpdateSeed()
    begin
        // Generates a new seed value and
        Seed := Seed + 3;
        Seed := Seed * 3;
        Seed := Seed * Seed;
        Seed := Seed mod 10000;  // Overflow protection
    end;

    local procedure Uniform(): Decimal
    begin
        // Generates a pseudo random uniform number
        UpdateSeed();

        exit((Seed mod 137) / 137);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CAL Test Runner Publisher", OnSetSeed, '', false, false)]
    local procedure OnSetSeedHandler(NewSeed: Integer)
    begin
        SetSeed(NewSeed);
    end;
}


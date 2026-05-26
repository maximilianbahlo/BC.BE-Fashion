#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
/// <summary>
/// Codeunit BET FD Lib. Utility (ID 5594412).
/// </summary>
codeunit 5594412 "BET FD Lib. Utility"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';

    var
        KeyNotFoundErr: Label 'Field "%1" must be part of the primary key in the Table "%2".', Comment = '%1: field, %2: table';

    // Dependencies of BETFNLibERM.Codeunit.al

    /// <summary>
    /// GenerateRandomCode.
    /// </summary>
    /// <param name="FieldNo">Integer.</param>
    /// <param name="TableNo">Integer.</param>
    /// <returns>Return value of type Code[10].</returns>
    procedure GenerateRandomCode(FieldNo: Integer; TableNo: Integer): Code[10]
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        // Create a random and unique code for the any code field.
        RecRef.Open(TableNo, true, CompanyName());
        Clear(FieldRef);
        FieldRef := RecRef.Field(FieldNo);

        repeat
            if FieldRef.Length() < 10 then
                FieldRef.SetRange(CopyStr(GenerateGUID(), 10 - FieldRef.Length() + 1)) // Cut characters on the left side.
            else
                FieldRef.SetRange(GenerateGUID());
        until RecRef.IsEmpty();

        exit(CopyStr(FieldRef.GetFilter(), 1, 10))
    end;

    /// <summary>
    /// GenerateGUID.
    /// </summary>
    /// <returns>Return value of type Code[10].</returns>
    procedure GenerateGUID(): Code[10]
    var
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
        NoSeries_LC: Codeunit "No. Series";
    begin
        if not NoSeries.Get('GUID') then begin
            NoSeries.Init();
            NoSeries.Validate(Code, 'GUID');
            NoSeries.Validate("Default Nos.", true);
            NoSeries.Validate("Manual Nos.", true);
            // NoSeries.Insert(true);

            CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, '', '');
        end;

        exit(CopyStr(NoSeries_LC.GetNextNo(NoSeries.Code, WorkDate(), true), 1, 10));
    end;

    /// <summary>
    /// GetEmptyGuid.
    /// </summary>
    /// <returns>Return value of type Guid.</returns>
    procedure GetEmptyGuid(): Guid
    var
        EmptyGuid: Guid;
    begin
        exit(EmptyGuid);
    end;

    /// <summary>
    /// CreateNoSeriesLine.
    /// </summary>
    /// <param name="NoSeriesLine">VAR Record "No. Series Line".</param>
    /// <param name="SeriesCode">Code[20].</param>
    /// <param name="StartingNo">Code[20].</param>
    /// <param name="EndingNo">Code[20].</param>
    procedure CreateNoSeriesLine(var NoSeriesLine: Record "No. Series Line"; SeriesCode: Code[20]; StartingNo: Code[20]; EndingNo: Code[20])
    var
        RecRef: RecordRef;
    begin
        NoSeriesLine.Init();
        NoSeriesLine.Validate("Series Code", SeriesCode);
        RecRef.GetTable(NoSeriesLine);
        NoSeriesLine.Validate("Line No.", GetNewLineNo(RecRef, NoSeriesLine.FieldNo("Line No.")));

        if StartingNo = '' then
            NoSeriesLine.Validate("Starting No.", PadStr(InsStr(SeriesCode, '00000000', 3), 10))
        else
            NoSeriesLine.Validate("Starting No.", StartingNo);

        if EndingNo = '' then
            NoSeriesLine.Validate("Ending No.", PadStr(InsStr(SeriesCode, '99999999', 3), 10))
        else
            NoSeriesLine.Validate("Ending No.", EndingNo);

        // NoSeriesLine.Insert(true)
    end;

    /// <summary>
    /// GetNewLineNo.
    /// </summary>
    /// <param name="RecRef">RecordRef.</param>
    /// <param name="FieldNo">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure GetNewLineNo(RecRef: RecordRef; FieldNo: Integer): Integer
    var
        RecRef2: RecordRef;
        FieldRef: FieldRef;
        FieldRef2: FieldRef;
        LineNumberFound: Boolean;
        FieldCount: Integer;
        KeyRef: KeyRef;
    begin
        // Find the value of Line No. for a new line in the Record passed as Record Ref.
        // 1. It is assumed that the field passed is part of the primary key.
        // 2. It is assumed that all the primary key fields except Line No. field are already validated on the record.
        RecRef2.Open(RecRef.Number(), false, CompanyName());
        KeyRef := RecRef.KeyIndex(1);  // The Primary Key always has index as 1.
        for FieldCount := 1 to KeyRef.FieldCount() do begin
            FieldRef := KeyRef.FieldIndex(FieldCount);
            if FieldRef.Number() <> FieldNo then begin
                FieldRef2 := RecRef2.Field(FieldRef.Number());
                FieldRef2.SetRange(FieldRef.Value());  // Set filter on fields other than Line No with value as filled in on RecRef.
            end else
                LineNumberFound := true;
        end;
        if not LineNumberFound then begin
            FieldRef := RecRef2.Field(FieldNo);
            Error(KeyNotFoundErr, FieldRef.Name(), RecRef2.Name());
        end;

        if RecRef2.FindLast() then begin
            FieldRef := RecRef2.Field(FieldNo);
            FieldCount := FieldRef.Value();
        end else
            FieldCount := 0;
        exit(FieldCount + 10000);  // Add 10000 to the last Line No.
    end;

    /// <summary>
    /// GetFieldLength.
    /// </summary>
    /// <param name="TableNo">Integer.</param>
    /// <param name="FieldNo">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure GetFieldLength(TableNo: Integer; FieldNo: Integer): Integer
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        RecRef.Open(TableNo);
        FieldRef := RecRef.Field(FieldNo);
        exit(FieldRef.Length());
    end;

    // Dependencies of BETFNLibInventory.Codeunit.al

    /// <summary>
    /// GetGlobalNoSeriesCode.
    /// </summary>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetGlobalNoSeriesCode(): Code[20]
    var
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
    begin
        // Init, get the global no series
        if not NoSeries.Get('GLOBAL') then begin
            NoSeries.Init();
            NoSeries.Validate(Code, 'GLOBAL');
            NoSeries.Validate("Default Nos.", true);
            NoSeries.Validate("Manual Nos.", true);
            // NoSeries.Insert(true);
            CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, '', '');
        end;

        exit(NoSeries.Code)
    end;


}
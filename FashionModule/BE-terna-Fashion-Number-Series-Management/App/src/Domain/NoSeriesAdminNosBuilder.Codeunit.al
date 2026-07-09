namespace BeTerna.Fashion.NoSeriesManagement;

codeunit 5594895 "No Series Admin Nos Builder"
{
    Access = Internal;

    /// <summary>
    /// Calculates and sets starting, ending, and warning numbers based on the configured prefix sequence.
    /// </summary>
    /// <param name="NoSeriesAdministration">No. series administration record to update.</param>
    internal procedure SetNoSeriesNos(var NoSeriesAdministration: Record "No. Series Administration")
    var
        NoSeriesPrefix: Text;
        StartingNo: Text;
        EndingNo: Text;
        WarningNo: Text;
    begin
        if NoSeriesAdministration."No. Series No. Length" = 0 then
            exit;

        NoSeriesPrefix := this.GetNoSeriesPrefix(NoSeriesAdministration);

        if NoSeriesAdministration."No. Series No. Length" > MaxStrLen(NoSeriesAdministration."Starting No.") - StrLen(NoSeriesPrefix) then
            NoSeriesAdministration.Validate("No. Series No. Length", MaxStrLen(NoSeriesAdministration."Starting No.") - StrLen(NoSeriesPrefix));

        StartingNo := PadStr(StartingNo, NoSeriesAdministration."No. Series No. Length" - 1, '0') + '1';
        EndingNo := PadStr(EndingNo, NoSeriesAdministration."No. Series No. Length", '9');
        if NoSeriesAdministration."No. Series No. Length" < 2 then
            WarningNo := EndingNo
        else
            WarningNo := PadStr('', NoSeriesAdministration."No. Series No. Length" - 2, '9') + '50';

        NoSeriesAdministration.Validate("Starting No.", CopyStr(NoSeriesPrefix + StartingNo, 1, MaxStrLen(NoSeriesAdministration."Starting No.")));
        NoSeriesAdministration.Validate("Ending No.", CopyStr(NoSeriesPrefix + EndingNo, 1, MaxStrLen(NoSeriesAdministration."Ending No.")));
        NoSeriesAdministration.Validate("Warning No.", CopyStr(NoSeriesPrefix + WarningNo, 1, MaxStrLen(NoSeriesAdministration."Warning No.")));
    end;

    local procedure GetNoSeriesPrefix(var NoSeriesAdministration: Record "No. Series Administration"): Text
    var
        PrefixOrderBySequenceIndex: array[6] of Text[3];
        SequenceIndex: Integer;
    begin
        SequenceIndex := NoSeriesAdministration."No. Series Prefix Sequence".AsInteger();
        if SequenceIndex = 0 then
            exit('');

        this.SetPrefixOrders(PrefixOrderBySequenceIndex);
        if (SequenceIndex < 1) or (SequenceIndex > ArrayLen(PrefixOrderBySequenceIndex)) then begin
            NoSeriesAdminEventBridge.OnSetNoSeriesNos_OnCaseElse(NoSeriesAdministration);
            exit('');
        end;

        exit(this.BuildNoSeriesPrefix(NoSeriesAdministration, PrefixOrderBySequenceIndex[SequenceIndex]));
    end;

    local procedure SetPrefixOrders(var PrefixOrderBySequenceIndex: array[6] of Text[3])
    begin
        PrefixOrderBySequenceIndex[1] := 'PCY';
        PrefixOrderBySequenceIndex[2] := 'PYC';
        PrefixOrderBySequenceIndex[3] := 'CPY';
        PrefixOrderBySequenceIndex[4] := 'CYP';
        PrefixOrderBySequenceIndex[5] := 'YPC';
        PrefixOrderBySequenceIndex[6] := 'YCP';
    end;

    local procedure BuildNoSeriesPrefix(NoSeriesAdministration: Record "No. Series Administration"; PrefixOrder: Text[3]): Text
    var
        PrefixPart: Text[1];
        NoSeriesPrefix: Text;
        Position: Integer;
    begin
        for Position := 1 to StrLen(PrefixOrder) do begin
            PrefixPart := CopyStr(PrefixOrder, Position, 1);
            NoSeriesPrefix += this.GetPrefixPartValue(NoSeriesAdministration, PrefixPart);
        end;

        exit(NoSeriesPrefix);
    end;

    local procedure GetPrefixPartValue(NoSeriesAdministration: Record "No. Series Administration"; PrefixPart: Text[1]): Text
    begin
        case PrefixPart of
            'P':
                exit(NoSeriesAdministration."No. Series Prefix");
            'C':
                exit(NoSeriesAdministration."No. Series Company Sign");
            'Y':
                exit(NoSeriesAdministration."No. Series Year Sign");
        end;
    end;

    var
        NoSeriesAdminEventBridge: Codeunit "No Series Admin Event Bridge";
}
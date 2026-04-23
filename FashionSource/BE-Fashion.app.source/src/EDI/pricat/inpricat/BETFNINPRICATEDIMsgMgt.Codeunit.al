codeunit 5079333 "BET FN IN PRICAT EDI Msg. Mgt." implements "BET FN IN EDI Message"
{
    Access = Public;
    Permissions = tabledata "BET FN IN PRICAT Header" = rd,
                      tabledata "BET FN IN PRICAT Line" = r;

    procedure Import(FileName: Text; HideDialog: Boolean)
    var
        BETFNINPRICATMgt: Codeunit "BET FN IN PRICAT Mgt";
    begin
        BETFNINPRICATMgt.SetHideDialog(HideDialog);
        BETFNINPRICATMgt.ImportFromFile2(CopyStr(FileName, 1, 2048));
    end;

    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)
    var
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNINPRICATMgt: Codeunit "BET FN IN PRICAT Mgt";
    begin
        RecordVariant2INPRICATHeader(RecordVariant, BETFNINPRICATHeader);

        BETFNINPRICATMgt.SetHideDialog(HideDialog);
        BETFNINPRICATMgt.BatchCheckInPricat(BETFNINPRICATHeader);
    end;

    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    var
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNINPRICATMgt: Codeunit "BET FN IN PRICAT Mgt";
    begin
        RecordVariant2INPRICATHeader(RecordVariant, BETFNINPRICATHeader);

        BETFNINPRICATMgt.SetHideDialog(HideDialog);
        BETFNINPRICATMgt.ProcessBatchInPricat(BETFNINPRICATHeader, IgnoreErrorLines, AutomaticFileImport);
    end;

    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
    var
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        RecordRef: RecordRef;
        WasArchived: Boolean;
        RecordVariantIsNotINPRICATHeaderErr: Label 'The given RecordVariant is not a valid IN PRICAT Header or IN PRICAT Line record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotINPRICATHeaderErr);

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"BET FN IN PRICAT Header":
                begin
                    RecordRef.SetTable(BETFNINPRICATHeader);
                    WasArchived := CheckAndArchiveINPRICATHeaders(BETFNINPRICATHeader);
                    RecordVariant := BETFNINPRICATHeader;   // return the first record that cannot be archived (if any)
                    exit(WasArchived);
                end;

            Database::"BET FN IN PRICAT Line":
                RecordRef.DeleteAll(true);

            else
                Error(RecordVariantIsNotINPRICATHeaderErr);
        end;

        exit(true);
    end;

    local procedure CheckAndArchiveINPRICATHeaders(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header"): Boolean
    var
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
    begin
        if not BETFNINPRICATHeader.FindSet(true) then
            exit(true); // no problem if there are no records at all to archive

        repeat
            BETFNINPRICATHeader.TestField("No.");

            BETFNINPRICATLine.Reset();
            BETFNINPRICATLine.SetRange("Document No.", BETFNINPRICATHeader."No.");

            if not BETFNINPRICATLine.IsEmpty() then
                exit(false);
        until BETFNINPRICATHeader.Next() = 0;

        BETFNINPRICATHeader.DeleteAll(true);
        exit(true);
    end;

    local procedure RecordVariant2INPRICATHeader(var RecordVariant: Variant; var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotINPRICATHeaderErr: Label 'The given RecordVariant is not a valid IN PRICAT Header record.';
    begin
        Clear(BETFNINPRICATHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotINPRICATHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN IN PRICAT Header" then
            Error(RecordVariantIsNotINPRICATHeaderErr);

        RecordRef.SetTable(BETFNINPRICATHeader);
    end;
}
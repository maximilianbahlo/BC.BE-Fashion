codeunit 5079365 "BET FN IN SLSRPT EDI Msg. Mgt." implements "BET FN IN EDI Message"
{
    Access = Public;
    Permissions = tabledata "BET FN IN SLSRPT Header" = r;

    procedure Import(FileName: Text; HideDialog: Boolean)
    var
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
    begin
        BETFNINSLSRPTMgt.SetHideDialog(HideDialog);
        BETFNINSLSRPTMgt.ImportFromFile2(CopyStr(FileName, 1, 2048));
    end;

    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)
    var
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
    begin
        RecordVariant2SLSRPTHeader(RecordVariant, BETFNINSLSRPTHeader);

        BETFNINSLSRPTMgt.SetHideDialog(HideDialog);
        BETFNINSLSRPTMgt.BatchCheckINSLSRPT(BETFNINSLSRPTHeader);
    end;

    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    var
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
    begin
        RecordVariant2SLSRPTHeader(RecordVariant, BETFNINSLSRPTHeader);

        BETFNINSLSRPTMgt.SetHideDialog(HideDialog);
        BETFNINSLSRPTMgt.BatchProcessInSLSRPT(BETFNINSLSRPTHeader, AutomaticFileImport);
    end;

    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
    var
        RecordRef: RecordRef;
        RecordVariantIsNotINSLSRPTHeaderErr: Label 'The given RecordVariant is not a valid IN SLSRPT Header record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotINSLSRPTHeaderErr);

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"BET FN IN SLSRPT Header":
                RecordRef.DeleteAll(true);

            else
                Error(RecordVariantIsNotINSLSRPTHeaderErr);
        end;

        exit(true);
    end;

    local procedure RecordVariant2SLSRPTHeader(var RecordVariant: Variant; var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotSLSRPTHeaderErr: Label 'The given RecordVariant is not a valid IN SLSRPT Header record.';
    begin
        Clear(BETFNINSLSRPTHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotSLSRPTHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN IN SLSRPT Header" then
            Error(RecordVariantIsNotSLSRPTHeaderErr);

        RecordRef.SetTable(BETFNINSLSRPTHeader);
    end;
}
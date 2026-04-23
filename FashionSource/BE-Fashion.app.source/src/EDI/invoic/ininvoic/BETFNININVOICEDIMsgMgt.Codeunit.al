codeunit 5079363 "BET FN IN INVOIC EDI Msg. Mgt." implements "BET FN IN EDI Message"
{
    Permissions = tabledata "BET FN IN INVOIC Header" = r;
    Access = Public;

    procedure Import(FileName: Text; HideDialog: Boolean)
    var
        BETFNININVOICMgt: Codeunit "BET FN IN INVOIC Mgt";
    begin
        BETFNININVOICMgt.SetHideDialog(HideDialog);
        BETFNININVOICMgt.ImportFromFile2(CopyStr(FileName, 1, 2048));
    end;

    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)
    var
        BETFNININVOICHeader: Record "BET FN IN INVOIC Header";
        BETFNININVOICMgt: Codeunit "BET FN IN INVOIC Mgt";
    begin
        RecordVariant2INVOICHeader(RecordVariant, BETFNININVOICHeader);

        BETFNININVOICMgt.SetHideDialog(HideDialog);
        BETFNININVOICMgt.BatchCheckININVOIC(BETFNININVOICHeader);
    end;

    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    var
        BETFNININVOICHeader: Record "BET FN IN INVOIC Header";
        BETFNININVOICMgt: Codeunit "BET FN IN INVOIC Mgt";
    begin
        RecordVariant2INVOICHeader(RecordVariant, BETFNININVOICHeader);

        BETFNININVOICMgt.SetHideDialog(HideDialog);
        BETFNININVOICMgt.BatchProcessInINVOIC(BETFNININVOICHeader, AutomaticFileImport);
    end;

    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
    var
        RecordRef: RecordRef;
        RecordVariantIsNotININVOICHeaderErr: Label 'The given RecordVariant is not a valid IN INVOIC Header record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotININVOICHeaderErr);

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"BET FN IN INVOIC Header":
                RecordRef.DeleteAll(true);

            else
                Error(RecordVariantIsNotININVOICHeaderErr);
        end;

        exit(true);
    end;

    local procedure RecordVariant2INVOICHeader(var RecordVariant: Variant; var BETFNININVOICHeader: Record "BET FN IN INVOIC Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotINVOICHeaderErr: Label 'The given RecordVariant is not a valid IN INVOIC Header record.';
    begin
        Clear(BETFNININVOICHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotINVOICHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN IN INVOIC Header" then
            Error(RecordVariantIsNotINVOICHeaderErr);

        RecordRef.SetTable(BETFNININVOICHeader);
    end;
}
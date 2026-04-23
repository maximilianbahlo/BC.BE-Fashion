codeunit 5079364 "BET FN IN INVRPT EDI Msg. Mgt." implements "BET FN IN EDI Message"
{
    Access = Public;
    Permissions = tabledata "BET FN IN INVRPT Header" = r;

    procedure Import(FileName: Text; HideDialog: Boolean)
    var
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        BETFNININVRPTMgt.SetHideDialog(HideDialog);
        BETFNININVRPTMgt.ImportFromFile2(CopyStr(FileName, 1, 2048));
    end;

    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)
    var
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        RecordVariant2INVRPTHeader(RecordVariant, BETFNININVRPTHeader);

        BETFNININVRPTMgt.SetHideDialog(HideDialog);
        BETFNININVRPTMgt.BatchCheckInInvrpt(BETFNININVRPTHeader);
    end;

    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    var
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        RecordVariant2INVRPTHeader(RecordVariant, BETFNININVRPTHeader);

        BETFNININVRPTMgt.SetHideDialog(HideDialog);
        BETFNININVRPTMgt.BatchProcessInInvrpt(BETFNININVRPTHeader, AutomaticFileImport);
    end;

    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
    var
        RecordRef: RecordRef;
        RecordVariantIsNotININVRPTHeaderErr: Label 'The given RecordVariant is not a valid IN INVRPT Header record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotININVRPTHeaderErr);

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"BET FN IN INVRPT Header":
                RecordRef.DeleteAll(true);

            else
                Error(RecordVariantIsNotININVRPTHeaderErr);
        end;

        exit(true);
    end;

    local procedure RecordVariant2INVRPTHeader(var RecordVariant: Variant; var BETFNININVRPTHeader: Record "BET FN IN INVRPT Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotINVRPTHeaderErr: Label 'The given RecordVariant is not a valid IN INVRPT Header record.';
    begin
        Clear(BETFNININVRPTHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotINVRPTHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN IN INVRPT Header" then
            Error(RecordVariantIsNotINVRPTHeaderErr);

        RecordRef.SetTable(BETFNININVRPTHeader);
    end;
}
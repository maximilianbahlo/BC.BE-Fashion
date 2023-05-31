codeunit 5079349 "BET FN IN DESADV EDI Msg. Mgt." implements "BET FN IN EDI Message"
{
    trigger OnRun()
    begin
    end;

    procedure Import(FileName: Text; HideDialog: Boolean)
    var
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
    begin
        BETFNINDESADVMgt.SetHideDialog(HideDialog);
        BETFNINDESADVMgt.ImportFromFile(FileName);
    end;

    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)
    var
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
    begin
        RecordVariant2DESADVHeader(RecordVariant, BETFNINDESADVHeader);

        BETFNINDESADVMgt.SetHideDialog(HideDialog);
        BETFNINDESADVMgt.BatchCheckINDESADV(BETFNINDESADVHeader);
    end;

    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    var
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
    begin
        RecordVariant2DESADVHeader(RecordVariant, BETFNINDESADVHeader);

        BETFNINDESADVMgt.SetHideDialog(HideDialog);
        BETFNINDESADVMgt.BatchProcessInDESADV(BETFNINDESADVHeader, AutomaticFileImport);
    end;

    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
    var
        RecordRef: RecordRef;
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        WasArchived: Boolean;
        RecordVariantIsNotINDESADVHeaderErr: Label 'The given RecordVariant is not a valid IN DESADV Header record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotINDESADVHeaderErr);

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"BET FN IN DESADV Header":
                RecordRef.DeleteAll(true);

            else
                Error(RecordVariantIsNotINDESADVHeaderErr);
        end;

        exit(true);
    end;

    local procedure RecordVariant2DESADVHeader(var RecordVariant: Variant; var BETFNINDESADVHeader: Record "BET FN IN DESADV Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotDESADVHeaderErr: Label 'The given RecordVariant is not a valid IN DESADV Header record.';
    begin
        Clear(BETFNINDESADVHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotDESADVHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number <> Database::"BET FN IN ORDRSP Header" then
            Error(RecordVariantIsNotDESADVHeaderErr);

        RecordRef.SetTable(BETFNINDESADVHeader);
    end;
}
codeunit 5079341 "BET FN IN ORDRSP EDI Msg. Mgt." implements "BET FN IN EDI Message"
{
    trigger OnRun()
    begin
    end;

    procedure Import(FileName: Text; HideDialog: Boolean)
    var
        BETFNINORDRSPMgt: Codeunit "BET FN IN ORDRSP Mgt";
    begin
        BETFNINORDRSPMgt.SetHideDialog(HideDialog);
        BETFNINORDRSPMgt.ImportFromFile(FileName);
    end;

    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)
    var
        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
        BETFNINORDRSPMgt: Codeunit "BET FN IN ORDRSP Mgt";
    begin
        RecordVariant2ORDRSPHeader(RecordVariant, BETFNINORDRSPHeader);

        BETFNINORDRSPMgt.SetHideDialog(HideDialog);
        BETFNINORDRSPMgt.BatchCheckINORDRSP(BETFNINORDRSPHeader);
    end;

    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    var
        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
        BETFNINORDRSPMgt: Codeunit "BET FN IN ORDRSP Mgt";
    begin
        RecordVariant2ORDRSPHeader(RecordVariant, BETFNINORDRSPHeader);

        BETFNINORDRSPMgt.SetHideDialog(HideDialog);
        BETFNINORDRSPMgt.BatchProcessInORDRSP(BETFNINORDRSPHeader, AutomaticFileImport);
    end;

    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
    var
        RecordRef: RecordRef;
        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
        WasArchived: Boolean;
        RecordVariantIsNotINORDRSPHeaderErr: Label 'The given RecordVariant is not a valid IN ORDRSP Header or IN ORDRSP Line record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotINORDRSPHeaderErr);

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"BET FN IN ORDRSP Header", Database::"BET FN IN ORDRSP Line":
                RecordRef.DeleteAll(true);

            else
                Error(RecordVariantIsNotINORDRSPHeaderErr);
        end;

        exit(true);
    end;

    local procedure RecordVariant2ORDRSPHeader(var RecordVariant: Variant; var BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotORDRSPHeaderErr: Label 'The given RecordVariant is not a valid IN ORDRSP Header record.';
    begin
        Clear(BETFNINORDRSPHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotORDRSPHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number <> Database::"BET FN IN ORDRSP Header" then
            Error(RecordVariantIsNotORDRSPHeaderErr);

        RecordRef.SetTable(BETFNINORDRSPHeader);
    end;
}
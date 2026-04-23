codeunit 5079491 "BET FN IN ORDERS EDI Msg. Mgt." implements "BET FN IN EDI Message"
{
    Access = Public;
    Permissions = tabledata "BET FN IN ORDERS Header" = r;

    procedure Import(FileName: Text; HideDialog: Boolean)
    var
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
    begin
        BETFNINORDERSMgt.SetHideDialog(HideDialog);
        BETFNINORDERSMgt.ImportFromFile2(CopyStr(FileName, 1, 2048));
    end;

    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)
    var
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
    begin
        RecordVariant2ORDERSHeader(RecordVariant, BETFNINORDERSHeader);

        BETFNINORDERSMgt.SetHideDialog(HideDialog);
        BETFNINORDERSMgt.BatchCheckINORDERS(BETFNINORDERSHeader);
    end;

    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    var
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
    begin
        RecordVariant2ORDERSHeader(RecordVariant, BETFNINORDERSHeader);

        BETFNINORDERSMgt.SetHideDialog(HideDialog);
        BETFNINORDERSMgt.BatchProcessInORDERS(BETFNINORDERSHeader, AutomaticFileImport);
    end;

    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
    var
        RecordRef: RecordRef;
        RecordVariantIsNotORDERSHeaderErr: Label 'The given RecordVariant is not a valid IN ORDERS Header record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotORDERSHeaderErr);

        RecordRef.GetTable(RecordVariant);

        case RecordRef.Number() of
            Database::"BET FN IN ORDERS Header":
                RecordRef.DeleteAll(true);

            else
                Error(RecordVariantIsNotORDERSHeaderErr);
        end;

        exit(true);
    end;

    local procedure RecordVariant2ORDERSHeader(var RecordVariant: Variant; var BETFNINORDERSHeader: Record "BET FN IN ORDERS Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotORDERSHeaderErr: Label 'The given RecordVariant is not a valid IN ORDERS Header record.';
    begin
        Clear(BETFNINORDERSHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotORDERSHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN IN ORDERS Header" then
            Error(RecordVariantIsNotORDERSHeaderErr);

        RecordRef.SetTable(BETFNINORDERSHeader);
    end;
}
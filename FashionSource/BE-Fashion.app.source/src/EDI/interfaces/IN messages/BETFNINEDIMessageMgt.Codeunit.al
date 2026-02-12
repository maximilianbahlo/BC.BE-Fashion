codeunit 5079332 "BET FN IN EDI Message Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN IN EDI Message Setup" = r;

    procedure Import(MessageName: Text[6]; FileName: Text; HideDialog: Boolean)
    var
        BETFNINEDIMessage: Interface "BET FN IN EDI Message";
    begin
        BETFNINEDIMessage := INEDIMessageImplFactory(MessageName);

        BETFNINEDIMessage.Import(FileName, HideDialog);
    end;

    procedure Check(MessageName: Text[6]; var RecordVariant: Variant; HideDialog: Boolean)
    var
        BETFNINEDIMessage: Interface "BET FN IN EDI Message";
    begin
        BETFNINEDIMessage := INEDIMessageImplFactory(MessageName);

        BETFNINEDIMessage.Check(RecordVariant, HideDialog);
    end;

    procedure Process(MessageName: Text[6]; var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    var
        BETFNINEDIMessage: Interface "BET FN IN EDI Message";
    begin
        BETFNINEDIMessage := INEDIMessageImplFactory(MessageName);

        BETFNINEDIMessage.Process(RecordVariant, IgnoreErrorLines, AutomaticFileImport, HideDialog);
    end;

    procedure Archive(MessageName: Text[6]; var RecordVariant: Variant; HideDialog: Boolean): Boolean
    var
        BETFNINEDIMessage: Interface "BET FN IN EDI Message";
    begin
        BETFNINEDIMessage := INEDIMessageImplFactory(MessageName);

        exit(BETFNINEDIMessage.Archive(RecordVariant, HideDialog));
    end;

    local procedure INEDIMessageImplFactory(MessageName: Text[6]): Interface "BET FN IN EDI Message"
    var
        BETFNINEDIMessageSetup: Record "BET FN IN EDI Message Setup";
    begin
        BETFNINEDIMessageSetup.Get(MessageName);    // must exist
        exit(BETFNINEDIMessageSetup."IN EDI Message Implementation");
    end;
}
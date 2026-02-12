codeunit 5232566 "BET FN OUT EDI Message Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN IN EDI Message Setup" = r;

    procedure CheckSendEdiDocument(MessageName: Text[6]; SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean
    begin
        exit(OUTEDIMessageImplFactory(MessageName).CheckSendEdiDocument(SourceType, SourceSubtype, SourceNo, EDIDocumentType, IsManualCall, CalledBy, ErrorText));
    end;

    procedure ProcessEntryForCreation(MessageName: Text[6]; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    begin
        OUTEDIMessageImplFactory(MessageName).ProcessEntryForCreation(BETFNEDIExportHandler);
    end;

    procedure ProcessEntryForExport(MessageName: Text[6]; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean
    begin
        exit(OUTEDIMessageImplFactory(MessageName).ProcessEntryForExport(BETFNEDIExportHandler, ThrowError, ErrorText));
    end;

    procedure ResetForNewExport(MessageName: Text[6]; var RecordVariant: Variant)
    begin
        OUTEDIMessageImplFactory(MessageName).ResetForNewExport(RecordVariant);
    end;

    procedure OpenDocuments(MessageName: Text[6]; BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    begin
        OUTEDIMessageImplFactory(MessageName).OpenDocuments(BETFNEDIExportHandler);
    end;

    procedure OpenSourceDocument(MessageName: Text[6]; BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    begin
        OUTEDIMessageImplFactory(MessageName).OpenSourceDocument(BETFNEDIExportHandler);
    end;

    local procedure OUTEDIMessageImplFactory(MessageName: Text[6]): Interface "BET FN OUT EDI Message"
    var
        BETFNINEDIMessageSetup: Record "BET FN IN EDI Message Setup";
    begin
        BETFNINEDIMessageSetup.Get(MessageName);    // must exist
        exit(BETFNINEDIMessageSetup."OUT EDI Message Implementation");
    end;
}
codeunit 5232555 "BET FN OUT EDI Msg. Def. Impl." implements "BET FN OUT EDI Message"
{
    Access = Internal;

    trigger OnRun()
    begin
    end;

    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean
    begin
        ErrorText := NotImplementedErr;
        Error(NotImplementedErr);
    end;

    procedure ProcessEntryForCreation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    begin
        Error(NotImplementedErr);
    end;

    procedure ProcessEntryForExport(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean
    begin
        ErrorText := NotImplementedErr;
        Error(NotImplementedErr);
    end;

    procedure ResetForNewExport(var RecordVariant: Variant)
    begin
        Error(NotImplementedErr);
    end;

    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    begin
        Error(NotImplementedErr);
    end;

    procedure OpenSourceDocument(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    begin
        Error(NotImplementedErr);
    end;

    var
        NotImplementedErr: Label 'The default implementation of the OUT EDI Message interface does not implement anything an must not be used.';
}
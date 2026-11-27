namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Purchases.Archive;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Archive;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Traces each sales or purchase line-manager call and preserves Standard behavior.
/// </summary>
codeunit 91056 "Comm Contract Line Mgr" implements ICommissionLineMgr
{
    Access = Internal;

    var
        UnsupportedContextErr: Label 'The commission line test adapter does not support table %1.', Comment = '%1 = Table ID';

    procedure CreateLines(var DocumentLine: RecordRef)
    begin
        Resolve(DocumentLine, 'CreateLines').CreateLines(DocumentLine);
    end;

    procedure CreateLinesFromModify(var DocumentLine: RecordRef; RunTrigger: Boolean)
    begin
        Resolve(DocumentLine, 'CreateLinesFromModify').CreateLinesFromModify(DocumentLine, RunTrigger);
    end;

    procedure RecalculateForHeader(var DocumentHeader: RecordRef)
    begin
        Resolve(DocumentHeader, 'RecalculateForHeader').RecalculateForHeader(DocumentHeader);
    end;

    procedure UpdateCommissionLines(var DocumentHeader: RecordRef; var TempDocumentHeader: RecordRef)
    begin
        Resolve(DocumentHeader, 'UpdateCommissionLines').UpdateCommissionLines(DocumentHeader, TempDocumentHeader);
    end;

    procedure UpdateOnFieldChange(ChangedFieldName: Text[100]; var DocumentLine: RecordRef)
    begin
        Resolve(DocumentLine, 'UpdateOnFieldChange').UpdateOnFieldChange(ChangedFieldName, DocumentLine);
    end;

    procedure DeleteForLine(var DocumentLine: RecordRef)
    begin
        Resolve(DocumentLine, 'DeleteForLine').DeleteForLine(DocumentLine);
    end;

    procedure ResetForHeader(var DocumentHeader: RecordRef)
    begin
        Resolve(DocumentHeader, 'ResetForHeader').ResetForHeader(DocumentHeader);
    end;

    procedure ArchiveForLine(var DocumentHeader: RecordRef; var DocumentLine: RecordRef; var DocumentHeaderArchive: RecordRef)
    begin
        Resolve(DocumentHeader, 'ArchiveForLine').ArchiveForLine(DocumentHeader, DocumentLine, DocumentHeaderArchive);
    end;

    procedure DeleteArchivedForHeader(var DocumentHeaderArchive: RecordRef)
    begin
        Resolve(DocumentHeaderArchive, 'DeleteArchivedForHeader').DeleteArchivedForHeader(DocumentHeaderArchive);
    end;

    procedure CopyFromOpenDoc(var FromDocumentLine: RecordRef; var ToDocumentLine: RecordRef)
    begin
        Resolve(ToDocumentLine, 'CopyFromOpenDoc').CopyFromOpenDoc(FromDocumentLine, ToDocumentLine);
    end;

    procedure CopyFromPostedDoc(FromDocNo: Code[20]; FromLineNo: Integer; var ToDocumentLine: RecordRef)
    begin
        Resolve(ToDocumentLine, 'CopyFromPostedDoc').CopyFromPostedDoc(FromDocNo, FromLineNo, ToDocumentLine);
    end;

    procedure ChangeRate(var DocumentLine: RecordRef; NewCommission: Decimal): Boolean
    begin
        exit(Resolve(DocumentLine, 'ChangeRate').ChangeRate(DocumentLine, NewCommission));
    end;

    procedure SaveBufferForHeaderModify(var OldDocumentLine: RecordRef)
    begin
        Resolve(OldDocumentLine, 'SaveBufferForHeaderModify').SaveBufferForHeaderModify(OldDocumentLine);
    end;

    procedure RewriteBufferForHeaderModify(var OldDocumentLine: RecordRef; var NewDocumentLine: RecordRef)
    begin
        Resolve(NewDocumentLine, 'RewriteBufferForHeaderModify').RewriteBufferForHeaderModify(OldDocumentLine, NewDocumentLine);
    end;

    local procedure Resolve(Context: RecordRef; Method: Text): Interface ICommissionLineMgr
    var
        PurchaseDefault: Codeunit PurchCommLineMgrDefault;
        SalesDefault: Codeunit SalesCommLineMgrDefault;
        TestProfile: Codeunit "Commission Test Profile";
    begin
        case Context.Number() of
            Database::"Sales Header", Database::"Sales Line", Database::"Sales Header Archive", Database::"Sales Line Archive":
                begin
                    TestProfile.RecordCall('Sales Line Manager', Method);
                    exit(SalesDefault);
                end;
            Database::"Purchase Header", Database::"Purchase Line", Database::"Purchase Header Archive", Database::"Purchase Line Archive":
                begin
                    TestProfile.RecordCall('Purchase Line Manager', Method);
                    exit(PurchaseDefault);
                end;
        end;
        Error(UnsupportedContextErr, Context.Number());
    end;
}
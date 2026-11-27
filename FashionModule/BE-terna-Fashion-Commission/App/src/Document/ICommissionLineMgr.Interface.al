namespace BeTerna.Fashion.Commission.Document;

interface ICommissionLineMgr
{
    Access = Public;

    /// <summary>
    /// Creates commission lines for a document line.
    /// </summary>
    /// <param name="DocumentLine">The document line represented as a RecordRef.</param>
    procedure CreateLines(var DocumentLine: RecordRef);

    /// <summary>
    /// Creates commission lines after a document line is modified.
    /// </summary>
    /// <param name="DocumentLine">The modified document line represented as a RecordRef.</param>
    /// <param name="RunTrigger">Specifies whether to run the applicable triggers.</param>
    procedure CreateLinesFromModify(var DocumentLine: RecordRef; RunTrigger: Boolean);

    /// <summary>
    /// Recalculates commission lines for a document header.
    /// </summary>
    /// <param name="DocumentHeader">The document header represented as a RecordRef.</param>
    procedure RecalculateForHeader(var DocumentHeader: RecordRef);

    /// <summary>
    /// Updates commission lines after a document header is changed.
    /// </summary>
    /// <param name="DocumentHeader">The current document header represented as a RecordRef.</param>
    /// <param name="TempDocumentHeader">The temporary document header containing the previous values.</param>
    procedure UpdateCommissionLines(var DocumentHeader: RecordRef; var TempDocumentHeader: RecordRef);

    /// <summary>
    /// Updates commission lines after a document-line field changes.
    /// </summary>
    /// <param name="ChangedFieldName">The name of the changed field.</param>
    /// <param name="DocumentLine">The document line represented as a RecordRef.</param>
    procedure UpdateOnFieldChange(ChangedFieldName: Text[100]; var DocumentLine: RecordRef);

    /// <summary>
    /// Deletes commission lines for a document line.
    /// </summary>
    /// <param name="DocumentLine">The document line represented as a RecordRef.</param>
    procedure DeleteForLine(var DocumentLine: RecordRef);

    /// <summary>
    /// Resets commission lines for a document header.
    /// </summary>
    /// <param name="DocumentHeader">The document header represented as a RecordRef.</param>
    procedure ResetForHeader(var DocumentHeader: RecordRef);

    /// <summary>
    /// Archives commission lines for a document line.
    /// </summary>
    /// <param name="DocumentHeader">The document header represented as a RecordRef.</param>
    /// <param name="DocumentLine">The document line represented as a RecordRef.</param>
    /// <param name="DocumentHeaderArchive">The archive document header represented as a RecordRef.</param>
    procedure ArchiveForLine(var DocumentHeader: RecordRef; var DocumentLine: RecordRef; var DocumentHeaderArchive: RecordRef);

    /// <summary>
    /// Deletes archived commission lines for a document header archive.
    /// </summary>
    /// <param name="DocumentHeaderArchive">The archive document header represented as a RecordRef.</param>
    procedure DeleteArchivedForHeader(var DocumentHeaderArchive: RecordRef);

    /// <summary>
    /// Copies commission lines from one open document line to another.
    /// </summary>
    /// <param name="FromDocumentLine">The source document line represented as a RecordRef.</param>
    /// <param name="ToDocumentLine">The destination document line represented as a RecordRef.</param>
    procedure CopyFromOpenDoc(var FromDocumentLine: RecordRef; var ToDocumentLine: RecordRef);

    /// <summary>
    /// Copies commission lines from a posted document line.
    /// </summary>
    /// <param name="FromDocNo">The posted source document number.</param>
    /// <param name="FromLineNo">The posted source document line number.</param>
    /// <param name="ToDocumentLine">The destination document line represented as a RecordRef.</param>
    procedure CopyFromPostedDoc(FromDocNo: Code[20]; FromLineNo: Integer; var ToDocumentLine: RecordRef);

    /// <summary>
    /// Changes the commission rate for a document line.
    /// </summary>
    /// <param name="DocumentLine">The document line represented as a RecordRef.</param>
    /// <param name="NewCommission">The commission rate to apply.</param>
    /// <returns>True if the commission rate was changed; otherwise, false.</returns>
    procedure ChangeRate(var DocumentLine: RecordRef; NewCommission: Decimal): Boolean;

    /// <summary>
    /// Saves commission-line data before a document header is modified.
    /// </summary>
    /// <param name="OldDocumentLine">The original document line represented as a RecordRef.</param>
    procedure SaveBufferForHeaderModify(var OldDocumentLine: RecordRef);

    /// <summary>
    /// Rewrites buffered commission-line data after a document header is modified.
    /// </summary>
    /// <param name="OldDocumentLine">The original document line represented as a RecordRef.</param>
    /// <param name="NewDocumentLine">The updated document line represented as a RecordRef.</param>
    procedure RewriteBufferForHeaderModify(var OldDocumentLine: RecordRef; var NewDocumentLine: RecordRef);
}

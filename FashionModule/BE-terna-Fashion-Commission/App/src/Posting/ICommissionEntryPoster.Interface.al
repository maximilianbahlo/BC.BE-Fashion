namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;

interface ICommissionEntryPoster
{
    Access = Public;

    /// <summary>
    /// Posts commission data for an invoice line.
    /// </summary>
    /// <param name="PostedLine">The posted invoice line as a RecordRef.</param>
    /// <param name="PostedHeader">The posted invoice header as a RecordRef.</param>
    /// <param name="SourceLine">The source document line as a RecordRef.</param>
    procedure PostInvoice(PostedLine: RecordRef; PostedHeader: RecordRef; SourceLine: RecordRef);

    /// <summary>
    /// Posts commission data for a credit memo line.
    /// </summary>
    /// <param name="PostedLine">The posted credit memo line as a RecordRef.</param>
    /// <param name="PostedHeader">The posted credit memo header as a RecordRef.</param>
    /// <param name="SourceLine">The source document line as a RecordRef.</param>
    procedure PostCreditMemo(PostedLine: RecordRef; PostedHeader: RecordRef; SourceLine: RecordRef);

    /// <summary>
    /// Updates commission data when a document header is posted.
    /// </summary>
    /// <param name="PostedHeader">The posted document header as a RecordRef.</param>
    /// <param name="SourceHeader">The source document header as a RecordRef.</param>
    procedure MarkHeaderPosted(PostedHeader: RecordRef; SourceHeader: RecordRef);
}

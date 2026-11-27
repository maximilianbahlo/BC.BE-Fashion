namespace BeTerna.Fashion.Commission.Settlement;

using Microsoft.Purchases.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;

interface ICommissionDocumentMgr
{
    Access = Public;

    /// <summary>
    /// Creates an accounting document from a commission calculation header.
    /// </summary>
    /// <param name="CommCalculationHeader">The commission calculation header represented as a RecordRef.</param>
    procedure CreateDocument(var CommCalculationHeader: RecordRef);

    /// <summary>
    /// Reopens a commission source document after its accounting document is reset.
    /// </summary>
    /// <param name="DocumentHeader">The document header represented as a RecordRef.</param>
    procedure ReopenAfterDocumentReset(DocumentHeader: RecordRef);

    /// <summary>
    /// Sets whether commission processing is blocked for a supported posted document.
    /// </summary>
    /// <param name="PostedDocumentHeader">The supported posted document header represented as a RecordRef.</param>
    /// <param name="CommissionBlocked">Specifies whether commission processing is blocked.</param>
    procedure SetDocumentCommissionBlocked(var PostedDocumentHeader: RecordRef; CommissionBlocked: Boolean);

    /// <summary>
    /// Creates commission documents for an agent.
    /// </summary>
    /// <param name="Agent">The agent for which to create commission documents.</param>
    procedure CreatePerAgent(var Agent: Record "BET FN Agent");

    /// <summary>
    /// Recalculates commission data for a commission calculation header.
    /// </summary>
    /// <param name="CommCalculationHeader">The commission calculation header to recalculate.</param>
    procedure Recalculate(CommCalculationHeader: Record CommissionCalculationHeader);

    /// <summary>
    /// Tests the payment status for a commission calculation header.
    /// </summary>
    /// <param name="CommissionHeader">The commission calculation header whose payments are tested.</param>
    procedure TestPayments(var CommissionHeader: Record CommissionCalculationHeader);

    /// <summary>
    /// Deletes unpaid commission calculation lines for a commission calculation header.
    /// </summary>
    /// <param name="CommissionCalculationHeader">The commission calculation header whose unpaid lines are deleted.</param>
    procedure DeleteUnpaidLines(var CommissionCalculationHeader: Record CommissionCalculationHeader);

    /// <summary>
    /// Creates a manual commission calculation line from a document commission line.
    /// </summary>
    /// <param name="DocumentCommissionLine">The document commission line used to create the manual line.</param>
    procedure CreateManualLine(DocumentCommissionLine: Record DocumentCommissionLine);

    /// <summary>
    /// Opens the source document for a commission calculation line.
    /// </summary>
    /// <param name="CommissionCalculationLine">The commission calculation line that identifies the source document.</param>
    procedure OpenSourceDoc(CommissionCalculationLine: Record CommissionCalculationLine);
}

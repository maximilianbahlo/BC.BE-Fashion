namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Traces configured sales document-management calls; personal accounting is unchanged.
/// </summary>
codeunit 91058 "Comm Contract Document Mgr" implements ICommissionDocumentMgr
{
    Access = Internal;

    var
        DefaultManager: Codeunit SalesCommDocumentMgrDef;
        TestProfile: Codeunit "Commission Test Profile";

    procedure CreateDocument(var CommCalculationHeader: RecordRef)
    begin
        TestProfile.RecordCall('Sales Document Manager', 'CreateDocument');
        DefaultManager.CreateDocument(CommCalculationHeader);
    end;

    procedure ReopenAfterDocumentReset(DocumentHeader: RecordRef)
    begin
        TestProfile.RecordCall('Sales Document Manager', 'ReopenAfterDocumentReset');
        DefaultManager.ReopenAfterDocumentReset(DocumentHeader);
    end;

    procedure SetDocumentCommissionBlocked(var PostedDocumentHeader: RecordRef; CommissionBlocked: Boolean)
    begin
        TestProfile.RecordCall('Sales Document Manager', 'SetDocumentCommissionBlocked');
        DefaultManager.SetDocumentCommissionBlocked(PostedDocumentHeader, CommissionBlocked);
    end;

    procedure CreatePerAgent(var Agent: Record "BET FN Agent")
    begin
        TestProfile.RecordCall('Sales Document Manager', 'CreatePerAgent');
        DefaultManager.CreatePerAgent(Agent);
    end;

    procedure Recalculate(CommCalculationHeader: Record CommissionCalculationHeader)
    begin
        TestProfile.RecordCall('Sales Document Manager', 'Recalculate');
        DefaultManager.Recalculate(CommCalculationHeader);
    end;

    procedure TestPayments(var CommissionHeader: Record CommissionCalculationHeader)
    begin
        TestProfile.RecordCall('Sales Document Manager', 'TestPayments');
        DefaultManager.TestPayments(CommissionHeader);
    end;

    procedure DeleteUnpaidLines(var CommissionCalculationHeader: Record CommissionCalculationHeader)
    begin
        TestProfile.RecordCall('Sales Document Manager', 'DeleteUnpaidLines');
        DefaultManager.DeleteUnpaidLines(CommissionCalculationHeader);
    end;

    procedure CreateManualLine(DocumentCommissionLine: Record DocumentCommissionLine)
    begin
        TestProfile.RecordCall('Sales Document Manager', 'CreateManualLine');
        DefaultManager.CreateManualLine(DocumentCommissionLine);
    end;

    procedure OpenSourceDoc(CommissionCalculationLine: Record CommissionCalculationLine)
    begin
        TestProfile.RecordCall('Sales Document Manager', 'OpenSourceDoc');
        DefaultManager.OpenSourceDoc(CommissionCalculationLine);
    end;
}
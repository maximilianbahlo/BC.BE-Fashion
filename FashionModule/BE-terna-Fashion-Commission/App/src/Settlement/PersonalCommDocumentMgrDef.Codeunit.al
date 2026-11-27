namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;

codeunit 5595137 PersonalCommDocumentMgrDef implements ICommissionDocumentMgr
{
    Access = Internal;

    var
        PersonalAccountingDocumentNotSupportedErr: Label 'Account documents and document commission blocking are not supported for personal accounting agents.';

    procedure CreateDocument(var CommCalculationHeader: RecordRef)
    var
        StandardDocumentMgr: Codeunit SalesCommDocumentMgrDef;
    begin
        StandardDocumentMgr.CreateDocument(CommCalculationHeader);
    end;

    procedure ReopenAfterDocumentReset(DocumentHeader: RecordRef)
    begin
        Error(PersonalAccountingDocumentNotSupportedErr);
    end;

    procedure SetDocumentCommissionBlocked(var PostedDocumentHeader: RecordRef; CommissionBlocked: Boolean)
    begin
        Error(PersonalAccountingDocumentNotSupportedErr);
    end;

    procedure CreatePerAgent(var Agent: Record "BET FN Agent")
    var
        StandardDocumentMgr: Codeunit SalesCommDocumentMgrDef;
    begin
        StandardDocumentMgr.CreatePerAgent(Agent);
    end;

    procedure Recalculate(CommCalculationHeader: Record CommissionCalculationHeader)
    var
        StandardDocumentMgr: Codeunit SalesCommDocumentMgrDef;
    begin
        StandardDocumentMgr.Recalculate(CommCalculationHeader);
    end;

    procedure TestPayments(var CommissionHeader: Record CommissionCalculationHeader)
    var
        StandardDocumentMgr: Codeunit SalesCommDocumentMgrDef;
    begin
        StandardDocumentMgr.TestPayments(CommissionHeader);
    end;

    procedure DeleteUnpaidLines(var CommissionCalculationHeader: Record CommissionCalculationHeader)
    var
        StandardDocumentMgr: Codeunit SalesCommDocumentMgrDef;
    begin
        StandardDocumentMgr.DeleteUnpaidLines(CommissionCalculationHeader);
    end;

    procedure CreateManualLine(DocumentCommissionLine: Record DocumentCommissionLine)
    var
        StandardDocumentMgr: Codeunit SalesCommDocumentMgrDef;
    begin
        StandardDocumentMgr.CreateManualLine(DocumentCommissionLine);
    end;

    procedure OpenSourceDoc(CommissionCalculationLine: Record CommissionCalculationLine)
    var
        StandardDocumentMgr: Codeunit SalesCommDocumentMgrDef;
    begin
        StandardDocumentMgr.OpenSourceDoc(CommissionCalculationLine);
    end;
}
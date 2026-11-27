namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Resolves the configured commission document manager implementations and picks the one that matches
/// an agent, a calculation header, a document commission line, or a calculation line.
/// </summary>
codeunit 5595100 CommDocumentMgrResolver
{
    Access = Public;

    Permissions = tabledata "BET FN Agent" = r;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        UnsupportedAccountingTypeErr: Label 'The Accounting Type %1 is not supported for commission document management.', Comment = '%1 = Accounting Type';
        UnsupportedDocumentCommissionLineTypeErr: Label 'The document commission line type %1 is not supported for commission document management.', Comment = '%1 = Document Commission Line Type';
        UnsupportedSourceDocumentTypeErr: Label 'The source document type %1 is not supported for commission document management.', Comment = '%1 = Commission Calculation Line Source Document Type';

    /// <summary>
    /// Gets the sales commission document manager implementation selected in Commission Setup.
    /// </summary>
    /// <returns>The configured sales commission document manager implementation.</returns>
    procedure GetSalesDocumentMgr(): Interface ICommissionDocumentMgr
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Impl: Interface ICommissionDocumentMgr;
    begin
        CommissionSetupCache.GetSetup(CommissionSetup);
        Impl := CommissionSetup."Sales Document Mgr Type";
        exit(Impl);
    end;

    /// <summary>
    /// Gets the purchase commission document manager implementation selected in Commission Setup.
    /// </summary>
    /// <returns>The configured purchase commission document manager implementation.</returns>
    procedure GetPurchaseDocumentMgr(): Interface ICommissionDocumentMgr
    var
        CommissionSetup: Record CommissionSetup;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Impl: Interface ICommissionDocumentMgr;
    begin
        CommissionSetupCache.GetSetup(CommissionSetup);
        Impl := CommissionSetup."Purchase Document Mgr Type";
        exit(Impl);
    end;

    /// <summary>
    /// Gets the commission document manager that supports the specified agent.
    /// </summary>
    /// <param name="Agent">The agent whose personal accounting and accounting type determine the document manager.</param>
    /// <returns>The personal, sales, or purchase commission document manager for the agent.</returns>
    /// <remarks>
    /// Raises an error when the agent is not marked for personal accounting and its accounting type is neither Sales Credit Memo nor Purchase Invoice.
    /// </remarks>
    procedure GetDocumentMgrForAgent(Agent: Record "BET FN Agent"): Interface ICommissionDocumentMgr
    var
        PersonalCommDocumentMgrDef: Codeunit PersonalCommDocumentMgrDef;
    begin
        if Agent."Personal Accounting" then
            exit(PersonalCommDocumentMgrDef);

        case Agent."Accounting Type" of
            Agent."Accounting Type"::"Sales Credit Memo":
                exit(GetSalesDocumentMgr());
            Agent."Accounting Type"::"Purchase Invoice":
                exit(GetPurchaseDocumentMgr());
        end;

        Error(UnsupportedAccountingTypeErr, Agent."Accounting Type");
    end;

    /// <summary>
    /// Gets the commission document manager for the agent assigned to the specified calculation header.
    /// </summary>
    /// <param name="CommissionCalculationHeader">The calculation header that identifies the agent.</param>
    /// <returns>The commission document manager that supports the calculation header's agent.</returns>
    /// <remarks>
    /// Raises an error when the header's agent number is blank or does not resolve to an existing agent.
    /// </remarks>
    procedure GetDocumentMgrForCalculationHeader(CommissionCalculationHeader: Record CommissionCalculationHeader): Interface ICommissionDocumentMgr
    var
        Agent: Record "BET FN Agent";
    begin
        CommissionCalculationHeader.TestField("Agent No.");
        if not Agent.Get(CommissionCalculationHeader."Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Agent.TableCaption(), CommissionCalculationHeader."Agent No.");
        exit(GetDocumentMgrForAgent(Agent));
    end;

    /// <summary>
    /// Gets the commission document manager that supports the specified document commission line.
    /// </summary>
    /// <param name="DocumentCommissionLine">The document commission line whose type determines the document manager.</param>
    /// <returns>The sales or purchase commission document manager for the line.</returns>
    /// <remarks>
    /// Raises an error when the line type is neither Sale nor Purchase.
    /// </remarks>
    procedure GetDocumentMgrForDocumentCommissionLine(DocumentCommissionLine: Record DocumentCommissionLine): Interface ICommissionDocumentMgr
    begin
        case DocumentCommissionLine.Type of
            DocumentCommissionLine.Type::Sale:
                exit(GetSalesDocumentMgr());
            DocumentCommissionLine.Type::Purchase:
                exit(GetPurchaseDocumentMgr());
        end;

        Error(UnsupportedDocumentCommissionLineTypeErr, DocumentCommissionLine.Type);
    end;

    /// <summary>
    /// Gets the commission document manager that supports the specified calculation line.
    /// </summary>
    /// <param name="CommissionCalculationLine">The calculation line whose source document type determines the document manager.</param>
    /// <returns>The sales or purchase commission document manager for the line.</returns>
    /// <remarks>
    /// Raises an error when the source document type is not Sales Invoice, Sales Credit Memo, Purchase Invoice, or Purchase Credit Memo.
    /// </remarks>
    procedure GetDocumentMgrForCalculationLine(CommissionCalculationLine: Record CommissionCalculationLine): Interface ICommissionDocumentMgr
    begin
        case CommissionCalculationLine."Source Document Type" of
            CommissionCalculationLine."Source Document Type"::"Sales Invoice",
            CommissionCalculationLine."Source Document Type"::"Sales Credit Memo":
                exit(GetSalesDocumentMgr());
            CommissionCalculationLine."Source Document Type"::"Purchase Invoice",
            CommissionCalculationLine."Source Document Type"::"Purchase Credit Memo":
                exit(GetPurchaseDocumentMgr());
        end;

        Error(UnsupportedSourceDocumentTypeErr, CommissionCalculationLine."Source Document Type");
    end;
}

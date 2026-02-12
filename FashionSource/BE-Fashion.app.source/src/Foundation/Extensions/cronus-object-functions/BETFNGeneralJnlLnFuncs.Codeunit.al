/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079434 "BET FN General Jnl Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Intercompany Setup" = r;

    /// <summary>
    /// FillExtDocNo.
    /// </summary>
    /// <param name="GenJnlLine_PT">VAR Record "Gen. Journal Line".</param>
    /// <param name="AllocateGenJnlLine_PT">VAR Record "Gen. Journal Line".</param>
    procedure FillExtDocNo(var GenJnlLine_PT: Record "Gen. Journal Line"; var AllocateGenJnlLine_PT: Record "Gen. Journal Line")
    begin
        GenJnlLine_PT."External Document No." := AllocateGenJnlLine_PT."External Document No.";
    end;

    /// <summary>
    /// SetCommit_FN.
    /// </summary>
    [Obsolete('#35256. Pending removal - Security Improvement: Global Commit not allowed!', '25.1')]
    procedure SetCommit_FN()
    begin
        Commit();
    end;

    /// <summary>
    /// CopyFNFieldsFromPurchHeader.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="GenJournalLine_PT">VAR Record "Gen. Journal Line".</param>
    procedure CopyFNFieldsFromPurchHeader(PurchaseHeader_PT: Record "Purchase Header"; var GenJournalLine_PT: Record "Gen. Journal Line")
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        // Übernommen aus TAB81
        GenJournalLine_PT."BET FN Intercompany Transac No" := PurchaseHeader_PT."BET FN Intercompany Transac No";  // [intercompany]
    end;

    /// <summary>
    /// CopyFNFieldsFromSalesHeader.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="GenJournalLine_PT">VAR Record "Gen. Journal Line".</param>
    procedure CopyFNFieldsFromSalesHeader(SalesHeader_PT: Record "Sales Header"; var GenJournalLine_PT: Record "Gen. Journal Line")
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        // Übernommen aus TAB81
        GenJournalLine_PT."BET FN Intercompany Transac No" := SalesHeader_PT."BET FN Intercompany Transac No";  // [intercompany]
    end;
}


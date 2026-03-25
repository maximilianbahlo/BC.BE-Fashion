/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079408 "BET FN Resource Jnl Ln Funcs"
{
    Access = Public;

    /// <summary>
    /// SetCommit_FN.
    /// </summary>
    [Obsolete('#35256. Pending removal - Security Improvement: Global Commit not allowed!', '25.1')]
    procedure SetCommit_FN()
    begin
        Commit();
    end;

    /// <summary>
    /// FillFNFieldsInResLedgEntryFromResJnlLine.
    /// </summary>
    /// <param name="ResLedgerEntry_PT">VAR Record "Res. Ledger Entry".</param>
    /// <param name="ResJournalLine_PT">Record "Res. Journal Line".</param>
    procedure FillFNFieldsInResLedgEntryFromResJnlLine(var ResLedgerEntry_PT: Record "Res. Ledger Entry"; ResJournalLine_PT: Record "Res. Journal Line")
    begin
        // aus C212
        ResLedgerEntry_PT."BET FN Location Code" := ResJournalLine_PT."BET FN Location Code";
        ResLedgerEntry_PT."BET FN Total Price Gross" := ResJournalLine_PT."BET FN Total Price Gross";
        ResLedgerEntry_PT."BET FN Salesperson Purchr Code" := ResJournalLine_PT."BET FN Salesperson Purchr Code";
        ResLedgerEntry_PT."BET FN Sale Time" := ResJournalLine_PT."BET FN Sale Time";
        ResLedgerEntry_PT."BET FN Cash Register No" := ResJournalLine_PT."BET FN Cash Register No";
    end;

    /// <summary>
    /// CopyFromResLedgerEntryToResLedgerEntry_FN.
    /// </summary>
    /// <param name="ResLedgEntry_PT">VAR Record "Res. Ledger Entry".</param>
    procedure CopyFromResLedgerEntryToResLedgerEntry_FN(var ResLedgEntry_PT: Record "Res. Ledger Entry")
    begin
        if ResLedgEntry_PT."Entry Type" = ResLedgEntry_PT."Entry Type"::Sale then
            ResLedgEntry_PT."BET FN Total Price Gross" := -ResLedgEntry_PT."BET FN Total Price Gross";
    end;

    local procedure GetGLSetup_BETFN(var GLSetupRead: Boolean; var GLSetup: Record "General Ledger Setup")
    begin
        if not GLSetupRead then
            GLSetup.Get();
        GLSetupRead := true;
    end;

    procedure CalculateNetUnitPriceGross_FN(var ResJournalLine_PT: Record "Res. Journal Line"; var GLSetupRead: Boolean; var GLSetup: Record "General Ledger Setup")
    var
        Res_LT: Record Resource;
        VATPostingSetup_LT: Record "VAT Posting Setup";
    begin
        GetGLSetup_BETFN(GLSetupRead, GLSetup);
        Res_LT.Get(ResJournalLine_PT."Resource No.");
        VATPostingSetup_LT.Get(Res_LT."BET FN VAT Bus Posting Gr Pr", Res_LT."VAT Prod. Posting Group");
        ResJournalLine_PT."Unit Price" := Round(ResJournalLine_PT."BET FN Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup."Unit-Amount Rounding Precision");
        ResJournalLine_PT.Validate("Unit Price");
    end;

    procedure CalculateTotalPriceGross_FN(var ResJournalLine_PT: Record "Res. Journal Line"; var GLSetupRead: Boolean; var GLSetup: Record "General Ledger Setup")
    var
        Res_LT: Record Resource;
        VATPostingSetup_LT: Record "VAT Posting Setup";
    begin
        ResJournalLine_PT.TestField(Quantity);
        GetGLSetup_BETFN(GLSetupRead, GLSetup);
        ResJournalLine_PT."BET FN Unit Price Gross" := Round(ResJournalLine_PT."BET FN Total Price Gross" / ResJournalLine_PT.Quantity, GLSetup."Unit-Amount Rounding Precision");

        Res_LT.Get(ResJournalLine_PT."Resource No.");
        // statt:  VATPostingSetup_LT.Get(Res."VAT Bus. Posting Gr. (Price)",Res."VAT Prod. Posting Group");
        ResJournalLine_PT.TestField("BET FN VAT Bus Posting Gr Pr");
        VATPostingSetup_LT.Get(ResJournalLine_PT."BET FN VAT Bus Posting Gr Pr", Res_LT."VAT Prod. Posting Group");
        ResJournalLine_PT."Unit Price" := Round(ResJournalLine_PT."BET FN Unit Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup."Unit-Amount Rounding Precision");
        ResJournalLine_PT."Total Price" := Round(ResJournalLine_PT."BET FN Total Price Gross" / (1 + VATPostingSetup_LT."VAT %" / 100), GLSetup."Unit-Amount Rounding Precision");
    end;
}


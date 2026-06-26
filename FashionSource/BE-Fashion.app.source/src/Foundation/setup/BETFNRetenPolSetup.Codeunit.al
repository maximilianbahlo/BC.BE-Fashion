codeunit 5407791 "BET FN Reten. Pol. Setup"
{
    Access = Internal;

    internal procedure InsertAllowedTables()
    var
        BETFNConsCleanupEntry: Record "BET FN Cons. Cleanup Entry";
        BETFNItemRequestHeadArch: Record "BET FN Item Request Head Arch";
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
        BETFNEDIErrorCodesArch: Record "BET FN EDI Error Codes  Arch";
        BETFNINDESADVHeaderArch: Record "BET FN IN DESADV Header Arch";
        BETFNININVOICHeaderArch: Record "BET FN IN INVOIC Header Arch";
        BETFNININVRPTHeaderArch: Record "BET FN IN INVRPT Header Arch";
        BETFNINORDERSHeaderArch: Record "BET FN IN ORDERS Header Arch";
        BETFNINORDRSPHdrArchive: Record "BET FN IN ORDRSP Hdr Archive";
        BETFNINPRICATLineArchive: Record "BET FN IN PRICAT Line Archive";
        BETFNINSLSRPTHeaderArch: Record "BET FN IN SLSRPT Header Arch";
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header";
        BETFNPriceNotifEntry: Record "BET FN Price Notif. Entry";
        RetenPolAllowedTables: Codeunit "Reten. Pol. Allowed Tables";
    begin
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN Cons. Cleanup Entry", BETFNConsCleanupEntry.FieldNo("Posting Date"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN EDI Event Journal", BETFNEDIEventJournal.FieldNo(SystemCreatedAt));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN EDI Error Codes  Arch", BETFNEDIErrorCodesArch.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN Item Request Head Arch", BETFNItemRequestHeadArch.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN IN PRICAT Line Archive", BETFNINPRICATLineArchive.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN IN ORDRSP Hdr Archive", BETFNINORDRSPHdrArchive.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN IN DESADV Header Arch", BETFNINDESADVHeaderArch.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN IN SLSRPT Header Arch", BETFNINSLSRPTHeaderArch.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN IN INVOIC Header Arch", BETFNININVOICHeaderArch.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN IN INVRPT Header Arch", BETFNININVRPTHeaderArch.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN IN ORDERS Header Arch", BETFNINORDERSHeaderArch.FieldNo("Date Archived"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN Label Print Job Header", BETFNLabelPrintJobHeader.FieldNo("Document Date"));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN Picking Proposal Header", BETFNPickingProposalHeader.FieldNo(SystemCreatedAt));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"BET FN Price Notif. Entry", BETFNPriceNotifEntry.FieldNo("Reduction Date"));
    end;

    local procedure InsertAllowedTableIfMissing(var RetenPolAllowedTables: Codeunit "Reten. Pol. Allowed Tables"; TableId: Integer; DefaultDateFieldNo: Integer)
    begin
        if RetenPolAllowedTables.IsAllowedTable(TableId) then
            exit;

        RetenPolAllowedTables.AddAllowedTable(TableId, DefaultDateFieldNo);
    end;
}

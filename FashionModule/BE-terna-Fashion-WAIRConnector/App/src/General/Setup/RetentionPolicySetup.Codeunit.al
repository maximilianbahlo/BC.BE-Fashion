namespace BeTerna.Fashion.WAIRConnector;
using System.DataAdministration;

codeunit 5241111 "Retention Policy Setup"
{
    Access = Internal;

    internal procedure InsertAllowedTables()
    var
        WAIREventLog: Record "WAIR Event Log";
        WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr";
        WRStockTargetHeader: Record "WR Stock Target Header";
        WRTransferHeader: Record "WR Transfer Header";
        RetenPolAllowedTables: Codeunit "Reten. Pol. Allowed Tables";
    begin
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"WAIR Event Log", WAIREventLog.FieldNo(SystemCreatedAt));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"WR Stock Target Header", WRStockTargetHeader.FieldNo(SystemCreatedAt));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"WR Repl. Status Update Hdr", WRReplStatusUpdateHdr.FieldNo(SystemCreatedAt));
        InsertAllowedTableIfMissing(RetenPolAllowedTables, Database::"WR Transfer Header", WRTransferHeader.FieldNo(SystemCreatedAt));
    end;

    local procedure InsertAllowedTableIfMissing(var RetenPolAllowedTables: Codeunit "Reten. Pol. Allowed Tables"; TableId: Integer; DefaultDateFieldNo: Integer)
    begin
        if RetenPolAllowedTables.IsAllowedTable(TableId) then
            exit;

        RetenPolAllowedTables.AddAllowedTable(TableId, DefaultDateFieldNo);
    end;
}
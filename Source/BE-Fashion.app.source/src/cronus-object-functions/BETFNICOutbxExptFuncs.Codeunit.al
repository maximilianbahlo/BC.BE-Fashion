/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079452 "BET FN IC Outbx Expt Funcs"
{


    /// <summary>
    /// CallSendToInternalPartner_FN.
    /// </summary>
    /// <param name="ICOutboxTransaction_PT">VAR Record "IC Outbox Transaction".</param>
    procedure CallSendToInternalPartner_FN(var ICOutboxTransaction_PT: Record "IC Outbox Transaction")
    var
        ICOutboxExport_LC: Codeunit "IC Outbox Export";
    begin
        // beterna CLI 13.05.19
        // [intercompany]
        ICOutboxExport_LC.SendToInternalPartner(ICOutboxTransaction_PT);
    end;
}


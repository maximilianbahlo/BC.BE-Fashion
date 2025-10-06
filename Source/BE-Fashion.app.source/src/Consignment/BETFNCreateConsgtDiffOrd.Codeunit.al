/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
codeunit 5407708 "BET FN Create Consgt Diff Ord"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Export Entry" = r;

    trigger OnRun()
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
    begin
        ConsignmentMgt_LC.CreateAndPostShipReceivePurchHeaderEx(EDIExportEntry_LT, '', '', '', '', false);
    end;
}


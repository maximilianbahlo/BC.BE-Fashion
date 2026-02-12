/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407702 "BET FN EDI Import Start Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Setup" = r;

    trigger OnRun()
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDISetup_LT.Get();

        // 0. Import der EDI Nachrichten
        EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN EDI File Browser", '', 0, true, true);

        // 1. Stapelverarbeitung für bereits importierte und stehen gebliebene Nachrichten
        // !! EDIMgt_LC.StartEdiBatchProcessMgt(EDISetup_LT."PRICAT Message Name",true,true);
        // !! EDIMgt_LC.StartEdiBatchProcessMgt(EDISetup_LT."ORDRSP Message name",true,true);
        // !! EDIMgt_LC.StartEdiBatchProcessMgt(EDISetup_LT."DESADV Message name",true,true);
        // !! EDIMgt_LC.StartEdiBatchProcessMgt(EDISetup_LT."INVOIC Message name",true,true);
        // !! EDIMgt_LC.StartEdiBatchProcessMgt(EDISetup_LT."ORDERS Message name",true,true);
    end;
}
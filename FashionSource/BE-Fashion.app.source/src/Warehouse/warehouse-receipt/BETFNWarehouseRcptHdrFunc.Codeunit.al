/// <summary>
/// [warehouse-receipt]
/// Modules: 
/// </summary>
codeunit 5138716 "BET FN Warehouse Rcpt Hdr Func"
{
    Access = Public;
    Permissions = tabledata "Warehouse Receipt Line" = r;

    /// <summary>
    /// CheckIfLinesExists_FN.
    /// </summary>
    /// <param name="WhsRecHeader_PT">Record "Warehouse Receipt Header".</param>
    procedure CheckIfLinesExists_FN(WhsRecHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        ModifyNotAllowedErr: Label 'Modify not allowed, lines existing.';
    begin
        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsRecHeader_PT."No.");
        if not WhsRecLine_LT.IsEmpty() then
            Error(ModifyNotAllowedErr);
    end;

}


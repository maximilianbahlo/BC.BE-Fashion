/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138716 "BET FN Warehouse Rcpt Hdr Func"
{
    // beterna CLI 31.07.19 Objekt angelegt, Code-isolierung: FN-Funktionen aus TAB7316 "Warehouse Receipt Header" ausgelagert:
    //                                             - CheckIfLinesExists_FN
    // beterna KWE 27.08.2019 - "OnBeforeDelete_FN", "OnAfterValidateLocationCode_FN" aus TAB7316 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckIfLinesExists_FN(WhsRecHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        ModifyNotAllowedErr: Label 'Modify not allowed, lines existing.';
    begin
        // beterna CLI 31.07.19 aus TAB7316 Warehouse Receipt Header
        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsRecHeader_PT."No.");
        if not WhsRecLine_LT.IsEmpty() then
            Error(ModifyNotAllowedErr);
    end;

}


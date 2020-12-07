/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232560 "BET FN Service Item Line Funcs"
{
    // beterna CLI 16.08.19 Objekt angelegt, Code-Isolierung: FN-Code aus TAB5901 "Service Item Line" in COD5232560 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetVendorItemNoToUppercase(var ServiceItemLine_PT: Record "Service Item Line")
    begin
        ServiceItemLine_PT."Vendor Item No." := UpperCase(ServiceItemLine_PT."Vendor Item No.");
    end;
}


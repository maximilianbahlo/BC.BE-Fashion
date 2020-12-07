/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079441 "BET FN Regd WhseActivHdr Funcs"
{
    // beterna CLI 26.04.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD7307 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillRegisteredFields(var RegisteredWhseActivityHdr_PT: Record "Registered Whse. Activity Hdr.")
    begin
        RegisteredWhseActivityHdr_PT."BET FN Registering Time" := Time();
        RegisteredWhseActivityHdr_PT."BET FN Registering By User" := UserId();
    end;
}


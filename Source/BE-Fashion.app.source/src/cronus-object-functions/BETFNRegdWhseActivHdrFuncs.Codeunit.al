/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079441 "BET FN Regd WhseActivHdr Funcs"
{


    procedure FillRegisteredFields(var RegisteredWhseActivityHdr_PT: Record "Registered Whse. Activity Hdr.")
    begin
        RegisteredWhseActivityHdr_PT."BET FN Registering Time" := Time();
        RegisteredWhseActivityHdr_PT."BET FN Registering By User" := UserId();
    end;
}


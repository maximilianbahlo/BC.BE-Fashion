/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079441 "BET FN Regd WhseActivHdr Funcs"
{

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    procedure FillRegisteredFields(var RegisteredWhseActivityHdr_PT: Record "Registered Whse. Activity Hdr.")
    begin
        RegisteredWhseActivityHdr_PT."BET FN Registering Time" := Time();
        RegisteredWhseActivityHdr_PT."BET FN Registering By User" := BETFNHelpersGeneral.ReturnUserId();
    end;
}


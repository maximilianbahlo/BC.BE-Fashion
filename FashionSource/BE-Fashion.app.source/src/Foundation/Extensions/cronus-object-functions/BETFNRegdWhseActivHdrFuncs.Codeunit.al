/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079441 "BET FN Regd WhseActivHdr Funcs"
{
    Access = Public;

    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";

    /// <summary>
    /// FillRegisteredFields.
    /// </summary>
    /// <param name="RegisteredWhseActivityHdr_PT">VAR Record "Registered Whse. Activity Hdr.".</param>
    procedure FillRegisteredFields(var RegisteredWhseActivityHdr_PT: Record "Registered Whse. Activity Hdr.")
    begin
        RegisteredWhseActivityHdr_PT."BET FN Registering Time" := Time();
        RegisteredWhseActivityHdr_PT."BET FN Registering By User" := BETFNHelpersGeneral.ReturnUserId();
    end;
}


/// <summary>
/// Codeunit contains event subscribers for codeunit 5778 "BET FN Whse. Create Pick".
/// Modules: [pmde]
/// </summary>
codeunit 5407672 "BET FN C5778WhseCreatePickEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Create Pick", OnBeforeOnRun, '', false, false)]
    local procedure WhseCreatePick_OnBeforeOnRun(var WhseWorksheetLine: Record "Whse. Worksheet Line"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [pmde] Create whse pick.
        WhseActivLineFunctions_LC.OnBeforeRunWhseCreatePick(WhseWorksheetLine, IsHandled);
    end;
}


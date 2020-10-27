/// <summary>
/// Codeunit contains event subscribers for codeunit 5778 "Whse. Create Pick".
/// Modules: [pmde]
/// </summary>
codeunit 5407672 C_5778_WhseCreatePick_EH
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5778, 'OnBeforeOnRun', '', false, false)]
    local procedure OnBeforeOnRun(var WhseWorksheetLine: Record "Whse. Worksheet Line"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // [pmde] Create whse pick.
        WhseActivLineFunctions_LC.OnBeforeRunWhseCreatePick(WhseWorksheetLine, IsHandled);
    end;
}


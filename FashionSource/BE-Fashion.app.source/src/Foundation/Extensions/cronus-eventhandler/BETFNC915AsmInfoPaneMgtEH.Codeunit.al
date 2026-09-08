/// <summary>
/// Codeunit contains event subscribers for codeunit 915 "Assembly Info-Pane Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407743 "BET FN C915AsmInfoPaneMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly Info-Pane Management", OnBeforeLookupItem, '', false, false)]
    local procedure AssemblyInfoPaneManagement_OnBeforeLookupItem(AssemblyLine: Record "Assembly Line"; var IsHandled: Boolean)
    var
        AssemblyInfoPaneMgtFunctions_LC: Codeunit "BET FN Asm Info Pane Mgt Funcs";
    begin
        // [cronus-object-functions] Open item/model card.
        AssemblyInfoPaneMgtFunctions_LC.LookupItem_FN(AssemblyLine, IsHandled);
    end;
}


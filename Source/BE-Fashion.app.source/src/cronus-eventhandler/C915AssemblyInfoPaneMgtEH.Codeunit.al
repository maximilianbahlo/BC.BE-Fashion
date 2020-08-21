/// <summary>
/// Codeunit contains event subscribers for codeunit 915 "Assembly Info-Pane Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407743 C_915_AssemblyInfoPaneMgt_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly Info-Pane Management", 'OnBeforeLookupItem', '', false, false)]
    local procedure OnBeforeLookupItem_FN(AssemblyLine: Record "Assembly Line"; var IsHandled: Boolean)
    var
        AssemblyInfoPaneMgtFunctions_LC: Codeunit "AssemblyInfoPaneMgt. Functions";
    begin
        // [cronus-object-functions] Open item/model card.
        AssemblyInfoPaneMgtFunctions_LC.LookupItem_FN(AssemblyLine, IsHandled);
    end;
}


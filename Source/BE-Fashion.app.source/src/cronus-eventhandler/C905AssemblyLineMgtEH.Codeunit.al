/// <summary>
/// Codeunit contains event subscribers for codeunit 905 "Assembly Line Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407751 C_905_AssemblyLineMgt_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly Line Management", 'OnBeforeReplaceAssemblyLines', '', false, false)]
    local procedure OnBeforeReplaceAssemblyLines_FN(AssemblyHeader: Record "Assembly Header"; var TempAssemblyLine: Record "Assembly Line" temporary; var IsHandled: Boolean)
    var
        AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
    begin
        // [cronus-object-functions]
        AssemblyLineFunctions_LC.OnReplaceAsmLinesFromBOM_FN(AssemblyHeader, TempAssemblyLine, IsHandled);
    end;
}


/// <summary>
/// Codeunit contains event subscribers for codeunit 903 "Release Assembly Document".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407855 "BET FN C903ReleaseAsmDocEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Assembly Document", OnBeforeReleaseAssemblyDoc, '', false, false)]
    local procedure ReleaseAssemblyDocument_OnBeforeReleaseAssemblyDoc(var AssemblyHeader: Record "Assembly Header")
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        // [cronus-object-functions] Check Unit Cost on Assembly Lines.
        AssemblyLineFunctions_LC.CheckUnitCost_FN(AssemblyHeader);
    end;
}


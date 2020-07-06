codeunit 5407855 C_903_ReleaseAssemblyDoc_EH
{
    // beterna CLI 26.02.19 Objekt erstellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Assembly Document", 'OnBeforeReleaseAssemblyDoc', '', false, false)]
    local procedure OnBeforeReleaseAssemblyDoc(var AssemblyHeader: Record "Assembly Header")
    var
        AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
    begin
        // beterna CLI 26.02.19
        AssemblyLineFunctions_LC.CheckUnitCost_FN(AssemblyHeader);
    end;
}


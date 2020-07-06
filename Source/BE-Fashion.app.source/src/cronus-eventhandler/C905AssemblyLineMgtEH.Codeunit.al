codeunit 5407751 C_905_AssemblyLineMgt_EH
{
    // beterna CLI 09.05.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD905 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt, Fkt.-Name geändert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly Line Management", 'OnBeforeReplaceAssemblyLines', '', false, false)]
    local procedure OnBeforeReplaceAssemblyLines(AssemblyHeader: Record "Assembly Header"; var TempAssemblyLine: Record "Assembly Line" temporary; var IsHandled: Boolean)
    var
        AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
    begin
        // beterna CLI 15.05.19
        AssemblyLineFunctions_LC.OnReplaceAsmLinesFromBOM_FN(AssemblyHeader, TempAssemblyLine, IsHandled);
    end;
}


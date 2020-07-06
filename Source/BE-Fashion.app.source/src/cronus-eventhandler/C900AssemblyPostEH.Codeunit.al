codeunit 5407888 "C_900_Assembly-Post_EH"
{
    // beterna KWE 19.07.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly-Post", 'OnBeforePostItemConsumption', '', false, false)]
    local procedure OnBeforePostItemConsumption(var AssemblyHeader: Record "Assembly Header"; var AssemblyLine: Record "Assembly Line"; var ItemJournalLine: Record "Item Journal Line")
    var
        AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
    begin
        // beterna KWE 19.07.2019
        // FN-Felder füllen in COD900 "Assembly-Post" PostItemConsumption()
        AssemblyLineFunctions_LC.FillFNFieldsInPostItemConsumption(AssemblyHeader, AssemblyLine, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly-Post", 'OnAfterCreateItemJnlLineFromAssemblyHeader', '', false, false)]
    local procedure OnAfterCreateItemJnlLineFromAssemblyHeader(var ItemJournalLine: Record "Item Journal Line"; AssemblyHeader: Record "Assembly Header")
    var
        AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
    begin
        // beterna KWE 19.07.2019
        // FN-Felder füllen in COD900 "Assembly-Post" PostItemOutput()
        AssemblyLineFunctions_LC.FillFNFieldsInPostItemOutput(ItemJournalLine, AssemblyHeader);
    end;
}


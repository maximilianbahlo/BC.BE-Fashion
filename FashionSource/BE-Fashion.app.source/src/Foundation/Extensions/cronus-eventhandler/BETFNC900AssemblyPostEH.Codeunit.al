/// <summary>
/// Codeunit contains event subscribers for codeunit 900 "Assembly-Post".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407888 "BET FN C900AssemblyPostEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly-Post", OnBeforePostItemConsumption, '', false, false)]
    local procedure AssemblyPost_OnBeforePostItemConsumption(var AssemblyHeader: Record "Assembly Header"; var AssemblyLine: Record "Assembly Line"; var ItemJournalLine: Record "Item Journal Line")
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        // [cronus-object-functions]Fill fashion fields incodeunit 900 "Assembly-Post" PostItemConsumption().
        AssemblyLineFunctions_LC.FillFNFieldsInPostItemConsumption(AssemblyHeader, AssemblyLine, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Assembly-Post", OnAfterCreateItemJnlLineFromAssemblyHeader, '', false, false)]
    local procedure AssemblyPost_OnAfterCreateItemJnlLineFromAssemblyHeader(var ItemJournalLine: Record "Item Journal Line"; AssemblyHeader: Record "Assembly Header")
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        // [cronus-object-functions]Fill fashion fields incodeunit 900 "Assembly-Post" PostItemOutput().
        AssemblyLineFunctions_LC.FillFNFieldsInPostItemOutput(ItemJournalLine, AssemblyHeader);
    end;
}


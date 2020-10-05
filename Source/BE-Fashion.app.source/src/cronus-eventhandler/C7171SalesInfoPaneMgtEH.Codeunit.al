/// <summary>
/// Codeunit contains event subscribers for codeunit 7171 "Sales Info-Pane Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407906 "C_7171_SalesInfoPaneMgt_EH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Info-Pane Management", 'OnBeforeLookupItem', '', false, false)]
    local procedure OnBeforeLookupItem_FN(var SalesLine: Record "Sales Line"; Item: Record Item; var IsHandled: Boolean)
    var
        SalesInfoPaneFNMgt_LC: Codeunit "SalesInfo-Pane FN Mgt.";
    begin
        // [cronus-object-functions] Item Details öffnen.
        SalesInfoPaneFNMgt_LC.LookupItem_FN(SalesLine, Item, IsHandled);
    end;
}


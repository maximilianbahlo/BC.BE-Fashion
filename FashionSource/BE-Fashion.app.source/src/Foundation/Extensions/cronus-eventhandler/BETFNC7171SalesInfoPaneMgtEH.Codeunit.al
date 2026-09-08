/// <summary>
/// Codeunit contains event subscribers for codeunit 7171 "Sales Info-Pane Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407906 "BET FN C7171SalesInfoPaneMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Info-Pane Management", OnBeforeLookupItem, '', false, false)]
    local procedure SalesInfoPaneManagement_OnBeforeLookupItem(var SalesLine: Record "Sales Line"; Item: Record Item; var IsHandled: Boolean)
    var
        SalesInfoPaneFNMgt_LC: Codeunit "BET FN Sales Info Pane FN Mgt";
    begin
        // [cronus-object-functions] Item Details öffnen.
        SalesInfoPaneFNMgt_LC.LookupItem_FN(SalesLine, Item, IsHandled);
    end;
}


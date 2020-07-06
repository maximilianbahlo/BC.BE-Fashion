codeunit 5407906 "C_7171_SalesInfo-PaneMgt._EH"
{
    // beterna KWE 22.07.2019 - angelegt
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnBeforeLookupItem_FN nach Upgrade auf BC140CU3 angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Info-Pane Management", 'OnBeforeLookupItem', '', false, false)]
    local procedure OnBeforeLookupItem_FN(var SalesLine: Record "Sales Line"; Item: Record Item; var IsHandled: Boolean)
    var
        SalesInfoPaneFNMgt_LC: Codeunit "SalesInfo-Pane FN Mgt.";
    begin
        // beterna KWE 22.07.2019
        // Item Details öffnen
        SalesInfoPaneFNMgt_LC.LookupItem_FN(SalesLine, Item, IsHandled);
    end;
}


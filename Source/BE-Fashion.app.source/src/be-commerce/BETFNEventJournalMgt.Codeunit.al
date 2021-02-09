/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407551 "BET FN Event Journal Mgt"
{

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Creates a single HTTP request entry based on a webshop change queue entry.
    /// </summary>
    procedure CreateHTTPRequestEntry(WSChangeQueue_PT: Record "BET FN WS Change Queue"; URL_P: Text[1024]; Response_L: Text[10]; HttpResponseMessage: HttpResponseMessage)
    var
        HTTPRequestEventJournal_LT: Record "BET FN HTTP Request Entry";
    begin
        HTTPRequestEventJournal_LT.Init();
        HTTPRequestEventJournal_LT."URL" := URL_P;
        HTTPRequestEventJournal_LT."WS Change Queue Entry No." := WSChangeQueue_PT."Entry No.";
        HTTPRequestEventJournal_LT."Endpoint Response" := Response_L;
        HTTPRequestEventJournal_LT."HTTP Status Code" := HttpResponseMessage.HttpStatusCode;
        HTTPRequestEventJournal_LT."HTTP Status Successful" := HttpResponseMessage.IsSuccessStatusCode();
        OnBeforeInsertHTTPRequestEntry(WSChangeQueue_PT, URL_P, Response_L, HttpResponseMessage, HTTPRequestEventJournal_LT);
        HTTPRequestEventJournal_LT.Insert();
        OnAfterInsertHTTPRequestEntry(WSChangeQueue_PT, URL_P, Response_L, HttpResponseMessage, HTTPRequestEventJournal_LT);
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeInsertHTTPRequestEntry(WSChangeQueue: Record "BET FN WS Change Queue"; URL: Text[1024]; Response: Text[10]; HttpResponseMessage: HttpResponseMessage; var HTTPRequestEventJournal: Record "BET FN HTTP Request Entry");
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterInsertHTTPRequestEntry(WSChangeQueue: Record "BET FN WS Change Queue"; URL: Text[1024]; Response: Text[10]; HttpResponseMessage: HttpResponseMessage; HTTPRequestEventJournal: Record "BET FN HTTP Request Entry");
    begin
    end;
}


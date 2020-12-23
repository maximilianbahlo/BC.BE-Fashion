/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407550 "BET FN WS Import Error Mgt"
{
    // Fashion [be-commerce]
    // 
    // TODO NotificationTemplateHeader_LT ist nicht in DEMO vorhanden!!!!


    trigger OnRun()
    begin
        SendErrorMessage();
    end;

    [Scope('OnPrem')]
    procedure SendErrorMessage()
    var
        NotificationTemplateHeader_LT: Record "BET FN Notification Tmplt Hdr";
        TempCommentLine_LTT: Record "Comment Line" temporary;
        WebshopDocumentHeader_LT: Record "BET FN WS Document Header";
        WebshopContact_LT: Record "BET FN WS Contact";
        WebshopChannel_LT: Record "BET FN WS Channel";
        RecRef_L: RecordRef;
        SendErrorMessage_L: Boolean;
    begin
        // Fehlerbenachrichtigung wenn Kontakt / oder Auftrag fehlerhaft sind.
        WebshopChannel_LT.Reset();
        WebshopChannel_LT.SetFilter("Error Notification Order/Cont.", '<>%1', '');
        if WebshopChannel_LT.FindSet() then
            repeat
                // Prüfung Aufträge
                Clear(SendErrorMessage_L);
                WebshopDocumentHeader_LT.Reset();
                WebshopDocumentHeader_LT.SetCurrentKey("Has Error", "Error Notification sent", Skip, "Webshop Channel Code");
                WebshopDocumentHeader_LT.SetRange("Has Error", true);
                WebshopDocumentHeader_LT.SetRange("Error Notification sent", false);
                WebshopDocumentHeader_LT.SetRange(Skip, false);
                WebshopDocumentHeader_LT.SetRange("Webshop Channel Code", WebshopChannel_LT.Code);
                if not WebshopDocumentHeader_LT.IsEmpty() then begin
                    WebshopDocumentHeader_LT.ModifyAll("Error Notification sent", true);
                    SendErrorMessage_L := true;
                end;

                // Prüfung Kontakte
                WebshopContact_LT.Reset();
                WebshopContact_LT.SetCurrentKey("Has Error", "Error Notification sent", Skip, "Webshop Channel Code");
                WebshopContact_LT.SetRange("Has Error", true);
                WebshopContact_LT.SetRange("Error Notification sent", false);
                WebshopContact_LT.SetRange(Skip, false);
                WebshopContact_LT.SetRange("Webshop Channel Code", WebshopChannel_LT.Code);
                if not WebshopContact_LT.IsEmpty() then begin
                    WebshopContact_LT.ModifyAll("Error Notification sent", true);
                    SendErrorMessage_L := true;
                end;

                if SendErrorMessage_L then begin
                    Clear(RecRef_L);
                    RecRef_L.GetTable(WebshopChannel_LT);
                    NotificationTemplateHeader_LT.SendNOT(WebshopChannel_LT."Error Notification Order/Cont.", RecRef_L, TempCommentLine_LTT);
                end;
            until WebshopChannel_LT.Next() = 0;
    end;
}


page 5407573 "Webshop Change Queue"
{
    // BE.Commerce

    Caption = 'Webshop Change Queue';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Webshop Change Queue";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Date Time"; "Date Time")
                {
                    Editable = false;
                }
                field(Date; Date)
                {
                }
                field(Time; Time)
                {
                }
                field("Table ID"; "Table ID")
                {
                }
                field(Name; Name)
                {
                }
                field(Request; Request)
                {
                }
                field("Code"; Code)
                {
                }
                field("Code 2"; "Code 2")
                {
                }
                field("Code 3"; "Code 3")
                {
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Sent Count"; "Sent Count")
                {
                }
                field("Last Date Sent"; "Last Date Sent")
                {
                }
                field("Last Time Sent"; "Last Time Sent")
                {
                }
                field(Skip; Skip)
                {
                }
                field(Response; Response)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079215; Notes)
            {
            }
            systempart(Control5079216; Links)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Send Request")
            {
                Caption = 'Send Request';

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "Webshop Change Mgt.";
                    SendRequestAgainQst: Label 'Request is already sent. Send again?';
                begin
                    if ("Sent Count" > 0) then
                        if not Confirm(SendRequestAgainQst) then
                            exit;

                    Clear(WebshopChangeMgt_LC);
                    WebshopChangeMgt_LC.Process(Rec);
                end;
            }
            action("Send marked Requests")
            {
                Caption = 'Send marked Requests';

                trigger OnAction()
                var
                    WebshopChangeQueue_LT: Record "Webshop Change Queue";
                    WebshopChangeMgt_LC: Codeunit "Webshop Change Mgt.";
                    SendMarkedRequestsQst: Label 'Do you want to send all marked and not sent Requests?';
                begin
                    if Confirm(SendMarkedRequestsQst, false) then begin
                        WebshopChangeQueue_LT.Reset();
                        CurrPage.SetSelectionFilter(WebshopChangeQueue_LT);
                        WebshopChangeQueue_LT.SetRange("Sent Count", 0);
                        if WebshopChangeQueue_LT.FindSet() then
                            repeat
                                Clear(WebshopChangeMgt_LC);
                                WebshopChangeMgt_LC.Process(WebshopChangeQueue_LT);
                            until WebshopChangeQueue_LT.Next() = 0;
                    end;
                end;
            }
            separator(Action5079217)
            {
            }
            action("Alle Senden")
            {
                Caption = 'Alle Senden';

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "Webshop Change Mgt.";
                begin
                    WebshopChangeMgt_LC.HandleWebshopChangeQueue(true, '');
                end;
            }
            action("Ignore Request")
            {
                Caption = 'Ignore Request';

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "Webshop Change Mgt.";
                    IgnoreRequestQst: Label 'Request allready sent, ignore anyway?';
                begin
                    if ("Sent Count" > 0) then
                        if not Confirm(IgnoreRequestQst) then
                            exit;
                    Clear(WebshopChangeMgt_LC);
                    WebshopChangeMgt_LC.SetSkipSignAtChangeQueue(Rec, true);
                end;
            }
        }
        area(navigation)
        {
            action("Show Response")
            {
                Caption = 'Show Response';
                Image = ShowWarning;

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "Webshop Change Mgt.";
                begin
                    WebshopChangeMgt_LC.ShowHTTPResponse(Rec);
                end;
            }
        }
    }
}


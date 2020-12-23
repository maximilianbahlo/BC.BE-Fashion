/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407573 "BET FN WS Change Queue"
{
    // [be-commerce]

    ApplicationArea = All;
    Caption = 'Webshop Change Queue';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN WS Change Queue";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Date Time"; "Date Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Time.';
                    Editable = false;
                }
                field(Date; Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                }
                field(Time; Time)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Time.';
                }
                field("Table ID"; "Table ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table ID.';
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field(Request; Request)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Request.';
                }
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Code 2"; "Code 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code 2.';
                }
                field("Code 3"; "Code 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code 3.';
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Sent Count"; "Sent Count")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of times the entry was send.';
                }
                field("Last Date Sent"; "Last Date Sent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Date the entry was Sent.';
                }
                field("Last Time Sent"; "Last Time Sent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Time the entry was sent.';
                }
                field(Skip; Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if entry will be skipped.';
                }
                field(Response; Response)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Response.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079215; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079216; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Send Request")
            {
                ApplicationArea = All;
                Caption = 'Send Request';
                Tooltip = 'Send Request';
                Image = SendElectronicDocument;

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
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
                ApplicationArea = All;
                Caption = 'Send marked Requests';
                Tooltip = 'Send marked Requests';
                Image = SendElectronicDocument;

                trigger OnAction()
                var
                    WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
                    WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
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
                ApplicationArea = All;
                Caption = 'Alle Senden';
                Tooltip = 'Alle Senden';
                Image = SendElectronicDocument;

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
                begin
                    WebshopChangeMgt_LC.HandleWebshopChangeQueue(true, '');
                end;
            }
            action("Ignore Request")
            {
                ApplicationArea = All;
                Caption = 'Ignore Request';
                Tooltip = 'Ignore Request';
                Image = CancelledEntries;

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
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
                ApplicationArea = All;
                Caption = 'Show Response';
                Tooltip = 'Show Response';
                Image = ShowWarning;

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
                begin
                    WebshopChangeMgt_LC.ShowHTTPResponse(Rec);
                end;
            }
        }
    }
}


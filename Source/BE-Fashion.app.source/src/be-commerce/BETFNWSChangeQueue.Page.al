/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407573 "BET FN WS Change Queue"
{

    ApplicationArea = All;
    Caption = 'Webshop Change Queue';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN WS Change Queue";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry is processed.';
                }
                field(Skip; Rec.Skip)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry will be skipped.';
                }
                field("Latest Request Successful"; Rec."Latest Request Successful")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the latest request was successful.';
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                    Editable = false;
                }
                field("Table ID"; Rec."Table ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table ID.';
                    Visible = false;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field(Request; Rec.Request)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Request.';
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Code 2"; Rec."Code 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code 2.';
                }
                field("Code 3"; Rec."Code 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code 3.';
                }
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Sent Count"; Rec."No. of HTTP Requests")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of times the entry was send.';
                }
                field("Last Send Date"; Rec."Last Send Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Date the entry was Sent.';
                }
                field("Last Send Time"; Rec."Last Send Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Time the entry was sent.';
                }
                field("Latest Endpoint Response"; Rec."Latest Endpoint Response")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the latest response.';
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
                    SendRequestAgainQst: Label 'The request has already been sent. Send again?';
                begin
                    if Rec.Processed then
                        if not Confirm(SendRequestAgainQst) then
                            exit;

                    Clear(WebshopChangeMgt_LC);
                    WebshopChangeMgt_LC.Process(Rec, true);
                end;
            }
            action("Send marked Requests")
            {
                ApplicationArea = All;
                Caption = 'Send Requests (Selection)';
                Tooltip = 'Send Requests (Selection)';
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
                        WebshopChangeQueue_LT.SetRange("No. of HTTP Requests", 0);
                        if WebshopChangeQueue_LT.FindSet() then
                            repeat
                                Clear(WebshopChangeMgt_LC);
                                WebshopChangeMgt_LC.Process(WebshopChangeQueue_LT, false);
                            until WebshopChangeQueue_LT.Next() = 0;
                    end;
                end;
            }
            action("Send all")
            {
                ApplicationArea = All;
                Caption = 'Send all unsent Requests';
                Tooltip = 'Send all unsent Requests';
                Image = SendElectronicDocument;

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
                begin
                    WebshopChangeMgt_LC.Run();
                end;
            }
            action("Skip Request")
            {
                ApplicationArea = All;
                Caption = 'Skip Request';
                Tooltip = 'Skip Request';
                Image = CancelledEntries;

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
                    IgnoreRequestQst: Label 'The request has already been sent. Skip anyway?';
                begin
                    if (Rec."No. of HTTP Requests" > 0) then
                        if not Confirm(IgnoreRequestQst) then
                            exit;
                    Rec.LockTable();
                    WebshopChangeMgt_LC.SetSkipSignAtChangeQueue(Rec, true);
                end;
            }
            action("Reset Skip Request")
            {
                ApplicationArea = All;
                Caption = 'Reset Skip Request';
                Tooltip = 'Reset Skip Request';
                Image = ResetStatus;

                trigger OnAction()
                var
                    WebshopChangeMgt_LC: Codeunit "BET FN WS Change Mgt";
                begin
                    Rec.LockTable();
                    WebshopChangeMgt_LC.SetSkipSignAtChangeQueue(Rec, false);
                end;
            }
        }
        area(navigation)
        {
            action("HTTP Request Entries")
            {
                ApplicationArea = All;
                Caption = 'HTTP Request Entries';
                Tooltip = 'HTTP Request Entries';
                RunObject = Page "BET FN HTTP Request Entries";
                RunPageLink = "WS Change Queue Entry No." = FIELD("Entry No.");
                Image = LinkWeb;
            }
        }
    }
}


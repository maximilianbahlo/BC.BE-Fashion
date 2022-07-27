/// <summary>
/// [event-subscription]
/// Modules: 
/// </summary>
table 5079219 "BET FN Event Subscription Buf"
{
    // beterna ZN SKe 29.03.2017 erstellt für DEV.

    Caption = 'Event Subscription Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Indentation Level"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation Level';
        }
        field(3; "Publisher Object Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Publisher Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System,FieldNumber';
            OptionMembers = TableData,"Table",,"Report",,"Codeunit","XMLport",MenuSuite,"Page","Query",System,FieldNumber;
        }
        field(4; "Publisher Object ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Publisher Object ID';
        }
        field(5; "Published Function"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Published Function';
        }
        field(6; Active; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active';
        }
        field(7; "Error Information"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Information';
        }
        field(8; "Subscriber Codeunit ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Subscriber Codeunit ID';
        }
        field(9; "Subscriber Function"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Subscriber Function';
        }
        field(10; "Event Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Event Type';
            OptionCaption = ' ,Trigger,Business,Integration';
            OptionMembers = " ","Trigger",Business,Integration;
        }
        field(11; "Number of Calls"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Number of Calls';
        }
        field(12; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionMembers = "Object",Publisher,Subscriber;
        }
        field(13; "Publisher Object Name"; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = FIELD("Publisher Object Type"),
                                                                           "Object ID" = FIELD("Publisher Object ID")));
            Caption = 'Publisher Object Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Subscriber Object Name"; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Name" WHERE("Object Type" = CONST(Codeunit),
                                                                        "Object ID" = FIELD("Subscriber Codeunit ID")));
            Caption = 'Subscriber Object Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "No. of Publishers"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Publishers';
        }
        field(16; "No. of Subscribers"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Subscribers';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure Create(var EventSubscriptionBuffer_PTT: Record "BET FN Event Subscription Buf" temporary)
    var
        EventSubscription_LT: Record "Event Subscription";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextEntryNo_L: Integer;
    begin
        EventSubscriptionBuffer_PTT.Reset();
        EventSubscriptionBuffer_PTT.DeleteAll();

        EventSubscription_LT.Reset();
        if EventSubscription_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(EventSubscription_LT.Count(), EventSubscription_LT.TableCaption());
            NextEntryNo_L := 1;
            repeat
                DialogMgt_LC.UpdateDialog(0);

                //1. Ebene - Alle Publisher Objekte
                EventSubscriptionBuffer_PTT.Reset();
                EventSubscriptionBuffer_PTT.SetRange("Publisher Object ID", EventSubscription_LT."Publisher Object ID");
                EventSubscriptionBuffer_PTT.SetRange("Publisher Object Type", EventSubscription_LT."Publisher Object Type");
                if EventSubscriptionBuffer_PTT.IsEmpty() then begin
                    EventSubscriptionBuffer_PTT.Init();
                    EventSubscriptionBuffer_PTT."Entry No." := NextEntryNo_L;
                    EventSubscriptionBuffer_PTT."Line Type" := EventSubscriptionBuffer_PTT."Line Type"::Object;
                    EventSubscriptionBuffer_PTT."Indentation Level" := 0;
                    EventSubscriptionBuffer_PTT."Publisher Object ID" := EventSubscription_LT."Publisher Object ID";
                    EventSubscriptionBuffer_PTT."Publisher Object Type" := EventSubscription_LT."Publisher Object Type";

                    EventSubscriptionBuffer_PTT.Insert();
                    NextEntryNo_L := NextEntryNo_L + 1;

                    //2. Ebene - Alle Events für ein Objekt
                    InsertAllPublishers(EventSubscriptionBuffer_PTT, NextEntryNo_L);

                end;

            until EventSubscription_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        EventSubscriptionBuffer_PTT.Reset();
        EventSubscriptionBuffer_PTT.SetCurrentKey("Publisher Object Type", "Publisher Object ID");
    end;

    local procedure InsertAllPublishers(var EventSubscriptionBuffer_PTT: Record "BET FN Event Subscription Buf" temporary; var NextEntryNo_P: Integer)
    var
        EventSubscription_LT: Record "Event Subscription";
        EntryNoToModify_L: Integer;
        NoOfPublishers_L: Integer;
    begin
        //2. Ebene - Alle Publisher eines Objektes

        EntryNoToModify_L := EventSubscriptionBuffer_PTT."Entry No.";

        EventSubscription_LT.Reset();
        EventSubscription_LT.SetRange("Publisher Object ID", EventSubscriptionBuffer_PTT."Publisher Object ID");
        EventSubscription_LT.SetRange("Publisher Object Type", EventSubscriptionBuffer_PTT."Publisher Object Type");
        if EventSubscription_LT.FindSet() then begin
            repeat

                EventSubscriptionBuffer_PTT.Reset();
                EventSubscriptionBuffer_PTT.SetRange("Publisher Object ID", EventSubscription_LT."Publisher Object ID");
                EventSubscriptionBuffer_PTT.SetRange("Publisher Object Type", EventSubscription_LT."Publisher Object Type");
                EventSubscriptionBuffer_PTT.SetRange("Published Function", EventSubscription_LT."Published Function");
                if EventSubscriptionBuffer_PTT.IsEmpty() then begin
                    EventSubscriptionBuffer_PTT.Init();
                    EventSubscriptionBuffer_PTT."Entry No." := NextEntryNo_P;
                    EventSubscriptionBuffer_PTT."Line Type" := EventSubscriptionBuffer_PTT."Line Type"::Publisher;
                    EventSubscriptionBuffer_PTT."Indentation Level" := 1;
                    EventSubscriptionBuffer_PTT."Publisher Object ID" := EventSubscription_LT."Publisher Object ID";
                    EventSubscriptionBuffer_PTT."Publisher Object Type" := EventSubscription_LT."Publisher Object Type";

                    EventSubscriptionBuffer_PTT."Event Type" := GetEventType(EventSubscription_LT);
                    EventSubscriptionBuffer_PTT."Published Function" := EventSubscription_LT."Published Function";
                    EventSubscriptionBuffer_PTT."Number of Calls" := EventSubscription_LT."Number of Calls"; // ?

                    EventSubscriptionBuffer_PTT.Insert();
                    NextEntryNo_P := NextEntryNo_P + 1;
                    NoOfPublishers_L := NoOfPublishers_L + 1;

                    InsertAllSubscribers(EventSubscriptionBuffer_PTT, NextEntryNo_P);

                end;

            until EventSubscription_LT.Next() = 0;
        end;

        EventSubscriptionBuffer_PTT.Get(EntryNoToModify_L);
        EventSubscriptionBuffer_PTT."No. of Publishers" := NoOfPublishers_L;
        EventSubscriptionBuffer_PTT.Modify();
    end;

    local procedure InsertAllSubscribers(var EventSubscriptionBuffer_PTT: Record "BET FN Event Subscription Buf" temporary; var NextEntryNo_P: Integer)
    var
        EventSubscription_LT: Record "Event Subscription";
    begin
        //3. Ebene - Alle Subscriber für einen Publisher

        EventSubscription_LT.Reset();
        EventSubscription_LT.SetRange("Publisher Object ID", EventSubscriptionBuffer_PTT."Publisher Object ID");
        EventSubscription_LT.SetRange("Publisher Object Type", EventSubscriptionBuffer_PTT."Publisher Object Type");
        EventSubscription_LT.SetRange("Published Function", EventSubscriptionBuffer_PTT."Published Function");
        if EventSubscription_LT.FindSet() then begin
            EventSubscriptionBuffer_PTT."No. of Subscribers" := EventSubscription_LT.Count();
            EventSubscriptionBuffer_PTT.Modify();
            repeat

                EventSubscriptionBuffer_PTT.Init();
                EventSubscriptionBuffer_PTT."Entry No." := NextEntryNo_P;
                EventSubscriptionBuffer_PTT."Line Type" := EventSubscriptionBuffer_PTT."Line Type"::Subscriber;
                EventSubscriptionBuffer_PTT."Indentation Level" := 2;
                EventSubscriptionBuffer_PTT."Publisher Object ID" := EventSubscription_LT."Publisher Object ID";
                EventSubscriptionBuffer_PTT."Publisher Object Type" := EventSubscription_LT."Publisher Object Type";

                EventSubscriptionBuffer_PTT."Event Type" := GetEventType(EventSubscription_LT);
                EventSubscriptionBuffer_PTT."Published Function" := EventSubscription_LT."Published Function";
                EventSubscriptionBuffer_PTT."Number of Calls" := EventSubscription_LT."Number of Calls"; // ?
                EventSubscriptionBuffer_PTT."Subscriber Codeunit ID" := EventSubscription_LT."Subscriber Codeunit ID";
                EventSubscriptionBuffer_PTT."Subscriber Function" := EventSubscription_LT."Subscriber Function";
                EventSubscriptionBuffer_PTT.Active := EventSubscription_LT.Active;

                EventSubscriptionBuffer_PTT.Insert();
                NextEntryNo_P := NextEntryNo_P + 1;

            until EventSubscription_LT.Next() = 0;
        end;
    end;

    local procedure GetEventType(var EventSubscription_PT: Record "Event Subscription"): Integer
    var
        TempEventSubscriptionBuffer_LT: Record "BET FN Event Subscription Buf" temporary;
    begin
        case EventSubscription_PT."Event Type" of
            EventSubscription_PT."Event Type"::Business:
                exit(TempEventSubscriptionBuffer_LT."Event Type"::Business);
            EventSubscription_PT."Event Type"::Integration:
                exit(TempEventSubscriptionBuffer_LT."Event Type"::Integration);
            EventSubscription_PT."Event Type"::"Trigger":
                exit(TempEventSubscriptionBuffer_LT."Event Type"::"Trigger");
        end;
    end;
}


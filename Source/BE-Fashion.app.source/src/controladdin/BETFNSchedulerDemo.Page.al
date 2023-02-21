/// <summary>
/// Example page how to use the Scheduler controladdin.
/// Modules: [controladdin]
/// </summary>
page 5079401 "BET FN Scheduler Demo"
{
    PageType = Card;
    UsageCategory = None;
    Editable = false;
    Extensible = false;
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by wiki demo pages.';
    ObsoleteTag = '21.4';

    layout
    {
        area(Content)
        {
            usercontrol(BETADDScheduler; "BET ADD Scheduler")
            {
                ApplicationArea = All;

                trigger OnReady()
                var
                    EventArray: JsonArray;
                    Event_L: JsonObject;
                begin
                    Event_L.Add('title', 'Event 1');
                    Event_L.Add('start', '2021-01-19');
                    Event_L.Add('end', '2021-01-20');
                    EventArray.Add(Event_L);
                    Clear(Event_L);
                    Event_L.Add('title', 'Event 2');
                    Event_L.Add('start', '2021-01-25');
                    Event_L.Add('end', '2021-01-25');
                    EventArray.Add(Event_L);
                    Clear(Event_L);
                    Event_L.Add('title', 'Event 3');
                    Event_L.Add('start', '2021-01-12');
                    Event_L.Add('end', '2021-01-18');
                    EventArray.Add(Event_L);
                    CurrPage.BETADDScheduler.Create();
                    CurrPage.BETADDScheduler.AddEvents(EventArray);
                end;

                trigger OnDateClick(Value: JsonObject)
                var
                    Text: Text;
                    Header: JsonObject;
                begin
                    Value.WriteTo(Text);
                    Message(Text);
                    // Header.Add('start', 'title');
                    // CurrPage.Scheduler.HeaderToolbar(Header);
                end;
            }
        }
    }

    actions
    {
        // area(Processing)
        // {
        //     action(ActionName)
        //     {
        //         ApplicationArea = All;

        //         trigger OnAction()
        //         begin

        //         end;
        //     }
        // }
    }
}

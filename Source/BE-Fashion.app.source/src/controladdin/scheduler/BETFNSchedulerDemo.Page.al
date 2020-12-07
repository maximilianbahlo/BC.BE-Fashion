page 5079401 "BET FN Scheduler Demo"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            usercontrol(Scheduler; "BET FN Scheduler")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    CurrPage.Scheduler.Create();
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
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin

                end;
            }
        }
    }
}
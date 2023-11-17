/// <summary>
/// Example page how to use the TextEditor controladdin.
/// 
/// Modules: [controladdin]
/// </summary>
page 5079417 "BET FN TextEditor Demo"
{
    PageType = Card;
    UsageCategory = None;
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by wiki demo pages.';
    ObsoleteTag = '21.4';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                usercontrol(BETADDTextEditor; "BET ADD TextEditor")
                {

                    trigger OnReady()
                    var
                        Config: JsonObject;
                    begin
                        CurrPage.BETADDTextEditor.Create(Config);
                    end;

                    trigger OnValidate(Text: Text)
                    begin
                        // Implementation
                    end;
                }
            }
        }
    }
}
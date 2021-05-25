/// <summary>
/// Example page how to use the TextEditor controladdin.
/// 
/// Modules: [controladdin]
/// </summary>
page 5079417 "BET FN TextEditor Demo"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                usercontrol(TextEditor; "BET FN TextEditor")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    var
                        Config: JsonObject;
                    begin
                        CurrPage.TextEditor.Create(Config);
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

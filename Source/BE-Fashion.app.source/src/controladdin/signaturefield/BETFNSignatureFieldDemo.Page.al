page 5079400 "BET FN SignatureField Demo"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                usercontrol(SignatureField; "BET FN SignatureField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    begin
                        CurrPage.SignatureField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    begin
                        Message(Value);
                    end;
                }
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
                Caption = 'Save Signature';

                trigger OnAction()
                begin
                    CurrPage.SignatureField.Validate();
                end;
            }
        }
    }
}
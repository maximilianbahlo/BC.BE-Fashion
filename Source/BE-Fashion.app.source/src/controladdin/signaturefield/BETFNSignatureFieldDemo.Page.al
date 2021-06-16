/// <summary>
/// Example page how to use the SignatureField controladdin.
/// 
/// Modules: [controladdin]
/// </summary>
page 5079400 "BET FN SignatureField Demo"
{
    PageType = Document;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                usercontrol(BETADDSignatureField; "BET ADD SignatureField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    begin
                        CurrPage.BETADDSignatureField.Create();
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
            action("Save Signature")
            {
                ApplicationArea = All;
                Caption = 'Save Signature';
                ToolTip = 'Saves the Signature.';
                Image = Save;

                trigger OnAction()
                begin
                    CurrPage.BETADDSignatureField.Validate();
                end;
            }
        }
    }
}

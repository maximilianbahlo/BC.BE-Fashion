/// <summary>
/// Example page how to use the SignatureField controladdin.
/// 
/// Modules: [controladdin]
/// </summary>
page 5079400 "BET FN SignatureField Demo"
{
    PageType = Document;
    UsageCategory = None;
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by wiki demo pages.';
    ObsoleteTag = '21.4';

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                usercontrol(BETADDSignatureField; "BET ADD SignatureField")
                {
                    ApplicationArea = All;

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
namespace BeTerna.Fashion.CRM;

using Microsoft.CRM.Contact;

page 5594168 "Estimated Birthday"
{
    Caption = 'Contact Birthday';
    PageType = Card;
    SourceTable = Contact;
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = false;

    layout
    {
        area(Content)
        {
            group(Birthday)
            {
                Caption = 'Birthday';

                field("BET FN Birthday Day"; Rec."BET FN Birthday Day")
                {
                    BlankZero = true;
                }
                field("BET FN Birthday Month"; Rec."BET FN Birthday Month")
                {
                    BlankZero = true;
                }
                field("BET FN Birthday Year"; Rec."BET FN Birthday Year")
                {
                    BlankZero = true;
                }
            }
        }
    }
}
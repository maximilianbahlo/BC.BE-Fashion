namespace BeTerna.Fashion.CRM;

using Microsoft.CRM.Contact;

pageextension 5079341 "Name Details Ext" extends "Name Details"
{
    layout
    {
        addbefore(Initials)
        {

            field("BET FN Academic Title"; Rec."BET FN Academic Title")
            {
                ApplicationArea = All;
            }
            field("BET FN Noble Title"; Rec."BET FN Noble Title")
            {
                ApplicationArea = All;
            }
            field("BET FN Gender"; Rec."BET FN Gender")
            {
                ApplicationArea = All;
            }
        }
    }
}
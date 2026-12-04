/// <summary>
/// [crm]
/// Extension to add Contact KPI Factbox to Contact Card
/// </summary>
namespace BeTerna.Fashion.CRM;

using Microsoft.CRM.Contact;

pageextension 5079320 "Contact Card KPI Ext" extends "Contact Card"
{
    layout
    {
        addafter("Salutation Code")
        {
            //Fields are grouped individually to control their visibility. Reuses the base page's protected PersonGroupEnabled (Contact Card).

            group("BET FN Academic Title Grp")
            {
                ShowCaption = false;
                Visible = PersonGroupEnabled;

                field("BET FN Academic Title"; Rec."BET FN Academic Title")
                {
                    ApplicationArea = All;
                }
            }
            group("BET FN Noble Title Grp")
            {
                ShowCaption = false;
                Visible = PersonGroupEnabled;

                field("BET FN Noble Title"; Rec."BET FN Noble Title")
                {
                    ApplicationArea = All;
                }
            }
            group("BET FN Gender Grp")
            {
                ShowCaption = false;
                Visible = PersonGroupEnabled;

                field("BET FN Gender"; Rec."BET FN Gender")
                {
                    ApplicationArea = All;
                }
            }
            group("BET FN Birthday Grp")
            {
                ShowCaption = false;
                Visible = PersonGroupEnabled;

                field("BET FN Birthday"; Rec."BET FN Birthday")
                {
                    ApplicationArea = All;
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    var
                        ContactBirthday: Page "Estimated Birthday";
                    begin
                        ContactBirthday.SetRecord(Rec);
                        ContactBirthday.RunModal();
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        addafter(Communication)
        {
            group("BET FN Marketing & CR")
            {
                Caption = 'Marketing & Customer Relationship';

                group("BET FN Block")
                {
                    Caption = 'Block';

                    field("BET FN Block Postal Marketing"; Rec."BET FN Block Postal Marketing")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Block Newsletter Email"; Rec."BET FN Block Newsletter Email")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN Consent")
                {
                    Caption = 'Consent';

                    field("BET FN Consent Newsletter Mail"; Rec."BET FN Consent Newsletter Mail")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Consent Date News Mail"; Rec."BET FN Consent Date News Mail")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Consent Newsletter Post"; Rec."BET FN Consent Newsletter Post")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Consent Date News Post"; Rec."BET FN Consent Date News Post")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Consent Marketing Call"; Rec."BET FN Consent Marketing Call")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Consent Date Mktg Call"; Rec."BET FN Consent Date Mktg Call")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Consent Social Network"; Rec."BET FN Consent Social Network")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Consent Date Social"; Rec."BET FN Consent Date Social")
                    {
                        ApplicationArea = All;
                    }
                }
                //TODO: hidden because bonus objects are not yet included
                // field("BET FN Bonus Points"; Rec."BET FN Bonus Points")
                // {
                //     ApplicationArea = All;

                //     trigger OnDrillDown()
                //     var
                //         ContactBonusEntry: Record "BET FN Contact Bonus Entry";
                //     begin
                //         ContactBonusEntry.SetRange("Contact No.", Rec."No.");
                //         ContactBonusEntry.SetRange(Active, true);
                //         Page.Run(Page::"BET FN Contact Bonus Entries", ContactBonusEntry);
                //     end;
                // }
                // field("BET FN Possible Voucher Value"; Rec."BET FN Possible Voucher Value")
                // {
                //     ApplicationArea = All;

                //     trigger OnDrillDown()
                //     var
                //         ContactBonusEntry: Record "BET FN Contact Bonus Entry";
                //     begin
                //         ContactBonusEntry.SetRange("Contact No.", Rec."No.");
                //         ContactBonusEntry.SetRange(Redeemed, false);
                //         ContactBonusEntry.SetRange(Active, true);
                //         Page.Run(Page::"BET FN Contact Bonus Entries", ContactBonusEntry);
                //     end;
                // }
            }
        }
        //TODO: hidden because bonus objects are not yet included
        // addfirst(factboxes)
        // {
        //     part("BET FN KPIs"; "BET FN KPI Factbox")
        //     {
        //         ApplicationArea = All;
        //         SubPageLink = Enabled = const(true);
        //         UpdatePropagation = Both;
        //     }
        // }

        modify(Type)
        {
            trigger OnAfterValidate()
            begin
                CurrPage.Update(false);
            end;
        }
    }

    actions
    {
        //TODO: hidden because bonus objects are not yet included
        // addlast(navigation)
        // {
        //     action("BET FN Contact Bonus Setup")
        //     {
        //         ApplicationArea = All;
        //         Caption = 'Contact Bonus Setup';
        //         ToolTip = 'Opens the contact bonus setup.';
        //         Image = Setup;

        //         trigger OnAction()
        //         begin
        //             Page.Run(Page::"BET FN Contact Bonus Setup");
        //         end;
        //     }
        // }
    }
    //TODO: hidden because bonus objects are not yet included
    // trigger OnAfterGetCurrRecord()
    // begin
    //     TODO: hidden because bonus objects are not yet included
    //     CurrPage."BET FN KPIs".Page.SetContact(Rec."No.");
    // end;
}

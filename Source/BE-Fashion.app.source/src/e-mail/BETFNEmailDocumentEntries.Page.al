#if ONPREM
/// <summary>
/// [e-mail]
/// Modules: 
/// </summary>
page 5232566 "BET FN Email Document Entries"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'E - Mail Document Entries';
    PageType = List;
    SourceTable = "BET FN Email Document Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                    Visible = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Type Name"; Rec."Source Type Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type Name.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Created At"; Rec."Created At")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field("Created Time"; Rec."Created Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field("Error E-Mail Send"; Rec."Error E-Mail Send")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an error occured while sending the E-Mail.';
                }
                field("E-Mail Sent"; Rec."E-Mail Sent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if E-Mail was sent.';
                }
                field("E-Mail Sent at"; Rec."E-Mail Sent at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies E-Mail sending date.';
                }
                field("E-Mail Sent time"; Rec."E-Mail Sent time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the E-Mail sending time.';
                }
                field("Reset E-Mail Send"; Rec."Reset E-Mail Send")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "E-Mail Sending" is resetted.';
                }
                field("Reset E-Mail Send at"; Rec."Reset E-Mail Send at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the reset date.';
                }
                field("Reset E-Mail Send time"; Rec."Reset E-Mail Send time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the reset time.';
                }
                field("Created Entry Manual"; Rec."Created Entry Manual")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the entry was created manually.';
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Reset Entry")
            {
                ApplicationArea = All;
                Caption = 'Reset Entry';
                Tooltip = 'Reset Entry';
                Image = ResetStatus;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    EMailDocumentEntry_LT: Record "BET FN Email Document Entry";
                    EMailDocumentMgt_LC: Codeunit "BET FN Email Document Mgt";
                begin
                    CurrPage.SetSelectionFilter(EMailDocumentEntry_LT);
                    EMailDocumentMgt_LC.ResetEMailDocumentEntryBatch(EMailDocumentEntry_LT, true);
                end;
            }
            action("Send Entries")
            {
                ApplicationArea = All;
                Caption = 'Send Entries (Selection)';
                Tooltip = 'Send the selected E-Mails';
                Image = SendEmailPDF;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    EMailDocumentEntry_LT: Record "BET FN Email Document Entry";
                    EMailDocumentMgt_LC: Codeunit "BET FN Email Document Mgt";
                begin
                    CurrPage.SetSelectionFilter(EMailDocumentEntry_LT);
                    EMailDocumentMgt_LC.SendEMailDocumentEntryBatch(EMailDocumentEntry_LT, true);
                end;
            }
        }
    }
}
#endif
/// <summary>
/// [email] [document-sending]
/// Modules: [fashion-documents]
/// </summary>
page 5232566 "BET FN Email Document Entries"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Email Document Entries';
    PageType = List;
    SourceTable = "BET FN Email Document Entry";
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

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
                field("Source SystemId"; Rec."Source SystemId")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source SystemId.';
                }
                field("Created At"; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation date.';
                }
                field("Error Email Sent"; Rec."Error Email Sent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if an error occured while sending the email.';
                }
                field("Email Sent"; Rec."Email Sent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the email was sent.';
                }
                field("Email Sent at"; Rec."Email Sent at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the email sending date.';
                }
                field("Email Sent time"; Rec."Email Sent time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the email sending time.';
                }
                field("Reset Email Send"; Rec."Reset Email Send")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if "Email Sending" is resetted.';
                }
                field("Reset Email Send at"; Rec."Reset Email Send at")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the reset date.';
                }
                field("Reset Email Send time"; Rec."Reset Email Send time")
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
        area(Processing)
        {
            action("Reset Entry")
            {
                ApplicationArea = All;
                Caption = 'Reset Entry';
                Tooltip = 'Reset Entry';
                Image = ResetStatus;

                trigger OnAction()
                var
                    BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
                    BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
                begin
                    CurrPage.SetSelectionFilter(BETFNEmailDocumentEntry);
                    BETFNEmailDocumentMgt.ResetEMailDocumentEntryBatch(BETFNEmailDocumentEntry, true);
                end;
            }
            action("Send Entries")
            {
                ApplicationArea = All;
                Caption = 'Send Entries (Selection)';
                Tooltip = 'Send the selected emails';
                Image = SendEmailPDF;

                trigger OnAction()
                var
                    BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
                    BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
                begin
                    CurrPage.SetSelectionFilter(BETFNEmailDocumentEntry);
                    BETFNEmailDocumentMgt.SendEMailDocumentEntryBatch(BETFNEmailDocumentEntry, true);
                end;
            }
        }
        area(Navigation)
        {
            #region [fashion-documents]
            action(BETFNExtDocs)
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef: RecordRef;
                begin
                    RecordRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.OpenDocuments(RecordRef);
                end;
            }
            #endregion [fashion-documents]
            action("Open Source Document")
            {
                ApplicationArea = All;
                Caption = 'Open Source Document';
                Tooltip = 'Open Source Document';
                Image = ShowList;

                trigger OnAction()
                var
                    BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
                begin
                    BETFNEmailDocumentMgt.OpenSourceDocuments(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Reset Entry_Promoted"; "Reset Entry")
                {
                }
                actionref("Send Entries_Promoted"; "Send Entries")
                {
                }
                actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
                {
                }
                actionref("Open Source Document_Promoted"; "Open Source Document")
                {
                }
            }
        }
    }
}
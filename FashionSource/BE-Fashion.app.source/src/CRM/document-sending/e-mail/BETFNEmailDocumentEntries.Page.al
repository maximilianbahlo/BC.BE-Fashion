/// <summary>
/// [email] [document-sending]
/// Modules: [fashion-documents]
/// </summary>
page 5232566 "BET FN Email Document Entries"
{
    AccessByPermission = tabledata "BET FN Email Document Entry" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Email Document Entries';
    PageType = List;
    SourceTable = "BET FN Email Document Entry";
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Extensible = true;
    Permissions = tabledata "BET FN Email Document Entry" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Type Name"; Rec."Source Type Name")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source SystemId"; Rec."Source SystemId")
                {
                    Visible = false;
                }
                field("Created At"; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the creation date.';
                }
                field("Error Email Sent"; Rec."Error Email Sent")
                {
                }
                field("Email Sent"; Rec."Email Sent")
                {
                }
                field("Email Sent at"; Rec."Email Sent at")
                {
                }
                field("Email Sent time"; Rec."Email Sent time")
                {
                }
                field("Reset Email Send"; Rec."Reset Email Send")
                {
                }
                field("Reset Email Send at"; Rec."Reset Email Send at")
                {
                }
                field("Reset Email Send time"; Rec."Reset Email Send time")
                {
                }
                field("Created Entry Manual"; Rec."Created Entry Manual")
                {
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
                Caption = 'Reset Entry';
                ToolTip = 'Reset Entry';
                Image = ResetStatus;

                trigger OnAction()
                var
                    BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
                    BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
                begin
                    CurrPage.SetSelectionFilter(BETFNEmailDocumentEntry);
                    BETFNEmailDocumentMgt.ResetEmailDocumentEntryBatch(BETFNEmailDocumentEntry, true);
                end;
            }
            action("Send Entries")
            {
                Caption = 'Send Entries (Selection)';
                ToolTip = 'Send the selected emails';
                Image = SendEmailPDF;

                trigger OnAction()
                var
                    BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
                    BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
                begin
                    CurrPage.SetSelectionFilter(BETFNEmailDocumentEntry);
                    BETFNEmailDocumentMgt.SendEmailDocumentEntryBatch(BETFNEmailDocumentEntry, true);
                end;
            }
        }
        area(Navigation)
        {
            #region [fashion-documents]
            action(BETFNExtDocs)
            {
                Caption = 'External Documents';
                ToolTip = 'Open the list of attached external documents.';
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
                Caption = 'Open Source Document';
                ToolTip = 'Open Source Document';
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
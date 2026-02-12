/// <summary>
/// [cronus-page-extensions]
/// Modules: [email]
/// </summary>
pageextension 5407812 "BET FN Pstd Sales Cr Memo Ext" extends "Posted Sales Credit Memo"
{
    layout
    {
        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addafter(ActivityLog)
        {
            action("BET FN Create  Mailing Batch")
            {
                ApplicationArea = All;
                Caption = 'Create E-Mail Batch';
                ToolTip = 'Create E-Mail Batch';
                Image = MailAttachment;

                trigger OnAction()
                var
                    BETFNEMailDocumentMgt: Codeunit "BET FN Email Document Mgt";
                begin
                    Clear(BETFNEMailDocumentMgt);
                    BETFNEMailDocumentMgt.CreateAndSendEmailDocumentEntryFromDocument(Database::"Sales Cr.Memo Header", Rec.SystemId);
                end;
            }
        }
        #region [email]
        addlast(navigation)
        {
            action(BETFNEmailDocumentEntries)
            {
                ApplicationArea = All;
                Caption = 'Email Document Entries';
                ToolTip = 'Show the assigned emails for this document.';
                Image = Email;
                RunObject = page "BET FN Email Document Entries";
                RunPageLink = "Source Type" = const(114),
                              "Source SystemId" = field(SystemId);
            }
        }
        #endregion
    }
}

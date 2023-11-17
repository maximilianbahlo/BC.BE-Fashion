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
                ToolTip = 'Specifies the Payment Method Description.';
            }
        }
    }

    actions
    {
        addfirst(processing)
        {
            group("BET FN EDI2")
            {
                Caption = 'EDI';
                action("BET FN Create OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT INVOIC';
                    ToolTip = 'Create OUT INVOIC';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                    begin
                        // BEDAV BL 17.05.2016
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Cr.Memo Header", 0, Rec."No.",
                                        EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                        // ... BEDAV BL 17.05.2016
                    end;
                }
                action("BET FN Mailing Entries")
                {
                    ApplicationArea = All;
                    Caption = 'E - Mail Entries';
                    ToolTip = 'E - Mail Entries';
                    Image = Entries;
                    RunObject = page "BET FN Email Document Entries";
                    RunPageLink = "Source Type" = const(114), "Source SystemId" = field(SystemId);
                }
            }
            group("BET FN EDI")
            {
                Caption = 'EDI';
                action("BET FN OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVOIC';
                    ToolTip = 'OUT INVOIC';
                    Description = 'FN EDI';
                    Image = List;
                    RunObject = page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = const(114),
                                  "Source Subtype" = const(0),
                                  "Source No." = field("No.");
                    RunPageView = sorting("Entry No.");
                }
            }
        }

        moveafter("BET FN Create OUT INVOIC"; Customer)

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
                    EMailDocumentMgt_LC: Codeunit "BET FN Email Document Mgt";
                begin
                    // Fashion BEDAV SF 23.03.16..
                    Clear(EMailDocumentMgt_LC);
                    EMailDocumentMgt_LC.CreateAndSendEmailDocumentEntryFromDocument(Database::"Sales Cr.Memo Header", Rec.SystemId);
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
        addfirst(Category_Process)
        {
            actionref("BET FN Create OUT INVOIC_Promoted"; "BET FN Create OUT INVOIC")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN OUT INVOIC_Promoted"; "BET FN OUT INVOIC")
            {
            }
        }
        #endregion
    }
}

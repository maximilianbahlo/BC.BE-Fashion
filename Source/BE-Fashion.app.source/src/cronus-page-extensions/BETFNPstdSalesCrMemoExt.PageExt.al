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
                Tooltip = 'Specifies the Payment Method Description.';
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
                    Tooltip = 'Create OUT INVOIC';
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
                    Tooltip = 'E - Mail Entries';
                    Image = Entries;
                    RunObject = Page "BET FN Email Document Entries";
                    RunPageLink = "Source Type" = CONST(114), "Source SystemId" = field(SystemId);
                }
            }
            group("BET FN EDI")
            {
                Caption = 'EDI';
                action("BET FN OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVOIC';
                    Tooltip = 'OUT INVOIC';
                    Description = 'FN EDI';
                    Image = List;
                    RunObject = Page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = CONST(114),
                                  "Source Subtype" = CONST(0),
                                  "Source No." = FIELD("No.");
                    RunPageView = SORTING("Entry No.");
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
                Tooltip = 'Create E-Mail Batch';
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
                Tooltip = 'Show the assigned emails for this document.';
                Image = Email;
                RunObject = Page "BET FN Email Document Entries";
                RunPageLink = "Source Type" = CONST(114),
                              "Source SystemId" = FIELD(SystemId);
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

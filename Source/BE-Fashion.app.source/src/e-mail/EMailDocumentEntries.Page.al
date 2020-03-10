page 5232566 "E - Mail Document Entries"
{
    Caption = 'E - Mail Document Entries';
    PageType = List;
    SourceTable = "E - Mail Document Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source Type Name"; "Source Type Name")
                {
                }
                field("Source Subtype"; "Source Subtype")
                {
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                }
                field("Created At"; "Created At")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
                field("Error E-Mail Send"; "Error E-Mail Send")
                {
                }
                field("E-Mail Sent"; "E-Mail Sent")
                {
                }
                field("E-Mail Sent at"; "E-Mail Sent at")
                {
                }
                field("E-Mail Sent time"; "E-Mail Sent time")
                {
                }
                field("Reset E-Mail Send"; "Reset E-Mail Send")
                {
                }
                field("Reset E-Mail Send at"; "Reset E-Mail Send at")
                {
                }
                field("Reset E-Mail Send time"; "Reset E-Mail Send time")
                {
                }
                field("Created Entry Manual"; "Created Entry Manual")
                {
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
                Caption = 'Reset Entry';
                Image = ResetStatus;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    EMailDocumentEntry_LT: Record "E - Mail Document Entry";
                    EMailDocumentMgt_LC: Codeunit "E - Mail Document Mgt.";
                begin
                    CurrPage.SetSelectionFilter(EMailDocumentEntry_LT);
                    EMailDocumentMgt_LC.ResetEMailDocumentEntryBatch(EMailDocumentEntry_LT, true);
                end;
            }
            action("Send Entries")
            {
                Caption = 'Send Entries';
                Image = SendEmailPDF;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    EMailDocumentEntry_LT: Record "E - Mail Document Entry";
                    EMailDocumentMgt_LC: Codeunit "E - Mail Document Mgt.";
                begin
                    CurrPage.SetSelectionFilter(EMailDocumentEntry_LT);
                    EMailDocumentMgt_LC.SendEMailDocumentEntryBatch(EMailDocumentEntry_LT, true);
                end;
            }
        }
    }
}


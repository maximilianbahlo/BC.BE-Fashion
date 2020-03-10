page 5232700 "Posted Gratification Document"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet
    // BEDAV USC 22.09.15 - PageProperty "DeleteAllowed" auf "No" gesetzt (Sharepoint FehlerID 530)

    Caption = 'Posted Gratification Document';
    DataCaptionFields = "No.", Description;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Posted Gratification Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300010)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                    }
                    field(Description; Description)
                    {
                    }
                    field("Evaluation Period"; "Evaluation Period")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("Starting Date"; "Starting Date")
                    {
                    }
                    field("Ending Date"; "Ending Date")
                    {
                    }
                    field("Gratification Type"; "Gratification Type")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                }
                group(Control1117300008)
                {
                    ShowCaption = false;
                    field("Created by"; "Created by")
                    {
                    }
                    field("Creation Date"; "Creation Date")
                    {
                        Editable = false;
                    }
                    field("No. Lines"; "No. Lines")
                    {
                    }
                    field("No. with Gratification"; "No. with Gratification")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("No. without Gratification"; "No. without Gratification")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("Calculated Grat. Amount (LCY)"; "Calculated Grat. Amount (LCY)")
                    {
                    }
                    field("Create Voucher"; "Create Voucher")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                }
            }
            part(SubForm; "Pstd Gratific. Lines Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Contact No.");
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Gratification)
            {
                Caption = 'Gratification';
                action("Gratification Entries")
                {
                    Caption = 'Gratification Entries';
                    Image = Entries;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Gratification Entries";
                    RunPageLink = "Document No." = FIELD("No.");
                }
            }
        }
    }
}


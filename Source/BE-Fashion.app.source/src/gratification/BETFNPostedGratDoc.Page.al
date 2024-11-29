/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5232700 "BET FN Posted Grat Doc"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet
    // BEDAV USC 22.09.15 - PageProperty "DeleteAllowed" auf "No" gesetzt (Sharepoint FehlerID 530)

    ApplicationArea = All;
    UsageCategory = History;
    Caption = 'Posted Gratification Document';
    DataCaptionFields = "No.", Description;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Posted Grat Hdr";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300010)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                    }
                    field(Description; Rec.Description)
                    {
                    }
                    field("Evaluation Period"; Rec."Evaluation Period")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("Starting Date"; Rec."Starting Date")
                    {
                    }
                    field("Ending Date"; Rec."Ending Date")
                    {
                    }
                    field("Gratification Type"; Rec."Gratification Type")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                }
                group(Control1117300008)
                {
                    ShowCaption = false;
                    field("Created by"; Rec."Created by")
                    {
                    }
                    field("Creation Date"; Rec."Creation Date")
                    {
                        Editable = false;
                    }
                    field("No. Lines"; Rec."No. Lines")
                    {
                    }
                    field("No. with Gratification"; Rec."No. with Gratification")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("No. without Gratification"; Rec."No. without Gratification")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                    field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                    {
                    }
                    field("Create Voucher"; Rec."Create Voucher")
                    {
                        Enabled = false;
                        Visible = false;
                    }
                }
            }
            part(SubForm; "BET FN Posted Grat Lns Subp")
            {
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.", "Contact No.");
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            group(Gratification)
            {
                Caption = 'Gratification';
                action("Gratification Entries")
                {
                    Caption = 'Gratification Entries';
                    ToolTip = 'Gratification Entries';
                    Image = Entries;
                    RunObject = page "BET FN Gratification Entries";
                    RunPageLink = "Document No." = field("No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Gratification Entries_Promoted"; "Gratification Entries")
                {
                }
            }
        }
    }
}


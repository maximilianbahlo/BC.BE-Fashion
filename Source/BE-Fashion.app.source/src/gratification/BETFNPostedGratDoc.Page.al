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
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control1117300010)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Evaluation Period"; Rec."Evaluation Period")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Evaluation Period.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Starting Date"; Rec."Starting Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Starting Date.';
                    }
                    field("Ending Date"; Rec."Ending Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Ending Date.';
                    }
                    field("Gratification Type"; Rec."Gratification Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Gratification Type.';
                        Enabled = false;
                        Visible = false;
                    }
                }
                group(Control1117300008)
                {
                    ShowCaption = false;
                    field("Created by"; Rec."Created by")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Created by.';
                    }
                    field("Creation Date"; Rec."Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Date.';
                        Editable = false;
                    }
                    field("No. Lines"; Rec."No. Lines")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No. Lines.';
                    }
                    field("No. with Gratification"; Rec."No. with Gratification")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No. with Gratification.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("No. without Gratification"; Rec."No. without Gratification")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No. without Gratification.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Calculated Grat. Amount (LCY).';
                    }
                    field("Create Voucher"; Rec."Create Voucher")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if a voucher should be created.';
                        Enabled = false;
                        Visible = false;
                    }
                }
            }
            part(SubForm; "BET FN Posted Grat Lns Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Contact No.");
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Gratification Entries';
                    Tooltip = 'Gratification Entries';
                    Image = Entries;
                    RunObject = Page "BET FN Gratification Entries";
                    RunPageLink = "Document No." = FIELD("No.");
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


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
                        ToolTip = 'Specifies the No.';
                    }
                    field(Description; Rec.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                    }
                    field("Evaluation Period"; Rec."Evaluation Period")
                    {
                        ToolTip = 'Specifies the Evaluation Period.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Starting Date"; Rec."Starting Date")
                    {
                        ToolTip = 'Specifies the Starting Date.';
                    }
                    field("Ending Date"; Rec."Ending Date")
                    {
                        ToolTip = 'Specifies the Ending Date.';
                    }
                    field("Gratification Type"; Rec."Gratification Type")
                    {
                        ToolTip = 'Specifies the Gratification Type.';
                        Enabled = false;
                        Visible = false;
                    }
                }
                group(Control1117300008)
                {
                    ShowCaption = false;
                    field("Created by"; Rec."Created by")
                    {
                        ToolTip = 'Specifies the Created by.';
                    }
                    field("Creation Date"; Rec."Creation Date")
                    {
                        ToolTip = 'Specifies the Creation Date.';
                        Editable = false;
                    }
                    field("No. Lines"; Rec."No. Lines")
                    {
                        ToolTip = 'Specifies the No. Lines.';
                    }
                    field("No. with Gratification"; Rec."No. with Gratification")
                    {
                        ToolTip = 'Specifies the No. with Gratification.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("No. without Gratification"; Rec."No. without Gratification")
                    {
                        ToolTip = 'Specifies the No. without Gratification.';
                        Enabled = false;
                        Visible = false;
                    }
                    field("Calculated Grat. Amount (LCY)"; Rec."Calculated Grat. Amount (LCY)")
                    {
                        ToolTip = 'Specifies the Calculated Grat. Amount (LCY).';
                    }
                    field("Create Voucher"; Rec."Create Voucher")
                    {
                        ToolTip = 'Specifies if a voucher should be created.';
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


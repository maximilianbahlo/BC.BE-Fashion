/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5079244 "BET FN Gratification Document"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Gratification Document';
    DataCaptionFields = "No.", Description;
    PageType = Document;
    SourceTable = "BET FN Gratification Header";
    UsageCategory = None;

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
                    field(Status; Rec.Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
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
                group(Control1117300013)
                {
                    ShowCaption = false;
                    field("Created by"; Rec."Created by")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Created by.';
                        Editable = false;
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
                        Tooltip = 'Specifies if Voucher is created.';
                        Enabled = false;
                        Visible = false;
                    }
                }
            }
            part(SubForm; "BET FN Gratification Lns Subp")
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
            group("&Gratification")
            {
                Caption = '&Gratification';
                action("Gratification Steps")
                {
                    ApplicationArea = All;
                    Caption = 'Gratification Steps';
                    Tooltip = 'Gratification Steps';
                    Image = View;
                    RunObject = Page "BET FN Gratification";
                    RunPageLink = Type = CONST(Contact),
                                  Code = FIELD("No.");
                }
            }
            group(Documents)
            {
                Caption = 'Documents';
                action("Posted Gratification Document")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Gratification Document';
                    Tooltip = 'Posted Gratification Document';
                    Image = PostedVoucherGroup;
                    RunObject = Page "BET FN Posted Grat Doc";
                    RunPageLink = "Source Document No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Release';
                Tooltip = 'Release';
                Image = ReleaseDoc;

                trigger OnAction()
                begin
                    Clear(GratificationMgt_GC);
                    GratificationMgt_GC.ReleaseGratificationDoc(Rec);
                end;
            }
            action(Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                Tooltip = 'Reopen';
                Image = ReOpen;

                trigger OnAction()
                begin
                    Clear(GratificationMgt_GC);
                    GratificationMgt_GC.ReopenGratificationDoc(Rec);
                end;
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Create Gratification Detail Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Create Gratification Detail Lines';
                    Tooltip = 'Create Gratification Detail Lines';
                    Image = GetEntries;

                    trigger OnAction()
                    var
                        CreateGratEntry_LR: Report "BET FN Create Grat Ent";
                    begin
                        Rec.TestField(Status, Rec.Status::Open);
                        Rec.TestField("Starting Date");
                        Rec.TestField("Ending Date");
                        Clear(CreateGratEntry_LR);
                        CreateGratEntry_LR.SetGratificationHeader(Rec);
                        CreateGratEntry_LR.RunModal();
                    end;
                }
            }
            group("&Posting")
            {
                Caption = '&Posting';
                action("&Post")
                {
                    ApplicationArea = All;
                    Caption = '&Post';
                    Tooltip = 'Post Gratification Document';
                    Image = Post;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        PostGratification_LC: Codeunit "BET FN Posting Gratification";
                        PostDocumentQst: Label 'Post gratification document %1?', Comment = '%1';
                    begin
                        Clear(PostGratification_LC);
                        if not Confirm(PostDocumentQst, true, Rec."No.") then
                            exit;
                        PostGratification_LC.Run(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Post_Promoted"; "&Post")
                {
                }
                actionref(Release_Promoted; Release)
                {
                }
                actionref(Reopen_Promoted; Reopen)
                {
                }
                actionref("Create Gratification Detail Lines_Promoted"; "Create Gratification Detail Lines")
                {
                }
                actionref("Gratification Steps_Promoted"; "Gratification Steps")
                {
                }
            }
        }
    }

    var
        GratificationMgt_GC: Codeunit "BET FN Gratification Mgt";
}


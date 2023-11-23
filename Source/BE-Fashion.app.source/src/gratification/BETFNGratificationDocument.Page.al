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
    ApplicationArea = All;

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
                    field(Status; Rec.Status)
                    {
                        ToolTip = 'Specifies the Status.';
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
                group(Control1117300013)
                {
                    ShowCaption = false;
                    field("Created by"; Rec."Created by")
                    {
                        ToolTip = 'Specifies the Created by.';
                        Editable = false;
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
                        ToolTip = 'Specifies if Voucher is created.';
                        Enabled = false;
                        Visible = false;
                    }
                }
            }
            part(SubForm; "BET FN Gratification Lns Subp")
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
            group("&Gratification")
            {
                Caption = 'Gratification';
                action("Gratification Steps")
                {
                    Caption = 'Gratification Steps';
                    ToolTip = 'Gratification Steps';
                    Image = View;
                    RunObject = page "BET FN Gratification";
                    RunPageLink = Type = const(Contact),
                                  Code = field("No.");
                }
            }
            group(Documents)
            {
                Caption = 'Documents';
                action("Posted Gratification Document")
                {
                    Caption = 'Posted Gratification Document';
                    ToolTip = 'Posted Gratification Document';
                    Image = PostedVoucherGroup;
                    RunObject = page "BET FN Posted Grat Doc";
                    RunPageLink = "Source Document No." = field("No.");
                }
            }
        }
        area(Processing)
        {
            action(Release)
            {
                Caption = 'Release';
                ToolTip = 'Release';
                Image = ReleaseDoc;

                trigger OnAction()
                begin
                    Clear(GratificationMgt_GC);
                    GratificationMgt_GC.ReleaseGratificationDoc(Rec);
                end;
            }
            action(Reopen)
            {
                Caption = 'Reopen';
                ToolTip = 'Reopen';
                Image = ReOpen;

                trigger OnAction()
                begin
                    Clear(GratificationMgt_GC);
                    GratificationMgt_GC.ReopenGratificationDoc(Rec);
                end;
            }
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Create Gratification Detail Lines")
                {
                    Caption = 'Create Gratification Detail Lines';
                    ToolTip = 'Create Gratification Detail Lines';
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
                Caption = 'Posting';
                action("&Post")
                {
                    Caption = 'Post';
                    ToolTip = 'Post Gratification Document';
                    Image = Post;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    var
                        PostGratification_LC: Codeunit "BET FN Posting Gratification";
                        ConfirmManagement: Codeunit "Confirm Management";
                        PostDocumentQst: Label 'Post gratification document %1?', Comment = '%1';
                    begin
                        Clear(PostGratification_LC);
                        if not ConfirmManagement.GetResponse(StrSubstNo(PostDocumentQst, Rec."No."), true) then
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


page 5079244 "Gratification Document"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Gratification Document';
    DataCaptionFields = "No.", Description;
    PageType = Document;
    SourceTable = "Gratification Header";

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
                    field(Status; Status)
                    {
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
                group(Control1117300013)
                {
                    ShowCaption = false;
                    field("Created by"; "Created by")
                    {
                        Editable = false;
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
            part(SubForm; "Gratification Lines Subform")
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
            group("&Gratification")
            {
                Caption = '&Gratification';
                action("Gratification Steps")
                {
                    Caption = 'Gratification Steps';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page Gratification;
                    RunPageLink = Type = CONST(Contact),
                                  Code = FIELD("No.");
                }
            }
            group(Documents)
            {
                Caption = 'Documents';
                action("Posted Gratification Document")
                {
                    Caption = 'Posted Gratification Document';
                    Image = PostedVoucherGroup;
                    RunObject = Page "Posted Gratification Document";
                    RunPageLink = "Source Document No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            action(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Clear(GratificationMgt_GC);
                    GratificationMgt_GC.ReleaseGratificationDoc(Rec);
                end;
            }
            action(Reopen)
            {
                Caption = 'Reopen';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;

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
                    Caption = 'Create Gratification Detail Lines';
                    Image = GetEntries;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        CreateGratEntry_LR: Report "Create Gratification Entry";
                    begin
                        TestField(Status, Status::Open);
                        TestField("Starting Date");
                        TestField("Ending Date");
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
                    Caption = '&Post';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        PostGratification_LC: Codeunit "Post Gratification";
                        PostDocumentQst: Label 'Post gratification document %1?';
                    begin
                        Clear(PostGratification_LC);
                        if not Confirm(PostDocumentQst, true, "No.") then
                            exit;
                        PostGratification_LC.Run(Rec);
                    end;
                }
            }
        }
    }

    var
        GratificationMgt_GC: Codeunit "Gratification Mgt.";
}


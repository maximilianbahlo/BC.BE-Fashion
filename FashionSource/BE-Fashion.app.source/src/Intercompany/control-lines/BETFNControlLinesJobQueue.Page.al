/// <summary>
/// [control-lines]
/// Modules: 
/// </summary>
page 5232705 "BET FN Control Lines Job Queue"
{
    AccessByPermission = tabledata "BET FN Control Line" = R;
    ApplicationArea = All;
    Caption = 'Control Lines Job Queue';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Control Line";
    UsageCategory = Lists;
    SourceTableTemporary = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Company; Rec.Company)
                {
                }
                field("JobQueue Total"; Rec."JobQueue Total")
                {
                    trigger OnDrillDown()
                    begin
                        JobQueueEntry.Reset();

                        Clear(RecordRef);
                        RecordRef.GetTable(JobQueueEntry);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Job Queue Entries", RecordRef);
                    end;
                }
                field("JobQueue Ready"; Rec."JobQueue Ready")
                {
                    Style = Favorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    begin
                        JobQueueEntry.Reset();
                        JobQueueEntry.SetRange(Status, JobQueueEntry.Status::Ready);

                        Clear(RecordRef);
                        RecordRef.GetTable(JobQueueEntry);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Job Queue Entries", RecordRef);
                    end;
                }
                field("JobQueue In Process"; Rec."JobQueue In Process")
                {
                    trigger OnDrillDown()
                    begin
                        JobQueueEntry.Reset();
                        JobQueueEntry.SetRange(Status, JobQueueEntry.Status::"In Process");

                        Clear(RecordRef);
                        RecordRef.GetTable(JobQueueEntry);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Job Queue Entries", RecordRef);
                    end;
                }
                field("JobQueue Error"; Rec."JobQueue Error")
                {
                    Style = Unfavorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    begin
                        JobQueueEntry.Reset();
                        JobQueueEntry.SetRange(Status, JobQueueEntry.Status::Error);

                        Clear(RecordRef);
                        RecordRef.GetTable(JobQueueEntry);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Job Queue Entries", RecordRef);
                    end;
                }
                field("JobQueue On Hold"; Rec."JobQueue On Hold")
                {
                    trigger OnDrillDown()
                    begin
                        JobQueueEntry.Reset();
                        JobQueueEntry.SetRange(Status, JobQueueEntry.Status::"On Hold");

                        Clear(RecordRef);
                        RecordRef.GetTable(JobQueueEntry);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Job Queue Entries", RecordRef);
                    end;
                }
                field("JobQueue Finished"; Rec."JobQueue Finished")
                {
                    Style = Favorable;
                    StyleExpr = true;
                    trigger OnDrillDown()
                    begin
                        JobQueueEntry.Reset();
                        JobQueueEntry.SetRange(Status, JobQueueEntry.Status::Finished);

                        Clear(RecordRef);
                        RecordRef.GetTable(JobQueueEntry);
                        BETFNControlLinesMgt.CreateURL(Rec.Company, ObjectType::Page, Page::"Job Queue Entries", RecordRef);
                    end;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079200; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Update View")
            {
                Caption = 'Update View';
                ToolTip = 'Update View';
                Image = Recalculate;

                trigger OnAction()
                begin
                    Rec.CreateJobQueueControlLines(Rec, true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action("Controll Line Company Setup")
            {
                Caption = 'Controll Line Company Setup';
                ToolTip = 'Controll Line Company Setup';
                Image = SetupLines;
                RunObject = page "BET FN Control Line Co Setup";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref("Update View_Promoted"; "Update View")
                {
                }
            }
        }
    }
    var
        JobQueueEntry: Record "Job Queue Entry";
        BETFNControlLinesMgt: Codeunit "BET FN ControlLines Mgt";
        RecordRef: RecordRef;

    trigger OnOpenPage()
    begin
        Rec.CreateJobQueueControlLines(Rec, true);
    end;
}


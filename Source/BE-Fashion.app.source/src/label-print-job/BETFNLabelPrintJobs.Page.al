/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
page 5079320 "BET FN Label Print Jobs"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Label Print Jobs';
    CardPageID = "BET FN Label Print Job";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Label Print Job Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the Label Print Job according to the specific number series.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the related document was created.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the document is open, has been released to the next stage of processing or has already been printed.';
                }
                field("Label Type"; Rec."Label Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code of the label type used in the label print job.';
                }
                field("Label Type Description"; Rec."Label Type Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the label type used in the label print job.';
                    Visible = false;
                }
                field("Printer Name"; Rec."Printer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the printer that the user will be allowed to use or on which the labels will be printed.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the source document that the label print job originates from.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location of the source document or the location or the location where the label print job is used for.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079215; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079216; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Release and Print All Jobs")
            {
                ApplicationArea = All;
                Image = Print;
                Caption = 'Release and print all jobs';
                ToolTip = 'Release and print all jobs.';
                Visible = TabletActionVisible;

                trigger OnAction()
                begin
                    ReleaseAndPrintAllJobs();
                end;
            }
        }
        area(Promoted)
        {
            actionref("Release and Print All Jobs_Promoted"; "Release and Print All Jobs")
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();

        SetTabletActionVisible();
    end;

    var
        TabletActionVisible: Boolean;

    /// <summary>
    /// Check if BE-Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    local procedure ReleaseAndPrintAllJobs()
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
        CreatePrintJobsQst: Label 'Do you want to release and print %1 label print jobs?', Comment = '%1 = No. of label print jobs';
    begin
        BETFNLabelPrintJobHeader.CopyFilters(Rec);
        BETFNLabelPrintJobHeader.SetFilter(Status, '%1|%2' , BETFNLabelPrintJobHeader.Status::Open, BETFNLabelPrintJobHeader.Status::Released);
        if Confirm(CreatePrintJobsQst, false, BETFNLabelPrintJobHeader.Count) then
            if BETFNLabelPrintJobHeader.FindSet(true, false) then
                repeat
                    if BETFNLabelPrintJobHeader.Status = BETFNLabelPrintJobHeader.Status::Open then
                        BETFNLabelPrintJobMgt.Release(BETFNLabelPrintJobHeader, true);
                    BETFNLabelPrintJobMgt.PrintLabels(BETFNLabelPrintJobHeader, true);
                    Commit();
                until BETFNLabelPrintJobHeader.Next() = 0;
    end;

    procedure SetTabletActionVisible()
    var
        ClientTypeManagement: Codeunit "Client Type Management";
    begin
        TabletActionVisible := false;
        if ClientTypeManagement.GetCurrentClientType() = ClientType::Tablet then
            TabletActionVisible := true;
    end;
}


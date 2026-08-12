/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
page 5079320 "BET FN Label Print Jobs"
{
    AccessByPermission = tabledata "BET FN Label Print Job Header" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Label Print Jobs';
    CardPageId = "BET FN Label Print Job";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Label Print Job Header";
    Extensible = true;
    Permissions = tabledata "BET FN Label Print Job Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Label Type"; Rec."Label Type")
                {
                }
                field("Label Type Description"; Rec."Label Type Description")
                {
                    Visible = false;
                }
                field("Printer Name"; Rec."Printer Name")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079215; Notes)
            {
            }
            systempart(Control5079216; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Release and Print All Jobs")
            {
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
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        SetTabletActionVisible();
    end;

    var
        TabletActionVisible: Boolean;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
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
        ConfirmManagement: Codeunit "Confirm Management";
        CreatePrintJobsQst: Label 'Do you want to release and print %1 label print jobs?', Comment = '%1 = No. of label print jobs';
    begin
        BETFNLabelPrintJobHeader.CopyFilters(Rec);
        BETFNLabelPrintJobHeader.SetFilter(Status, '%1|%2', BETFNLabelPrintJobHeader.Status::Open, BETFNLabelPrintJobHeader.Status::Released);
        if ConfirmManagement.GetResponse(StrSubstNo(CreatePrintJobsQst, BETFNLabelPrintJobHeader.Count()), false) then
            if BETFNLabelPrintJobHeader.FindSet(true) then
                repeat
                    if BETFNLabelPrintJobHeader.Status = BETFNLabelPrintJobHeader.Status::Open then
                        BETFNLabelPrintJobMgt.Release(BETFNLabelPrintJobHeader, true);
                    BETFNLabelPrintJobMgt.PrintLabels(BETFNLabelPrintJobHeader, true);
                    Commit(); // persist the posted changes before printing the document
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


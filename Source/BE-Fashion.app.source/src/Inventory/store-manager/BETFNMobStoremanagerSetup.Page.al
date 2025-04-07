/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5407542 "BET FN Mob Storemanager Setup"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "BET FN Mob Storemanager Setup";
    Caption = 'Mobile Storemanager Setup';
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Contact Statistic Source Type"; Rec."Contact Statistic Source Type")
                {
                }
                field("Default Label Type"; Rec."Default Label Type")
                {
                }
                field("Allow Pr. Ship. Lbl Pb./Rest."; Rec."Allow Pr. Ship. Lbl Pb./Rest.")
                {
                }
                field("Type of sorting"; Rec."Type of Sorting")
                {
                }
                field("Show Inventory"; Rec."Show Inventory")
                {
                    Visible = false;
                    Editable = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#26677 Pending - field will be reomved in future updates';
                    ObsoleteTag = '22.2';
                }
                field("Price Notif. auto complete"; Rec."Price Notif. auto complete")
                {
                }
            }

            group("Date formulas for cues")
            {
                Caption = 'Date formulas for cues';

                field("Price Mgt Compl Date Formula"; Rec."Price Mgt Compl Date Formula")
                {
                }
                field("Pull Backs Compl Date Formula"; Rec."Pull Backs Compl Date Formula")
                {
                }
                field("Restacking Compl Date Formula"; Rec."Restacking Compl Date Formula")
                {
                }
                field("Rejected Items Date Formula"; Rec."Rejected Items Date Formula")
                {
                }
                field("ItemRequest Compl Date Formula"; Rec."ItemRequest Compl Date Formula") { }
            }
            group("Job Queues Group")
            {
                Caption = 'Job Queues';

                field("Delete Old Docs"; Rec."Delete Old and Empty Docs")
                {
                    trigger OnValidate()
                    var
                        JobQueueEntry: Record "Job Queue Entry";
                        JobQueueNotFounMsg: Label 'Job Queue Not Found!';
                    begin
                        if (Rec."Delete Old and Empty Docs") and (Rec."Go To Job Queue" <> '') then
                            if JobQueueEntry.FindJobQueueEntry(JobQueueEntry."Object Type to Run"::Codeunit, Codeunit::"BET FN Del Old Docs With No Ln") then
                                Rec."Go To Job Queue" := CopyStr(JobQueueEntry.Description, 1, 250)
                            else
                                Rec."Go To Job Queue" := JobQueueNotFounMsg;
                    end;
                }
                group("Delete Old Docs Group")
                {
                    ShowCaption = false;
                    Visible = Rec."Delete Old and Empty Docs";
                    field("Go To Job Queue"; Rec."Go To Job Queue")
                    {
                        Caption = 'Go To Job Queue: ';
                        Editable = false;
                        DrillDown = true;

                        trigger OnDrillDown()
                        var
                            JobQueueEntry: Record "Job Queue Entry";
                            JobQueueEntryCard: Page "Job Queue Entry Card";
                        begin
                            if JobQueueEntry.FindJobQueueEntry(JobQueueEntry."Object Type to Run"::Codeunit, Codeunit::"BET FN Del Old Docs With No Ln") then begin
                                JobQueueEntryCard.SetTableView(JobQueueEntry);
                                JobQueueEntryCard.RunModal()
                            end;
                        end;
                    }
                    field("Delete Old Docs Date Formula"; Rec."Delete Old Docs Date Formula")
                    {
                    }
                }
            }
            group("Cue Visibilities")
            {
                Caption = 'Cue Visibilities';
                field("Show Warehouse Receipt tiles"; Rec."Show Warehouse Receipt tiles")
                {
                }
                field("Show Transfer Order tiles"; Rec."Show Transfer Order tiles")
                {
                }
                field("Show Scan Check WR tiles"; Rec."Show Scan Check WR tiles")
                {
                }
                field("Show Scan Check TO tiles"; Rec."Show Scan Check TO tiles")
                {
                }
                field("Show Item Request tiles"; Rec."Show Item Request tiles")
                {
                }
                field("Show Price Mgt tiles"; Rec."Show Price Mgt tiles")
                {
                }
                field("Show Print Jobs tiles"; Rec."Show Print Jobs tiles")
                {
                }
                field("Show Pull Back tiles"; Rec."Show Pull Back tiles")
                {
                }
                field("Show Restacking tiles"; Rec."Show Restacking tiles")
                {
                }
                field("Show Multi-Channel tiles"; Rec."Show Multi-Channel tiles")
                {
                }
            }
            group("Action Visibilities")
            {
                Caption = 'Action Visibilities';

                field("Show Item Actions"; Rec."Show Item Actions")
                {
                }
                field("Show Contact Actions"; Rec."Show Contact Actions")
                {
                }
                field("Show Document Actions"; Rec."Show Document Actions")
                {
                }
                field("Show Multi-Channel Actions"; Rec."Show Multi-Channel Actions")
                {
                }
                field("Show Setup"; Rec."Show Setup")
                {
                }
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            action("Open Fashion Setup")
            {
                Caption = 'Open Fashion Setup';
                ToolTip = 'Open the Fashion Setup page for further setups.';
                Image = Setup;
                RunObject = page "BET FN Fashion Setup";
            }
            action("Open Warehouse Employee")
            {
                Caption = 'Open Warehouse Employee';
                ToolTip = 'Open the Warehouse Employee page for further setups.';
                Image = Employee;
                RunObject = page "Warehouse Employees";
            }
            action("Open Item Request Setup")
            {
                Caption = 'Open Item Request Setup';
                ToolTip = 'Open the Item Request Setup for further setups.';
                Image = Setup;
                RunObject = page "BET FN Item Request Setup";
            }
            action("Open User Setup")
            {
                Caption = 'Open User Setup';
                ToolTip = 'Open the User Setup for further setups.';
                Image = Setup;
                RunObject = page "User Setup";
            }
            action("Open Transfer Routes")
            {
                Caption = 'Open Transfer Routes';
                ToolTip = 'Open the Transfer Routes for further setups.';
                Image = Setup;
                RunObject = page "Transfer Routes";
            }
            action("Open Locations")
            {
                Caption = 'Open Locations';
                ToolTip = 'Open the Locations for further setups.';
                Image = Warehouse;
                RunObject = page "Location List";
            }
            action("Open Scan Check Setup")
            {
                Caption = 'Open Scan Check Setup';
                ToolTip = 'Open the Scan Check Setup for further setups.';
                Image = Setup;
                RunObject = page "BET FN Scan Check Source Tabs";
            }
        }
        area(Promoted)
        {
            group("Navigation to Setup")
            {
                Caption = 'Navigation';
                actionref("Open Fashion Setup_Promoted"; "Open Fashion Setup") { }
                actionref("Open User Setup_Promoted"; "Open User Setup") { }
                actionref("Open Item Request Setup_Promoted"; "Open Item Request Setup") { }
                actionref("Open Warehouse Employee_Promoted"; "Open Warehouse Employee") { }
                actionref("Open Transfer Routes_Promoted"; "Open Transfer Routes") { }
                actionref("Open Locations_Promoted"; "Open Locations") { }
                actionref("Open Scan Check Setup_Promoted"; "Open Scan Check Setup") { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
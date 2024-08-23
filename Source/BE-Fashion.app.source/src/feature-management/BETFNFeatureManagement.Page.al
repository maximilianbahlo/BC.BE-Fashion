/// <summary>
/// [feature-management]
/// </summary>
page 5407578 "BET FN Feature Management"
{
    PageType = List;
    Caption = 'BE-terna Fashion Feature Management';
    ApplicationArea = All;
    UsageCategory = Administration;
    AdditionalSearchTerms = 'new features,feature key,opt in,turn off features,enable features,early access,preview';
    SourceTable = "BET FN Feature Key";
    InsertAllowed = false;
    DeleteAllowed = false;
    LinksAllowed = false;
    Extensible = false;
    Permissions = tabledata "BET FN Feature Key" = rm,
                  tabledata "BET FN Feature Data Update Sts" = r;

    layout
    {
        area(Content)
        {
            repeater(FeatureKeys)
            {
                field(FeatureDescription; Rec.Description)
                {
                    Caption = 'Feature';
                    ToolTip = 'The name of the new capability or change in design.';
                    Editable = false;
                }
                field(LearnMore; LearnMoreLbl)
                {
                    ShowCaption = false;
                    Editable = false;
                    Caption = 'Learn more';
                    ToolTip = 'View a detailed description of new capabilities and behaviors that are available when the feature is enabled (opens in a new tab).';

                    trigger OnDrillDown()
                    begin
                        Hyperlink(Rec."Learn More Link");
                    end;
                }
                field(EnabledFor; Rec.Enabled)
                {
                    Caption = 'Enabled';
                    ToolTip = 'Specifies whether the feature is enabled or not.';
                    Editable = (not Rec."Is One Way") or (Rec.Enabled = Rec.Enabled::Disabled);
                    ;
                    StyleExpr = EnabledForStyle;

                    trigger OnValidate()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        Confirmed: Boolean;
                    begin
                        case Rec.Enabled of
                            Rec.Enabled::Disabled:
                                begin
                                    if Rec."Is One Way" then
                                        Error(OneWayAlreadyEnabledErr);

                                    // publisher for customer projects
                                    BETFNFeatureMgtFacade.OnAfterFeatureDisableConfirmed(Rec);

                                    // function that handles disabled fashion features
                                    BETFNFeatureKeyMgt.HandleOnAfterFeatureDisableConfirmed(Rec);
                                end;
                            Rec.Enabled::Enabled:
                                begin
                                    if Rec."Is One Way" then
                                        Confirmed := ConfirmManagement.GetResponse(OneWayWarningMsg, false)
                                    else
                                        Confirmed := true;
                                    if not Confirmed then
                                        Error('');

                                    BETFNFeatureMgtFacade.OnAfterFeatureEnableConfirmed(Rec);

                                    // function that handles enabled fashion features
                                    BETFNFeatureKeyMgt.HandleOnAfterFeatureEnableConfirmed(Rec);

                                    if not BETFNFeatureMgtFacade.Update(BETFNFeatureDataUpdateSts) then
                                        Error('');
                                end;
                        end;
                        UpdateStyle();
                        BETFNFeatureMgtFacade.AfterValidateEnabled(Rec);
                        CurrPage.Update(true);
                    end;
                }
                field(DataUpdateStatus; BETFNFeatureDataUpdateSts."Feature Status")
                {
                    Caption = 'Current Company Status';
                    Editable = false;
                    ToolTip = 'Specifies the status of data update in the current company. Until it is complete the feature is not fully enabled in the current company.';
                    StyleExpr = DataUpdateStype;
                }
                field("Start Date\Time"; BETFNFeatureDataUpdateSts."Start Date/Time")
                {
                    Caption = 'Update Start Date/Time';
                    Editable = false;
                    ToolTip = 'Specifies the earliest date and time when the data update task should be run.';
                }
                field("Task Id"; BETFNFeatureDataUpdateSts."Task Id")
                {
                    Visible = false;
                    Editable = false;
                    ToolTip = 'Specifies the id of the scheduled task.';
                }
                field("Session Id"; BETFNFeatureDataUpdateSts."Session Id")
                {
                    Visible = false;
                    Editable = false;
                    ToolTip = 'Specifies the session id where the task is being ran.';
                }
                field("Server Instance ID"; BETFNFeatureDataUpdateSts."Server Instance Id")
                {
                    Visible = false;
                    Editable = false;
                    ToolTip = 'Specifies the service instance id where the task is being ran.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(DataUpdate)
            {
                Caption = 'Data Update';
                action(Schedule)
                {
                    Caption = 'Schedule';
                    ToolTip = 'Schedule or run the data update task in the current or background session.';
                    Image = Planning;
                    Visible = CanSchedule;
                    trigger OnAction()
                    begin
                        BETFNFeatureMgtFacade.Update(BETFNFeatureDataUpdateSts);
                    end;
                }
                action(ShowTaskLog)
                {
                    Caption = 'Show Log';
                    ToolTip = 'Show the error log entry.';
                    Image = Log;
                    Visible = CanShowLog;
                    trigger OnAction()
                    begin
                        BETFNFeatureMgtFacade.OnShowTaskLog(BETFNFeatureDataUpdateSts);
                    end;
                }
                action(CancelScheduling)
                {
                    Caption = 'Cancel Scheduled Job';
                    ToolTip = 'Cancel the scheduled data update task.';
                    Image = Cancel;
                    Visible = CanCancelScheduling;
                    trigger OnAction()
                    begin
                        BETFNFeatureMgtFacade.CancelTask(BETFNFeatureDataUpdateSts, true);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Category4)
            {
                Caption = 'Data Upgrade';

                actionref(Schedule_Promoted; Schedule)
                {
                }
                actionref(ShowTaskLog_Promoted; ShowTaskLog)
                {
                }
                actionref(CancelScheduling_Promoted; CancelScheduling)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        IgnoreFilter: Boolean;
        FeatureIDFilter: Text;
    begin
        if not IgnoreFilter and (FeatureIDFilter <> '') then begin
            Rec.FilterGroup(2);
            Rec.SetFilter(ID, FeatureIDFilter);
            Rec.FilterGroup(0);
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        GetFeatureDataUpdateStatus();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        GetFeatureDataUpdateStatus();
    end;

    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
        BETFNFeatureMgtFacade: Codeunit "BET FN Feature Mgt Facade";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        CanCancelScheduling: Boolean;
        CanSchedule: Boolean;
        CanShowLog: Boolean;
        LearnMoreLbl: Label 'Learn more';
        OneWayAlreadyEnabledErr: Label 'This feature has already been enabled and cannot be disabled.';
        OneWayWarningMsg: Label 'After you enable this feature for all users, you cannot turn it off again. This is because the feature may include changes to your data and may initiate an upgrade of some database tables as soon as you enable it.\\We strongly recommend that you first enable and test this feature on a sandbox environment that has a copy of production data before doing this on a production environment.\\For detailed information about the impact of enabling this feature, you should choose No and use the Learn more link.\\Are you sure you want to enable this feature?';
        DataUpdateStype: Text;
        EnabledForStyle: Text;

    local procedure GetFeatureDataUpdateStatus()
    begin
        BETFNFeatureMgtFacade.GetBETFNFeatureDataUpdateSts(Rec, BETFNFeatureDataUpdateSts);
        UpdateVisibility();
        UpdateStyle();
    end;

    local procedure IsFeatureEnabled(): Boolean;
    begin
        exit(Rec.Enabled = Rec.Enabled::Enabled);
    end;

    local procedure InitActionVisibility()
    begin
        CanSchedule := false;
        CanCancelScheduling := false;
        CanShowLog := false;
    end;

    local procedure UpdateVisibility()
    begin
        InitActionVisibility();
        if BETFNFeatureDataUpdateSts."Data Update Required" and IsFeatureEnabled() then
            UpdateActionsVisibility();
    end;

    local procedure UpdateActionsVisibility();
    begin
        CanSchedule := false;
        CanCancelScheduling := false;
        CanShowLog := false;

        case BETFNFeatureDataUpdateSts."Feature Status" of
            BETFNFeatureDataUpdateSts."Feature Status"::Pending:
                CanSchedule := true;
            BETFNFeatureDataUpdateSts."Feature Status"::Scheduled:
                CanCancelScheduling := true;
            BETFNFeatureDataUpdateSts."Feature Status"::Updating:
                CanShowLog := true;
            BETFNFeatureDataUpdateSts."Feature Status"::Incomplete:
                begin
                    CanSchedule := true;
                    CanShowLog := true;
                end;
            BETFNFeatureDataUpdateSts."Feature Status"::Complete:
                CanShowLog := true;
        end;
    end;

    local procedure UpdateStyle()
    begin
        case Rec.Enabled of
            Rec.Enabled::Enabled:
                case BETFNFeatureDataUpdateSts."Feature Status" of
                    BETFNFeatureDataUpdateSts."Feature Status"::Enabled,
                    BETFNFeatureDataUpdateSts."Feature Status"::Complete:
                        begin
                            EnabledForStyle := 'Favorable';
                            DataUpdateStype := 'Favorable';
                        end;

                    BETFNFeatureDataUpdateSts."Feature Status"::Pending:
                        begin
                            EnabledForStyle := 'Ambiguous';
                            DataUpdateStype := 'Unfavorable';
                        end;
                    BETFNFeatureDataUpdateSts."Feature Status"::Scheduled,
                    BETFNFeatureDataUpdateSts."Feature Status"::Updating:
                        begin
                            EnabledForStyle := 'Ambiguous';
                            DataUpdateStype := 'StrongAccent';
                        end;
                    BETFNFeatureDataUpdateSts."Feature Status"::Incomplete:
                        begin
                            EnabledForStyle := 'Unfavorable';
                            DataUpdateStype := 'Unfavorable';
                        end;
                end;
            Rec.Enabled::Disabled:
                begin
                    EnabledForStyle := 'Subordinate';
                    DataUpdateStype := 'Subordinate';
                end;
        end;
    end;
}
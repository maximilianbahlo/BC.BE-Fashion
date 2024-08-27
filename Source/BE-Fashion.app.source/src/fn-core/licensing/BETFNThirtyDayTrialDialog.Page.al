/// <summary>
/// [fn-core] [licensing]
/// Modules: 
/// </summary>
page 5079302 "BET FN Thirty Day Trial Dialog"
{
    Caption = 'Set up a BE-terna Fashion company';
    PageType = NavigatePage;
    ApplicationArea = "Basic, Suite";

    layout
    {
        area(Content)
        {
            group(Control11)
            {
                ShowCaption = false;
                Visible = FirstStepVisible;
                group("Get started with a free 30-day trial")
                {
                    Caption = 'Try BE-terna Fashion with your own data';
                    InstructionalText = 'Explore the benefits of BE-terna Fashion with your own company data for 30 days.';
                }
                field(Content1Lbl; Content1Lbl)
                {
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;
                }
                field(Content2Lbl; Content2Lbl)
                {
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;
                    Visible = not IsPreview;
                }
                field(Content3Lbl; Content3Lbl)
                {
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;
                }
            }
            group(Control17)
            {
                ShowCaption = false;
                Visible = FinalStepVisible;
                group("We're ready, let's get started")
                {
                    Caption = 'We''re ready, let''s get started';
                    InstructionalText = 'You can keep using the Cronus demo company for evaluation, also when the trial ends. Just go to My Settings and choose the Cronus company.';
                }
                field(Content4Lbl; Content4Lbl)
                {
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;
                }
                field(LinkControl; LinkLbl)
                {
                    Editable = false;
                    MultiLine = false;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    begin
                        Hyperlink(UrlTxt);
                    end;
                }
                field(TermsAndConditionsCheckBox; TermsAndConditionsAccepted)
                {
                    Caption = 'I accept the Terms & Conditions';
                    ToolTip = 'Check this box to accept the Terms & Conditions.';
                }
                field(CreateDemoDataCheckBox; CreateDemoDataCheckBoxValue)
                {
                    Caption = 'Create demo data';
                    ToolTip = 'Create demo data.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionBack)
            {
                Caption = 'Back';
                Enabled = BackActionEnabled;
                Image = PreviousRecord;
                InFooterBar = true;
                //The property 'ToolTip' cannot be empty.
                //ToolTip = '';

                trigger OnAction()
                begin
                    NextStep(true);
                end;
            }
            action(ActionNext)
            {
                Caption = 'Next';
                Enabled = NextActionEnabled;
                Image = NextRecord;
                InFooterBar = true;

                trigger OnAction()
                begin
                    NextStep(false);
                end;
            }
            action(ActionStartTrial)
            {
                Caption = 'Get started';
                Enabled = TermsAndConditionsAccepted;
                Gesture = None;
                Image = Approve;
                InFooterBar = true;
                //The property 'ToolTip' cannot be empty.
                //ToolTip = '';

                trigger OnAction()
                begin
                    StartTrialAction();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Step := Step::Start;
        EnableControls();
        OnIsRunningPreview(IsPreview);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if CloseAction = Action::OK then
            if not TrialWizardCompleted then
                if not ConfirmManagement.GetResponse(AbortTrialQst, false) then
                    Error('');
    end;

    var
        BackActionEnabled: Boolean;
        CreateDemoDataCheckBoxValue: Boolean;
        FinalStepVisible: Boolean;
        FirstStepVisible: Boolean;
        IsPreview: Boolean;
        NextActionEnabled: Boolean;
        TermsAndConditionsAccepted: Boolean;
        TrialWizardCompleted: Boolean;
        AbortTrialQst: Label 'Are you sure that you want to cancel?';
        Content1Lbl: Label 'Use the setups that we provide, and import or create items, customers, and vendors to do things like post invoices or use graphs and reports to analyze your finances.';
        Content2Lbl: Label 'If you decide to subscribe to Business Central, you can continue using the data and setup you create during the trial.';
        Content3Lbl: Label 'Choose Next to learn more about how to get started.';
        Content4Lbl: Label 'Please review the terms and conditions for using Business Central with your own company data.';
        LinkLbl: Label 'View terms & conditions';
        UrlTxt: Label 'https://fashion.help.be-terna.com/', Locked = true;
        Step: Option Start,Finish;

    local procedure EnableControls()
    begin
        ResetControls();

        case Step of
            Step::Start:
                ShowStartStep();
            Step::Finish:
                ShowFinalStep();
        end;
    end;

    local procedure NextStep(Backwards: Boolean)
    begin
        if Backwards then
            Step := Step - 1
        else
            Step := Step + 1;

        EnableControls();
    end;

    local procedure ShowStartStep()
    begin
        FirstStepVisible := true;
        BackActionEnabled := false;
    end;

    local procedure ShowFinalStep()
    begin
        FinalStepVisible := true;
        NextActionEnabled := false;
    end;

    local procedure ResetControls()
    begin
        BackActionEnabled := true;
        NextActionEnabled := true;

        FirstStepVisible := false;
        FinalStepVisible := false;
    end;

    local procedure StartTrialAction()
    begin
        TrialWizardCompleted := true;
        CurrPage.Close();
    end;

    /// <summary>
    /// Confirmed.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure Confirmed(): Boolean
    begin
        exit(TermsAndConditionsAccepted and TrialWizardCompleted);
    end;

    /// <summary>
    /// CreateDemoData.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CreateDemoData(): Boolean
    begin
        exit(Confirmed() and CreateDemoDataCheckBoxValue);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsRunningPreview(var isPreview: Boolean)
    begin
    end;
}



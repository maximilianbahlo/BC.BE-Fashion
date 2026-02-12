/// <summary>
/// [fn-core] [licensing]
/// Modules: 
/// </summary>
page 5079302 "BET FN Thirty Day Trial Dialog"
{
    Caption = 'Set up a BE-terna Fashion company';
    PageType = NavigatePage;
    ApplicationArea = Basic, Suite;
    Extensible = true;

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
                field(Content1Lbl; this.Content1Lbl)
                {
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;
                }
                field(Content2Lbl; this.Content2Lbl)
                {
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;
                    Visible = not this.IsPreview;
                }
                field(Content3Lbl; this.Content3Lbl)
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
                field(Content4Lbl; this.Content4Lbl)
                {
                    Editable = false;
                    MultiLine = true;
                    ShowCaption = false;
                }
                field(LinkControl; this.LinkLbl)
                {
                    Editable = false;
                    MultiLine = false;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    begin
                        Hyperlink(this.UrlTxt);
                    end;
                }
                field(TermsAndConditionsCheckBox; this.TermsAndConditionsAccepted)
                {
                    Caption = 'I accept the Terms & Conditions';
                    ToolTip = 'Check this box to accept the Terms & Conditions.';
                }
                field(CreateDemoDataCheckBox; this.CreateDemoDataCheckBoxValue)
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
                    this.NextStep(true);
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
                    this.NextStep(false);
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
                    this.StartTrialAction();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        this.Step := this.Step::Start;
        this.EnableControls();
        this.OnIsRunningPreview(this.IsPreview);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if CloseAction = Action::OK then
            if not this.TrialWizardCompleted then
                if not ConfirmManagement.GetResponse(this.AbortTrialQst, false) then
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
        this.ResetControls();

        case this.Step of
            this.Step::Start:
                this.ShowStartStep();
            this.Step::Finish:
                this.ShowFinalStep();
        end;
    end;

    local procedure NextStep(Backwards: Boolean)
    begin
        if Backwards then
            this.Step := this.Step - 1
        else
            this.Step := this.Step + 1;

        this.EnableControls();
    end;

    local procedure ShowStartStep()
    begin
        this.FirstStepVisible := true;
        this.BackActionEnabled := false;
    end;

    local procedure ShowFinalStep()
    begin
        this.FinalStepVisible := true;
        this.NextActionEnabled := false;
    end;

    local procedure ResetControls()
    begin
        this.BackActionEnabled := true;
        this.NextActionEnabled := true;

        this.FirstStepVisible := false;
        this.FinalStepVisible := false;
    end;

    local procedure StartTrialAction()
    begin
        this.TrialWizardCompleted := true;
        CurrPage.Close();
    end;

    /// <summary>
    /// Confirmed.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure Confirmed(): Boolean
    begin
        exit(this.TermsAndConditionsAccepted and this.TrialWizardCompleted);
    end;

    /// <summary>
    /// CreateDemoData.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure CreateDemoData(): Boolean
    begin
        exit(this.Confirmed() and this.CreateDemoDataCheckBoxValue);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsRunningPreview(var isPreview: Boolean)
    begin
    end;
}



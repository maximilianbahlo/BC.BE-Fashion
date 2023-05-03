/// <summary>
/// Page OLAP Wizard (ID 5232699).
/// [setup]
/// </summary>
page 5407802 "BET FN OLAP Setup Wizard"
{
    Caption = 'BE-OLAP Setup Guide';
    PageType = NavigatePage;
    SourceTable = "BET FN OLAP Setup";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(StandardBanner)
            {
                ShowCaption = false;
                Editable = false;
                Visible = TopBannerVisible and not FinishActionEnabled;
                field(MediaResourcesStandard; MediaResourcesStandard."Media Reference")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
            }
            group(FinishedBanner)
            {
                ShowCaption = false;
                Editable = false;
                Visible = TopBannerVisible and FinishActionEnabled;
                field(MediaResourcesDone; MediaResourcesDone."Media Reference")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
            }

            group(Start)
            {
                Visible = StartVisible;
                group("Welcome to Introduction")
                {
                    Caption = 'Welcome to the BE-OLAP Setup Guide';
                    group("Let's go!")
                    {
                        Caption = 'Let''s go!';
                        InstructionalText = 'The setup guide helps you to setup the BE OLAP tool.';
                    }
                }
            }
            group(Step1)
            {
                Visible = Step1Visible;

                group("Introduction Set Data")
                {
                    Caption = 'Step 1: OLAP Data';
                    group("Set Data")
                    {
                        Caption = 'Would you like to use the default settings for the BE-OLAP?';
                        InstructionalText = 'This is setting the data for the OLAP tool.';
                        field("OLAP Data Settings"; SetDataSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';

                            trigger OnValidate()
                            var
                                BETFNOLAPSetupWizard: Codeunit "BET FN OLAP Setup Wizard";
                            begin
                                BETFNOLAPSetupWizard.SetOLAPData(SetDataSettings, 'Test1', 'This is a test.', 'TEST', 'TEST', 10, 10);
                            end;

                        }
                        field("List ID"; ListID)
                        {
                            Caption = 'Setting List ID';
                            ApplicationArea = All;
                            ToolTip = 'Specifies the List ID';
                        }
                        field(Description; Description)
                        {
                            Caption = 'Setting description';
                            ApplicationArea = All;
                            ToolTip = 'Specifies the description';
                        }
                        field("OLEDB User"; OLEDBUSER)
                        {
                            Caption = 'Setting the OLEDB User';
                            ApplicationArea = All;
                            ToolTip = 'Specifies the OLEDB User';
                        }
                        field("OLEPW User"; OLEPWUSER)
                        {
                            Caption = 'Setting the OLEPW for User.';
                            ApplicationArea = All;
                            ToolTip = 'Specifies the OLEPW for User';
                        }
                        field("Connection Timeout"; ConnectionTimeout)
                        {
                            Caption = 'Setting the connection timeout';
                            ApplicationArea = All;
                            ToolTip = 'Specifies the connecetion timeout';
                        }
                        field("Command Timeout"; CommandTimeout)
                        {
                            Caption = 'Setting the command timeout';
                            ApplicationArea = All;
                            ToolTip = 'Specifies the command timeout';
                        }

                    }
                }
            }
            group(Finish)
            {
                Visible = StepFinalVisible;
                group("That''s it!")
                {
                    Caption = 'That''s it!';
                    InstructionalText = 'Choose Finish to enable the selected default settings with the specified options.';
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(ActionBack)
            {
                ApplicationArea = All;
                Caption = 'Back';
                Enabled = BackActionEnabled;
                Image = PreviousRecord;
                InFooterBar = true;
                trigger OnAction();
                begin
                    NextStep(true);
                end;
            }
            action(ActionNext)
            {
                ApplicationArea = All;
                Caption = 'Next';
                Enabled = NextActionEnabled;
                Image = NextRecord;
                InFooterBar = true;
                trigger OnAction();
                begin
                    NextStep(false);
                end;
            }
            action(ActionFinish)
            {
                ApplicationArea = All;
                Caption = 'Finish';
                Enabled = FinishActionEnabled;
                Image = Approve;
                InFooterBar = true;
                trigger OnAction()
                var
                    GuidedExperience: Codeunit "Guided Experience";
                begin
                    GuidedExperience.CompleteAssistedSetup(ObjectType::Page, Page::"BET FN OLAP Setup Wizard");
                    CurrPage.Close();
                end;
            }
        }
    }

    var
        MediaRepositoryDone: Record "Media Repository";
        MediaRepositoryStandard: Record "Media Repository";
        MediaResourcesDone: Record "Media Resources";
        MediaResourcesStandard: Record "Media Resources";
        BETFNOLAPSetupWizardCodeunit: Codeunit "BET FN OLAP Setup Wizard";
        BackActionEnabled: Boolean;
        CreateOrderTypePurchaseBooleanSettings: Boolean;
        CreateOrderTypeSaleBooleanSettings: Boolean;
        FinishActionEnabled: Boolean;
        CreateLogisticsDefaultSettings: Boolean;
        SetDataSettings: Boolean;
        NextActionEnabled: Boolean;
        ListID: Text[30];
        Description: Text[30];
        OLEDBUSER: Text[30];
        OLEPWUSER: Text[30];
        ConnectionTimeout: Integer;
        CommandTimeout: Integer;
        StartVisible: Boolean;
        Step1Visible: Boolean;
        StepFinalVisible: Boolean;
        TopBannerVisible: Boolean;
        QuitQst: Label 'Do you want to exit and lose all progress?';
        Step: Enum "BET FN OLAP Setup Steps";

    trigger OnInit();
    begin
        LoadTopBanners();
    end;

    trigger OnOpenPage();
    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
    begin
        Rec.Init();
        if BETFNOLAPSetup.Get() then
            Rec.TransferFields(BETFNOLAPSetup);

        Rec.Insert();

        Step := Step::Start;
        EnableControls();
        SetDefaultValues();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        GuidedExperience: Codeunit "Guided Experience";
    begin
        if CloseAction = Action::OK then
            if GuidedExperience.AssistedSetupExistsAndIsNotComplete(ObjectType::Page, Page::"BET FN OLAP Setup Wizard") then
                if not Confirm(QuitQst, false) then
                    Error('');
    end;


    local procedure EnableControls();
    begin
        ResetControls();

        case Step of
            Step::Start:
                ShowStart();
            Step::Step1:
                ShowStep1();
            Step::Final:
                ShowStepFinal();
        end;
    end;

    local procedure NextStep(Backwards: Boolean);
    begin
        if backwards then
            case Step of
                Step::Start:
                    Step := Step::Start;
                Step::Step1:
                    Step := Step::Start;
                Step::Final:
                    Step := Step::Step1;

            end
        else
            case Step of
                Step::Start:
                    Step := Step::Step1;
                Step::Step1:
                    Step := Step::Final;
                Step::Final:
                    Step := Step::Final;
            end;

        EnableControls();
    end;

    local procedure ShowStart();
    begin
        StartVisible := true;

        FinishActionEnabled := false;
        BackActionEnabled := false;
    end;

    local procedure ShowStep1();
    begin
        Step1Visible := true;
    end;

    local procedure ShowStepFinal();
    begin
        StepFinalVisible := true;

        NextActionEnabled := false;
        FinishActionEnabled := true;
    end;

    local procedure ResetControls();
    begin
        FinishActionEnabled := false;
        BackActionEnabled := true;
        NextActionEnabled := true;

        StartVisible := false;
        Step1Visible := false;
        StepFinalVisible := false;
    end;

    local procedure LoadTopBanners();
    begin
        if MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', FORMAT(CurrentClientType())) AND
           MediaRepositoryDone.Get('AssistedSetupDone-NoText-400px.png', FORMAT(CurrentClientType()))
        then
            if MediaResourcesStandard.Get(MediaRepositoryStandard."Media Resources Ref") AND
               MediaResourcesDone.Get(MediaRepositoryDone."Media Resources Ref")
            then
                TopBannerVisible := MediaResourcesDone."Media Reference".HasValue();
    end;

    local procedure SetDefaultValues()
    begin
        SetDataSettings := false;
    end;


}
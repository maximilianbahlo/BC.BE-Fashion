/// <summary>
/// Page Fashion Wizard (ID 5079276).
/// [setup]
/// </summary>
page 5079276 "BET FN Fashion Setup Wizard"
{
    Caption = 'BE-Fashion Setup Guide';
    PageType = NavigatePage;
    SourceTable = "BET FN Fashion Setup";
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
                    Caption = 'Welcome to the BE-Fashion Setup Guide';
                    group("Let's go!")
                    {
                        Caption = 'Let''s go!';
                        InstructionalText = 'The setup guide helps you to setup the company for BE-Fashion.';
                    }
                }
            }
            group(Step1)
            {
                Visible = Step1Visible;

                group("Introduction Master Data")
                {
                    Caption = 'Step 1: Master Data';
                    group("Master Data")
                    {
                        Caption = 'Would you like to use the default settings for the BE-Fashion master data model?';
                        InstructionalText = 'This makes article variants and associated master data such as article hierarchy, brands and seasons mandatory.';
                        field("Master Data Default Settings"; CreateMasterdataDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';

                            trigger OnValidate()
                            begin
                                BETFNFashionSetupWizardCodeunit.CreateMasterDataDefaultSettings(CreateMasterdataDefaultSettings, Rec);
                            end;

                        }
                    }
                }
            }

            group(Step2)
            {
                Visible = Step2Visible;
                group("Introduction Purchase")
                {
                    Caption = 'Step 2: Purchase';
                    group("Purchase")
                    {
                        Caption = 'Would you like to use the default settings for the BE-Fashion purchase module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';
                        field("Purchase Default Settings"; CreatePurchaseDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';

                            trigger OnValidate()
                            begin
                                BETFNFashionSetupWizardCodeunit.CreatePurchaseDefaultSettings(CreatePurchaseDefaultSettings, Rec);
                            end;
                        }
                        field("Purchase Create Order Type"; CreateOrderTypePurchaseBooleanSettings)
                        {
                            Caption = 'Create Order Types';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';

                            trigger OnValidate()
                            begin
                                BETFNFashionSetupWizardCodeunit.CreateOrderTypePurchase(CreateOrderTypePurchaseBooleanSettings);
                            end;
                        }
                    }
                }
            }


            group(Step3)
            {
                Visible = Step3Visible;
                group("Introduction Sales")
                {
                    Caption = 'Step 3: Sales';
                    group("Sales")
                    {
                        Caption = 'Would you like to use the default settings for the BE-Fashion sales module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';

                        field("Sales Default Settings"; CreateSalesDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                BETFNFashionSetupWizardCodeunit.CreateSalesDefaultSettings(CreateSalesDefaultSettings, Rec);
                            end;
                        }
                        field("Sales Create Order Type"; CreateOrderTypeSaleBooleanSettings)
                        {
                            Caption = 'Create Order Types';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                BETFNFashionSetupWizardCodeunit.CreateOrderTypeSales(CreateOrderTypeSaleBooleanSettings);
                            end;

                        }
                    }
                }
            }
            group(Step4)
            {
                Visible = Step4Visible;
                group("Logistics")
                {
                    Caption = 'Step 4: Logistics';
                    group(Log)
                    {
                        Caption = 'Would you like to use the default settings for the BE-Fashion logistics module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';

                        field("Logistic"; CreateLogisticsDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                BETFNFashionSetupWizardCodeunit.CreateLogisticsDefaultSettings(CreateLogisticsDefaultSettings, Rec);
                            end;
                        }
                    }
                }
            }
            group(Step5)
            {
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#26997 - Replaced by Fashion Demo Data app.';
                ObsoleteTag = '22.4';
                group("Demo Data")
                {
                    Caption = 'Step 5: BE-Fashion Demo Data';
                    group("DemoData")
                    {
                        Caption = 'Would you like to create BE-Fashion demo data?';
                        InstructionalText = 'Specific demo data required for the use of BE-Fashion is generated.';

                        field(CreateDemoData; CreateDemoData)
                        {
                            Caption = 'Create BE-Fashion Demo Data';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if BE-Fashion Demo Data will be created.';
                        }
                    }
                }
            }
            group(Step5NoSeries)
            {
                Visible = Step5NoSeriesVisible;
                group("No. Series")
                {
                    Caption = 'Step 5: No. Series';
                    group("NoSeries")
                    {
                        Caption = 'Would you like to create default number series?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';

                        field(CreateDefaultSNoSeries; CreateDefaultSNoSeries)
                        {
                            Caption = 'Create No. Series';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                BETFNFashionSetupWizardCodeunit.CreateDefaultNumberSeries(CreateSalesDefaultSettings, Rec);
                            end;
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
                    StoreBETFNFashionSetup();
                    GuidedExperience.CompleteAssistedSetup(ObjectType::Page, Page::"BET FN Fashion Setup Wizard");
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
        BETFNFashionSetupWizardCodeunit: Codeunit "BET FN Fashion Setup Wizard";
        BackActionEnabled: Boolean;
        CreateOrderTypePurchaseBooleanSettings: Boolean;
        CreateOrderTypeSaleBooleanSettings: Boolean;
        FinishActionEnabled: Boolean;
        CreateLogisticsDefaultSettings: Boolean;
        CreateMasterdataDefaultSettings: Boolean;
        NextActionEnabled: Boolean;
        CreatePurchaseDefaultSettings: Boolean;
        CreateSalesDefaultSettings: Boolean;
        CreateDefaultSNoSeries: Boolean;
        CreateDemoData: Boolean;
        StartVisible: Boolean;
        Step1Visible: Boolean;
        Step2Visible: Boolean;
        Step3Visible: Boolean;
        Step4Visible: Boolean;
        Step5NoSeriesVisible: Boolean;
        StepFinalVisible: Boolean;
        TopBannerVisible: Boolean;
        QuitQst: Label 'Do you want to exit and lose all progress?';
        Step: Option Start,Step1,Step2,Step3,Step4,Step5NoSeries,Final;

    trigger OnInit();
    begin
        LoadTopBanners();
    end;

    trigger OnOpenPage();
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        Rec.Init();
        if BETFNFashionSetup.Get() then
            Rec.TransferFields(BETFNFashionSetup);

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
            if GuidedExperience.AssistedSetupExistsAndIsNotComplete(ObjectType::Page, Page::"BET FN Fashion Setup Wizard") then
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
            Step::Step2:
                ShowStep2();
            Step::Step3:
                ShowStep3();
            Step::Step4:
                ShowStep4();
            Step::Step5NoSeries:
                ShowStep5NoSeries();
            Step::Final:
                ShowStepFinal();
        end;
    end;

    local procedure StoreBETFNFashionSetup();
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then begin
            BETFNFashionSetup.Init();
            BETFNFashionSetup.Insert();
        end;

        BETFNFashionSetup.TransferFields(Rec, false);
        BETFNFashionSetup.Modify(true);
    end;

    local procedure NextStep(Backwards: Boolean);
    begin
        if Backwards then
            Step := Step - 1
        else
            Step := Step + 1;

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

    local procedure ShowStep2();
    begin
        Step2Visible := true;
    end;

    local procedure ShowStep3();
    begin
        Step3Visible := true;
    end;

    local procedure ShowStep4();
    begin
        Step4Visible := true;
    end;

    local procedure ShowStep5NoSeries();
    begin
        Step5NoSeriesVisible := true;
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
        Step2Visible := false;
        Step3Visible := false;
        Step4Visible := false;
        Step5NoSeriesVisible := false;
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
        CreateLogisticsDefaultSettings := false;
        CreateMasterdataDefaultSettings := false;
        CreatePurchaseDefaultSettings := false;
        CreateSalesDefaultSettings := false;
    end;


}
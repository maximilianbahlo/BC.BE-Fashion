/// <summary>
/// Page Fashion Wizard (ID 5079276).
/// [setup]
/// </summary>
page 5079276 "BET FN Fashion Setup Wizard"
{
    Caption = 'BE-terna Fashion Setup Guide';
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
                    Caption = 'Welcome to the BE-terna Fashion Setup Guide';
                    group("Let's go!")
                    {
                        Caption = 'Let''s go!';
                        InstructionalText = 'The setup guide helps you to setup the company for BE-terna Fashion.';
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
                        Caption = 'Would you like to use the default settings for the BE-terna Fashion master data model?';
                        InstructionalText = 'This makes article variants and associated master data such as article hierarchy, brands and seasons mandatory.';
                        field("Master Data Default Settings"; CreateMasterdataDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';

                            trigger OnValidate()
                            begin
                                UseItemHierarchy := CreateMasterdataDefaultSettings;
                                UseFNItemVariant := CreateMasterdataDefaultSettings;
                                UseBrands := CreateMasterdataDefaultSettings;
                                UseColourSeasons := CreateMasterdataDefaultSettings;

                                BETFNFashionSetupWizardCodeunit.CreateMasterDataDefaultSettings(CreateMasterdataDefaultSettings, Rec);
                            end;

                        }
                        field("Create Item Hierarchy"; UseItemHierarchy)
                        {
                            Caption = 'Create Item Hierarchy';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the fashion item hierarchy will be used. This includes using divisions, main waregroups and item categories.';

                            trigger OnValidate()
                            begin
                                if not UseItemHierarchy then
                                    CreateMasterdataDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.CreateFNItemHierarchy(UseItemHierarchy, Rec);
                            end;
                        }
                        field("Use FN Item Variants"; UseFNItemVariant)
                        {
                            Caption = 'Use Fashion Item Variants';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the Fashion Item Variant is used. Each item variant represents a unique combination of a size run, size and colour.';

                            trigger OnValidate()
                            begin
                                if not UseFNItemVariant then
                                    CreateMasterdataDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetUseFNItemVariant(UseFNItemVariant, Rec);
                            end;
                        }
                        field("Brands used"; UseBrands)
                        {
                            Caption = 'Use Brands';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if brands are used in the master data.';

                            trigger OnValidate()
                            begin
                                if not UseBrands then
                                    CreateMasterdataDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetUseBrands(UseBrands, Rec);
                            end;
                        }
                        field("Use Colour Seasons"; UseColourSeasons)
                        {
                            Caption = 'Use Colour Seasons';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if Colour Seasons are used in the master data.';

                            trigger OnValidate()
                            begin
                                if not UseColourSeasons then
                                    CreateMasterdataDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetUseColourSeasons(UseColourSeasons, Rec);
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
                        Caption = 'Would you like to use the default settings for the BE-terna Fashion purchase module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';
                        field("Purchase Default Settings"; CreatePurchaseDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';

                            trigger OnValidate()
                            begin
                                UseOrderTypePurchase := CreatePurchaseDefaultSettings;
                                CheckPOExpRecDate := CreatePurchaseDefaultSettings;
                                CheckPOOrderDate := CreatePurchaseDefaultSettings;
                                CheckPurchDocRetReason := CreatePurchaseDefaultSettings;

                                BETFNFashionSetupWizardCodeunit.CreatePurchaseDefaultSettings(CreatePurchaseDefaultSettings, Rec);
                            end;
                        }
                        field("Purchase Create Order Type"; CreateOrderTypePurchaseBooleanSettings)
                        {
                            Caption = 'Create Order Types';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';
                            Visible = false;
                            ObsoleteState = Pending;
                            ObsoleteReason = '#27531 - Replaced by Fashion Demo Data app.';
                            ObsoleteTag = '22.5';

                            trigger OnValidate()
                            begin
#pragma warning disable AL0432
                                BETFNFashionSetupWizardCodeunit.CreateOrderTypePurchase(CreateOrderTypePurchaseBooleanSettings);
#pragma warning restore AL0432
                            end;
                        }
                        field("Use Order Type (Variable) Pur."; UseOrderTypePurchase)
                        {
                            Caption = 'Use Order Type (Variable)';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if Order Type (Variable) is used.';

                            trigger OnValidate()
                            begin
                                if not UseOrderTypePurchase then
                                    CreatePurchaseDefaultSettings := false;
#pragma warning disable AL0432
                                BETFNFashionSetupWizardCodeunit.SetUseOrderTypePurchase(UseOrderTypePurchase, Rec);
#pragma warning restore AL0432
                            end;
                        }
                        field("Check PO Exp. Rec. Date"; CheckPOExpRecDate)
                        {
                            Caption = 'Check Exp. Receipt Date in Purchase Order';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if Expected Receipt Date is mandatory in Purchase Orders.';

                            trigger OnValidate()
                            begin
                                if not CheckPOExpRecDate then
                                    CreatePurchaseDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetCheckPOExpRecDate(CheckPOExpRecDate, Rec);
                            end;
                        }
                        field("Check PO Order Date"; CheckPOOrderDate)
                        {
                            Caption = 'Check Order Date in Purchase Order';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if Order Date is mandatory in Purchase Orders.';

                            trigger OnValidate()
                            begin
                                if not CheckPOOrderDate then
                                    CreatePurchaseDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetCheckPOOrderDate(CheckPOOrderDate, Rec);
                            end;
                        }
                        field("Check Purch Doc. Ret. Reason"; CheckPurchDocRetReason)
                        {
                            Caption = 'Check Return Reason in Purchase Documents';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if Return Reason Code is mandatory in Purchase Documents.';

                            trigger OnValidate()
                            begin
                                if not CheckPurchDocRetReason then
                                    CreatePurchaseDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetCheckPurchDocRetReason(CheckPurchDocRetReason, Rec);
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
                        Caption = 'Would you like to use the default settings for the BE-terna Fashion sales module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';
                        field("Sales Default Settings"; CreateSalesDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                UseOrderTypeSales := CreateSalesDefaultSettings;
                                CheckSalesDocRetReason := CreateSalesDefaultSettings;
                                CheckSalesDocUnitPrice := CreateSalesDefaultSettings;
                                CheckWhseShipStatus := CreateSalesDefaultSettings;
                                CheckWhseShipAgent := CreateSalesDefaultSettings;

                                BETFNFashionSetupWizardCodeunit.CreateSalesDefaultSettings(CreateSalesDefaultSettings, Rec);
                            end;
                        }
                        field("Sales Create Order Type"; CreateOrderTypeSaleBooleanSettings)
                        {
                            Caption = 'Create Order Types';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';
                            Visible = false;
                            ObsoleteState = Pending;
                            ObsoleteReason = '#27531 - Replaced by Fashion Demo Data app.';
                            ObsoleteTag = '22.5';
                            trigger OnValidate()
                            begin
#pragma warning disable AL0432
                                BETFNFashionSetupWizardCodeunit.CreateOrderTypeSales(CreateOrderTypeSaleBooleanSettings);
#pragma warning restore AL0432
                            end;
                        }
                        field("Use Order Type (Variable) Sal."; UseOrderTypeSales)
                        {
                            Caption = 'Use Order Type (Variable)';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if Order Type (Variable) is mandatory.';
                            trigger OnValidate()
                            begin
                                if not UseOrderTypeSales then
                                    CreateSalesDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetUseOrderTypeSales(UseOrderTypeSales, Rec);
                            end;
                        }
                        field("Check Sales Doc. Ret. Reason"; CheckSalesDocRetReason)
                        {
                            Caption = 'Check Return Reason in Sales Documents';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the Return Reason Codes in Sales Documents will be checked.';
                            trigger OnValidate()
                            begin
                                if not CheckSalesDocRetReason then
                                    CreateSalesDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetCheckSalesDocRetReason(CheckSalesDocRetReason, Rec);
                            end;
                        }
                        field("Check Sales Doc. Unit Price"; CheckSalesDocUnitPrice)
                        {
                            Caption = 'Check Sales Price in Sales Documents';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if Unit Prices in Sales Documents will be checked.';
                            trigger OnValidate()
                            begin
                                if not CheckSalesDocUnitPrice then
                                    CreateSalesDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetCheckSalesDocUnitPrice(CheckSalesDocUnitPrice, Rec);
                            end;
                        }
                        field("Check Whse. Ship. Status"; CheckWhseShipStatus)
                        {
                            Caption = 'Whse. Shipment check Status';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if Warehouse Shipments will be automatically released before posting.';
                            trigger OnValidate()
                            begin
                                if not CheckWhseShipStatus then
                                    CreateSalesDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetCheckWhseShipStatus(CheckWhseShipStatus, Rec);
                            end;
                        }
                        field("Check Whse. Ship Ship. Agent"; CheckWhseShipAgent)
                        {
                            Caption = 'Whse. Shipment check Shipping Agent';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if a shipping agent code will be mandatory in a warehouse shipment.';
                            trigger OnValidate()
                            begin
                                if not CheckWhseShipAgent then
                                    CreateSalesDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetCheckWhseShipAgent(CheckWhseShipAgent, Rec);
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
                        Caption = 'Would you like to use the default settings for the BE-terna Fashion logistics module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';

                        field("Logistic"; CreateLogisticsDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                CompleteWhseDocuments := CreateLogisticsDefaultSettings;
                                SetInitWhseQtyToShip := CreateLogisticsDefaultSettings;
                                SetNegativInventoryAllowed := CreateLogisticsDefaultSettings;
                                SetPostDirectTransferWithFN := CreateLogisticsDefaultSettings;
                                SetReductionRealizedByTransfer := CreateLogisticsDefaultSettings;
                                SetPostingPolicies := CreateLogisticsDefaultSettings;

                                BETFNFashionSetupWizardCodeunit.CreateLogisticsDefaultSettings(CreateLogisticsDefaultSettings, Rec);
                            end;
                        }
                        field("Complete Whse Documents"; CompleteWhseDocuments)
                        {
                            Caption = 'Complete Warehouse Documents';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if partly delivered Warehouse Receipt and Shipments are deleted and if complete Transfer Orders are used.';

                            trigger OnValidate()
                            begin
                                if not CompleteWhseDocuments then
                                    CreateLogisticsDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.CompleteWhseDocuments(CompleteWhseDocuments, Rec);
                            end;
                        }
                        field("Init. Whse. Qty. to Ship"; SetInitWhseQtyToShip)
                        {
                            Caption = 'Init. Qty. to Ship with 0 in Whse. Shipment';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if "Qty. to Ship." is initialized in warehouse shipments.';

                            trigger OnValidate()
                            begin
                                if not SetInitWhseQtyToShip then
                                    CreateLogisticsDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetInitWhseQtyToShip(SetInitWhseQtyToShip, Rec);
                            end;
                        }
                        field("Negativ Inventory Allowed"; SetNegativInventoryAllowed)
                        {
                            Caption = 'Negativ Inventory Allowed';
                            ApplicationArea = All;
                            ToolTip = 'Specifies whether negative inventory is allowed for an item with item tracking (e.g. serial no. / lot no.).';

                            trigger OnValidate()
                            begin
                                if not SetNegativInventoryAllowed then
                                    CreateLogisticsDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetNegativInventoryAllowed(SetNegativInventoryAllowed, Rec);
                            end;
                        }
                        field("Post direct Transfer with FN"; SetPostDirectTransferWithFN)
                        {
                            Caption = 'Post direct Transfer with FN';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if direct transfers are posted using BE-terna Fashion posting methods.';

                            trigger OnValidate()
                            begin
                                if not SetPostDirectTransferWithFN then
                                    CreateLogisticsDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetPostDirectTransferWithFN(SetPostDirectTransferWithFN, Rec);
                            end;
                        }
                        field("Reduction realized by transfer"; SetReductionRealizedByTransfer)
                        {
                            Caption = 'Reduction realized by transfer';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if reductions are realized by posted transfer orders.';

                            trigger OnValidate()
                            begin
                                if not SetReductionRealizedByTransfer then
                                    CreateLogisticsDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetReductionRealizedByTransfer(SetReductionRealizedByTransfer, Rec);
                            end;
                        }
                        field("Set Posting Policies"; SetPostingPolicies)
                        {
                            Caption = 'Set Posting Policies';
                            ApplicationArea = All;
                            ToolTip = 'Specifies what should happen if errors occur when warehouse receipts and shipments are posted.';

                            trigger OnValidate()
                            begin
                                if not SetPostingPolicies then
                                    CreateLogisticsDefaultSettings := false;

                                BETFNFashionSetupWizardCodeunit.SetPostingPolicies(SetPostingPolicies);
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
                    Caption = 'Step 5: BE-terna Fashion Demo Data';
                    group("DemoData")
                    {
                        Caption = 'Would you like to create BE-terna Fashion demo data?';
                        InstructionalText = 'Specific demo data required for the use of BE-terna Fashion is generated.';

                        field(CreateDemoData; CreateDemoData)
                        {
                            Caption = 'Create BE-terna Fashion Demo Data';
                            ApplicationArea = All;
                            ToolTip = 'Specifies if BE-terna Fashion Demo Data will be created.';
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
                                BETFNFashionSetupWizardCodeunit.CreateDefaultNumberSeries(CreateDefaultSNoSeries, Rec);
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
        UseItemHierarchy: Boolean;
        UseFNItemVariant: Boolean;
        UseColourSeasons: Boolean;
        UseBrands: Boolean;
        CheckPurchDocRetReason: Boolean;
        CheckPOOrderDate: Boolean;
        UseOrderTypePurchase: Boolean;
        CheckPOExpRecDate: Boolean;
        CheckWhseShipAgent: Boolean;
        CheckWhseShipStatus: Boolean;
        CheckSalesDocUnitPrice: Boolean;
        CheckSalesDocRetReason: Boolean;
        UseOrderTypeSales: Boolean;
        CompleteWhseDocuments: Boolean;
        SetPostingPolicies: Boolean;
        SetReductionRealizedByTransfer: Boolean;
        SetPostDirectTransferWithFN: Boolean;
        SetNegativInventoryAllowed: Boolean;
        SetInitWhseQtyToShip: Boolean;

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
        if MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', Format(CurrentClientType())) and
           MediaRepositoryDone.Get('AssistedSetupDone-NoText-400px.png', Format(CurrentClientType()))
        then
            if MediaResourcesStandard.Get(MediaRepositoryStandard."Media Resources Ref") and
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
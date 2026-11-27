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
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = rmi,
        tabledata "Inventory Setup" = r,
        tabledata "Media Repository" = r,
        tabledata "Media Resources" = r;

    layout
    {
        area(Content)
        {
            group(StandardBanner)
            {
                ShowCaption = false;
                Editable = false;
                Visible = this.TopBannerVisible and not this.FinishActionEnabled;
                field(MediaResourcesStandard; this.MediaResourcesStandard."Media Reference")
                {
                    Editable = false;
                    ShowCaption = false;
                }
            }
            group(FinishedBanner)
            {
                ShowCaption = false;
                Editable = false;
                Visible = this.TopBannerVisible and this.FinishActionEnabled;
                field(MediaResourcesDone; this.MediaResourcesDone."Media Reference")
                {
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
                        field("Master Data Default Settings"; this.CreateMasterDataDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ToolTip = 'Specifies if the default settings will be used.';

                            trigger OnValidate()
                            begin
                                ValidateMasterDataDefaultSettings(this.CreateMasterDataDefaultSettings);
                            end;

                        }
                        field("Create Item Hierarchy"; this.UseItemHierarchy)
                        {
                            Caption = 'Create Item Hierarchy';
                            ToolTip = 'Specifies if the fashion item hierarchy will be used. This includes using divisions, main waregroups and item categories.';

                            trigger OnValidate()
                            begin
                                if not this.UseItemHierarchy then
                                    this.CreateMasterDataDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.CreateFNItemHierarchy(this.UseItemHierarchy, Rec);
                            end;
                        }
                        field("Use FN Item Variants"; this.UseFNItemVariant)
                        {
                            Caption = 'Use Fashion Item Variants';
                            ToolTip = 'Specifies if the Fashion Item Variant is used. Each item variant represents a unique combination of a size run, size and colour.';

                            trigger OnValidate()
                            begin
                                if not this.UseFNItemVariant then
                                    this.CreateMasterDataDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetUseFNItemVariant(this.UseFNItemVariant, Rec);
                            end;
                        }
                        field("Brands used"; this.UseBrands)
                        {
                            Caption = 'Use Brands';
                            ToolTip = 'Specifies if brands are used in the master data.';

                            trigger OnValidate()
                            begin
                                if not this.UseBrands then
                                    this.CreateMasterDataDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetUseBrands(this.UseBrands, Rec);
                            end;
                        }
                        field("Use Colour Seasons"; this.UseColourSeasons)
                        {
                            Caption = 'Use Colour Seasons';
                            ToolTip = 'Specifies if Colour Seasons are used in the master data.';

                            trigger OnValidate()
                            begin
                                if not this.UseColourSeasons then
                                    this.CreateMasterDataDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetUseColourSeasons(this.UseColourSeasons, Rec);
                            end;
                        }
                    }
                }
                group("Posting Settings")
                {
                    Caption = 'Would you like to allow posting without a General Business Posting Group?';
                    InstructionalText = 'If not allowed, a General Business Posting Group must be set on posting documents and posting setups.';

                    field("PostWithemptGen.Bus.PosGr.allo"; this.PostWithemptGenBusPosGrallo)
                    {
                        Caption = 'Posting with empty Gen. Bus. Posting Gr. allowed';
                        ToolTip = 'Specifies if posting with an empty General Business Posting Group is allowed.';
                        trigger OnValidate()
                        begin
                            this.BETFNFashionSetupWizardCodeunit.SetPostWithemptGenBusPosGrallo(this.PostWithemptGenBusPosGrallo, Rec);
                        end;
                    }

                    field(PostWithEmptVATBusPosGrAllowed; this.PostWithEmptVATBusPosGrAllowed)
                    {
                        Caption = 'Posting with empty VAT Bus. Posting Gr. allowed';
                        ToolTip = 'Specifies if posting with an empty VAT Business Posting Group is allowed.';
                        trigger OnValidate()
                        begin
                            this.BETFNFashionSetupWizardCodeunit.SetPostWithEmptVATBusPosGrAllowed(this.PostWithEmptVATBusPosGrAllowed, Rec);
                        end;
                    }
                }
            }

            group(Step2)
            {
                Visible = Step2Visible;
                group("Introduction Purchase")
                {
                    Caption = 'Step 2: Purchase';
                    group(Purchase)
                    {
                        Caption = 'Would you like to use the default settings for the BE-terna Fashion purchase module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';
                        field("Purchase Default Settings"; this.CreatePurchaseDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ToolTip = 'Specifies if the default settings will be used.';

                            trigger OnValidate()
                            begin
                                ValidatePurchaseDefaultSettings(this.CreatePurchaseDefaultSettings);
                            end;
                        }
                        field("Use Order Type (Variable) Pur."; this.UseOrderTypePurchase)
                        {
                            Caption = 'Use Order Type (Variable)';
                            ToolTip = 'Specifies if Order Type (Variable) is used.';
                            Visible = false;
                            ObsoleteState = Pending;
                            ObsoleteReason = '#34316 Pending removal - field has no function anymore (will be removed in 31.0)';
                            ObsoleteTag = '29.0';
                        }
                        field("Check PO Exp. Rec. Date"; this.CheckPOExpRecDate)
                        {
                            Caption = 'Check Exp. Receipt Date in Purchase Order';
                            ToolTip = 'Specifies if Expected Receipt Date is mandatory in Purchase Orders.';

                            trigger OnValidate()
                            begin
                                if not this.CheckPOExpRecDate then
                                    this.CreatePurchaseDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetCheckPOExpRecDate(this.CheckPOExpRecDate, Rec);
                            end;
                        }
                        field("Check PO Order Date"; this.CheckPOOrderDate)
                        {
                            Caption = 'Check Order Date in Purchase Order';
                            ToolTip = 'Specifies if Order Date is mandatory in Purchase Orders.';

                            trigger OnValidate()
                            begin
                                if not this.CheckPOOrderDate then
                                    this.CreatePurchaseDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetCheckPOOrderDate(this.CheckPOOrderDate, Rec);
                            end;
                        }
                        field("Check Purch Doc. Ret. Reason"; this.CheckPurchDocRetReason)
                        {
                            Caption = 'Check Return Reason in Purchase Documents';
                            ToolTip = 'Specifies if Return Reason Code is mandatory in Purchase Documents.';

                            trigger OnValidate()
                            begin
                                if not this.CheckPurchDocRetReason then
                                    this.CreatePurchaseDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetCheckPurchDocRetReason(this.CheckPurchDocRetReason, Rec);
                            end;
                        }
                        field("Check Purch Direct Unit Cost"; this.CheckPurchDirectUnitCost)
                        {
                            Caption = 'Check Direct Unit Cost in Purchase Documents';
                            ToolTip = 'Specifies if the Direct Unit Costs in Purchase Documents will be checked.';
                            trigger OnValidate()
                            begin
                                if not this.CheckPurchDirectUnitCost then
                                    this.CreatePurchaseDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetCheckPurchDirectUnitCost(this.CheckPurchDirectUnitCost, Rec);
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
                    group(Sales)
                    {
                        Caption = 'Would you like to use the default settings for the BE-terna Fashion sales module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';
                        field("Sales Default Settings"; this.CreateSalesDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                ValidateSalesDefaultSettings(this.CreateSalesDefaultSettings);
                            end;
                        }
                        field("Use Order Type (Variable) Sal."; this.UseOrderTypeSales)
                        {
                            Caption = 'Use Order Type (Variable)';
                            ToolTip = 'Specifies if Order Type (Variable) is mandatory.';
                            trigger OnValidate()
                            begin
                                if not this.UseOrderTypeSales then
                                    this.CreateSalesDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetUseOrderTypeSales(this.UseOrderTypeSales, Rec);
                            end;
                        }
                        field("Check Sales Doc. Ret. Reason"; this.CheckSalesDocRetReason)
                        {
                            Caption = 'Check Return Reason in Sales Documents';
                            ToolTip = 'Specifies if the Return Reason Codes in Sales Documents will be checked.';
                            trigger OnValidate()
                            begin
                                if not this.CheckSalesDocRetReason then
                                    this.CreateSalesDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetCheckSalesDocRetReason(this.CheckSalesDocRetReason, Rec);
                            end;
                        }
                        field("Check Sales Doc. Unit Price"; this.CheckSalesDocUnitPrice)
                        {
                            Caption = 'Check Sales Price in Sales Documents';
                            ToolTip = 'Specifies if Unit Prices in Sales Documents will be checked.';
                            trigger OnValidate()
                            begin
                                if not this.CheckSalesDocUnitPrice then
                                    this.CreateSalesDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetCheckSalesDocUnitPrice(this.CheckSalesDocUnitPrice, Rec);
                            end;
                        }
                        field("Check Whse. Ship. Status"; this.CheckWhseShipStatus)
                        {
                            Caption = 'Whse. Shipment check Status';
                            ToolTip = 'Specifies if Warehouse Shipments will be automatically released before posting.';
                            trigger OnValidate()
                            begin
                                if not this.CheckWhseShipStatus then
                                    this.CreateSalesDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetCheckWhseShipStatus(this.CheckWhseShipStatus, Rec);
                            end;
                        }
                        field("Check Whse. Ship Ship. Agent"; this.CheckWhseShipAgent)
                        {
                            Caption = 'Whse. Shipment check Shipping Agent';
                            ToolTip = 'Specifies if a shipping agent code will be mandatory in a warehouse shipment.';
                            trigger OnValidate()
                            begin
                                if not this.CheckWhseShipAgent then
                                    this.CreateSalesDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetCheckWhseShipAgent(this.CheckWhseShipAgent, Rec);
                            end;
                        }
                    }
                }
            }
            group(Step4)
            {
                Visible = Step4Visible;
                group(Logistics)
                {
                    Caption = 'Step 4: Logistics';
                    group(Log)
                    {
                        Caption = 'Would you like to use the default settings for the BE-terna Fashion logistics module?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';

                        field(Logistic; this.CreateLogisticsDefaultSettings)
                        {
                            Caption = 'Use Default Settings';
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                ValidateLogisticDefaultSettings(this.CreateLogisticsDefaultSettings);
                            end;
                        }
                        field("Complete Whse Documents"; this.CompleteWhseDocuments)
                        {
                            Caption = 'Complete Warehouse Documents';
                            ToolTip = 'Specifies if partly delivered Warehouse Receipt and Shipments are deleted and if complete Transfer Orders are used.';

                            trigger OnValidate()
                            begin
                                if not this.CompleteWhseDocuments then
                                    this.CreateLogisticsDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.CompleteWhseDocuments(this.CompleteWhseDocuments, Rec);
                            end;
                        }
                        field("Init. Whse. Qty. to Ship"; this.SetInitWhseQtyToShip)
                        {
                            Caption = 'Init. Qty. to Ship with 0 in Whse. Shipment';
                            ToolTip = 'Specifies if "Qty. to Ship." is initialized in warehouse shipments.';

                            trigger OnValidate()
                            begin
                                if not this.SetInitWhseQtyToShip then
                                    this.CreateLogisticsDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetInitWhseQtyToShip(this.SetInitWhseQtyToShip, Rec);
                            end;
                        }
                        field("Negativ Inventory Allowed"; this.SetNegativInventoryAllowed)
                        {
                            Caption = 'Negativ Inventory Allowed';
                            ToolTip = 'Specifies whether negative inventory is allowed for an item with item tracking (e.g. serial no. / lot no.).';

                            trigger OnValidate()
                            begin
                                if not this.SetNegativInventoryAllowed then
                                    this.CreateLogisticsDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetNegativInventoryAllowed(this.SetNegativInventoryAllowed, Rec);
                            end;
                        }
                        field("Post direct Transfer with FN"; this.SetPostDirectTransferWithFN)
                        {
                            Caption = 'Post direct Transfer with FN';
                            ToolTip = 'Specifies if direct transfers are posted using BE-terna Fashion posting methods.';

                            trigger OnValidate()
                            begin
                                if not this.SetPostDirectTransferWithFN then
                                    this.CreateLogisticsDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetPostDirectTransferWithFN(this.SetPostDirectTransferWithFN, Rec);
                            end;
                        }
                        field("Reduction realized by transfer"; this.SetReductionRealizedByTransfer)
                        {
                            Caption = 'Reduction realized by transfer';
                            ToolTip = 'Specifies if reductions are realized by posted transfer orders.';

                            trigger OnValidate()
                            begin
                                if not this.SetReductionRealizedByTransfer then
                                    this.CreateLogisticsDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetReductionRealizedByTransfer(this.SetReductionRealizedByTransfer, Rec);
                            end;
                        }
                        field("Set Posting Policies"; this.SetPostingPolicies)
                        {
                            Caption = 'Set Posting Policies';
                            ToolTip = 'Specifies what should happen if errors occur when warehouse receipts and shipments are posted.';

                            trigger OnValidate()
                            begin
                                if not this.SetPostingPolicies then
                                    this.CreateLogisticsDefaultSettings := false;

                                this.BETFNFashionSetupWizardCodeunit.SetPostingPolicies(this.SetPostingPolicies);
                            end;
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
                    group(NoSeries)
                    {
                        Caption = 'Would you like to create default number series?';
                        InstructionalText = 'The default settings are recommended and help make setup a little easier.';

                        field(CreateDefaultSNoSeries; this.CreateDefaultSNoSeries)
                        {
                            Caption = 'Create No. Series';
                            ToolTip = 'Specifies if the default settings will be used.';
                            trigger OnValidate()
                            begin
                                this.BETFNFashionSetupWizardCodeunit.CreateDefaultNumberSeries(this.CreateDefaultSNoSeries, Rec);
                            end;
                        }
                    }
                }
            }
            group(Step6RetentionPolicy)
            {
                Visible = Step6RetentionPolicyVisible;
                group("Retention Policy")
                {
                    Caption = 'Step 6: Retention Policy';
                    group(RetentionPolicy)
                    {
                        Caption = 'Configure retention policies for BE-terna Fashion cleanup tables now.';
                        InstructionalText = 'Choose Open Retention Policy Setup to define deletion periods for the registered Fashion and EDI tables.';
                    }
                }
            }
            group(Step7InventorySetup)
            {
                Visible = Step7InventorySetupVisible;
                group("Inventory Setup")
                {
                    Caption = 'Step 7: Inventory Setup';
                    group(InventoryAdjustment)
                    {
                        Caption = 'Would you like to allow manual inventory adjustments on the item card?';
                        InstructionalText = 'Enable this setting if users should be able to adjust the inventory directly from the item card. The setting is stored in the Inventory Setup.';

                        field("Allow Inventory Adjustment"; this.AllowInventoryAdjustment)
                        {
                            Caption = 'Allow Inventory Adjustment';
                            ToolTip = 'Specifies if manual adjustment of the inventory is allowed on the item card.';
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
        area(Processing)
        {
            action(ActionBack)
            {
                Caption = 'Back';
                Enabled = BackActionEnabled;
                Image = PreviousRecord;
                InFooterBar = true;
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
            action(ActionFinish)
            {
                Caption = 'Finish';
                Enabled = FinishActionEnabled;
                Image = Approve;
                InFooterBar = true;
                trigger OnAction()
                var
                    GuidedExperience: Codeunit "Guided Experience";
                begin
                    this.StoreBETFNFashionSetup();
                    this.BETFNFashionSetupWizardCodeunit.SetAllowInventoryAdjustment(this.AllowInventoryAdjustment);
                    GuidedExperience.CompleteAssistedSetup(ObjectType::Page, Page::"BET FN Fashion Setup Wizard");
                    CurrPage.Close();
                end;
            }
            action(OpenRetentionPolicySetup)
            {
                Caption = 'Open Retention Policy Setup';
                Visible = Step6RetentionPolicyVisible;
                Image = SetupList;
                InFooterBar = true;

                trigger OnAction()
                var
                    BETFNRetentionPolicySetup: Codeunit "BET FN Reten. Pol. Setup";
                begin
                    BETFNRetentionPolicySetup.InsertAllowedTables();
                    Page.Run(Page::"Retention Policy Setup List");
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
        AllowInventoryAdjustment: Boolean;
        BackActionEnabled: Boolean;
        CheckPOExpRecDate: Boolean;
        CheckPOOrderDate: Boolean;
        CheckPurchDocRetReason: Boolean;
        CheckSalesDocRetReason: Boolean;
        CheckSalesDocUnitPrice: Boolean;
        CheckPurchDirectUnitCost: Boolean;
        CheckWhseShipAgent: Boolean;
        CheckWhseShipStatus: Boolean;
        CompleteWhseDocuments: Boolean;
        CreateDefaultSNoSeries: Boolean;
        CreateLogisticsDefaultSettings: Boolean;
        CreateMasterDataDefaultSettings: Boolean;
        CreatePurchaseDefaultSettings: Boolean;
        CreateSalesDefaultSettings: Boolean;
        FinishActionEnabled: Boolean;
        NextActionEnabled: Boolean;
        SetInitWhseQtyToShip: Boolean;
        SetNegativInventoryAllowed: Boolean;
        SetPostDirectTransferWithFN: Boolean;
        SetPostingPolicies: Boolean;
        SetReductionRealizedByTransfer: Boolean;
        StartVisible: Boolean;
        Step1Visible: Boolean;
        Step2Visible: Boolean;
        Step3Visible: Boolean;
        Step4Visible: Boolean;
        Step5NoSeriesVisible: Boolean;
        Step6RetentionPolicyVisible: Boolean;
        Step7InventorySetupVisible: Boolean;
        StepFinalVisible: Boolean;
        TopBannerVisible: Boolean;
        UseBrands: Boolean;
        UseColourSeasons: Boolean;
        UseFNItemVariant: Boolean;
        UseItemHierarchy: Boolean;
        UseOrderTypePurchase: Boolean;
        UseOrderTypeSales: Boolean;
        PostWithemptGenBusPosGrallo: Boolean;
        PostWithEmptVATBusPosGrAllowed: Boolean;
        QuitQst: Label 'Do you want to exit and lose all progress?';
        Step: Option Start,Step1,Step2,Step3,Step4,Step5NoSeries,Step6RetentionPolicy,Step7InventorySetup,Final;

    trigger OnInit()
    begin
        this.LoadTopBanners();
    end;

    trigger OnOpenPage()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InventorySetup: Record "Inventory Setup";
    begin
        Rec.Init();
        if BETFNFashionSetup.Get() then
            Rec.TransferFields(BETFNFashionSetup);

        Rec.Insert();

        if InventorySetup.Get() then
            this.AllowInventoryAdjustment := InventorySetup."Allow Inventory Adjustment";

        this.Step := this.Step::Start;
        this.EnableControls();
        this.SetDefaultValues();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        GuidedExperience: Codeunit "Guided Experience";
    begin
        if CloseAction = Action::OK then
            if GuidedExperience.AssistedSetupExistsAndIsNotComplete(ObjectType::Page, Page::"BET FN Fashion Setup Wizard") then
                if not ConfirmManagement.GetResponse(this.QuitQst, false) then
                    Error('');
    end;


    local procedure EnableControls()
    begin
        this.ResetControls();

        case this.Step of
            this.Step::Start:
                this.ShowStart();
            this.Step::Step1:
                this.ShowStep1();
            this.Step::Step2:
                this.ShowStep2();
            this.Step::Step3:
                this.ShowStep3();
            this.Step::Step4:
                this.ShowStep4();
            this.Step::Step5NoSeries:
                this.ShowStep5NoSeries();
            this.Step::Step6RetentionPolicy:
                this.ShowStep6RetentionPolicy();
            this.Step::Step7InventorySetup:
                this.ShowStep7InventorySetup();
            this.Step::Final:
                this.ShowStepFinal();
        end;
    end;

    local procedure StoreBETFNFashionSetup()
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

    local procedure NextStep(Backwards: Boolean)
    begin
        if Backwards then
            this.Step := this.Step - 1
        else
            this.Step := this.Step + 1;

        this.EnableControls();
    end;

    local procedure ShowStart()
    begin
        this.StartVisible := true;

        this.FinishActionEnabled := false;
        this.BackActionEnabled := false;
    end;

    local procedure ShowStep1()
    begin
        this.Step1Visible := true;
    end;

    local procedure ShowStep2()
    begin
        this.Step2Visible := true;
    end;

    local procedure ShowStep3()
    begin
        this.Step3Visible := true;
    end;

    local procedure ShowStep4()
    begin
        this.Step4Visible := true;
    end;

    local procedure ShowStep5NoSeries()
    begin
        this.Step5NoSeriesVisible := true;
    end;

    local procedure ShowStep6RetentionPolicy()
    begin
        this.Step6RetentionPolicyVisible := true;
    end;

    local procedure ShowStep7InventorySetup()
    begin
        this.Step7InventorySetupVisible := true;
    end;

    local procedure ShowStepFinal()
    begin
        this.StepFinalVisible := true;

        this.NextActionEnabled := false;
        this.FinishActionEnabled := true;
    end;

    local procedure ResetControls()
    begin
        this.FinishActionEnabled := false;
        this.BackActionEnabled := true;
        this.NextActionEnabled := true;

        this.StartVisible := false;
        this.Step1Visible := false;
        this.Step2Visible := false;
        this.Step3Visible := false;
        this.Step4Visible := false;
        this.Step5NoSeriesVisible := false;
        this.Step6RetentionPolicyVisible := false;
        this.Step7InventorySetupVisible := false;
        this.StepFinalVisible := false;
    end;

    local procedure LoadTopBanners()
    begin
        if this.MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', Format(CurrentClientType())) and
           this.MediaRepositoryDone.Get('AssistedSetupDone-NoText-400px.png', Format(CurrentClientType()))
        then
            if this.MediaResourcesStandard.Get(this.MediaRepositoryStandard."Media Resources Ref") and
               this.MediaResourcesDone.Get(this.MediaRepositoryDone."Media Resources Ref")
            then
                this.TopBannerVisible := this.MediaResourcesDone."Media Reference".HasValue();
    end;

    local procedure SetDefaultValues()
    begin
        this.ValidateLogisticDefaultSettings(false);
        this.ValidateMasterDataDefaultSettings(false);
        this.ValidatePurchaseDefaultSettings(false);
        this.ValidateSalesDefaultSettings(false);
    end;

    local procedure ValidateLogisticDefaultSettings(CreateDefaultLogisticsSettings: Boolean)
    begin
        this.CompleteWhseDocuments := CreateDefaultLogisticsSettings;
        this.SetInitWhseQtyToShip := CreateDefaultLogisticsSettings;
        this.SetNegativInventoryAllowed := CreateDefaultLogisticsSettings;
        this.SetPostDirectTransferWithFN := CreateDefaultLogisticsSettings;
        this.SetReductionRealizedByTransfer := CreateDefaultLogisticsSettings;
        this.SetPostingPolicies := CreateDefaultLogisticsSettings;

        this.BETFNFashionSetupWizardCodeunit.CreateLogisticsDefaultSettings(CreateDefaultLogisticsSettings, Rec);
    end;

    local procedure ValidateMasterDataDefaultSettings(CreateDefaultMasterDataSettings: Boolean)
    begin
        this.UseItemHierarchy := CreateDefaultMasterDataSettings;
        this.UseFNItemVariant := CreateDefaultMasterDataSettings;
        this.UseBrands := CreateDefaultMasterDataSettings;
        this.UseColourSeasons := CreateDefaultMasterDataSettings;

        this.BETFNFashionSetupWizardCodeunit.CreateMasterDataDefaultSettings(CreateDefaultMasterDataSettings, Rec);
    end;

    local procedure ValidatePurchaseDefaultSettings(CreateDefaultPurchaseSettings: Boolean)
    begin
        this.CheckPOExpRecDate := CreateDefaultPurchaseSettings;
        this.CheckPOOrderDate := CreateDefaultPurchaseSettings;
        this.CheckPurchDocRetReason := CreateDefaultPurchaseSettings;
        this.CheckPurchDirectUnitCost := CreateDefaultPurchaseSettings;

        this.BETFNFashionSetupWizardCodeunit.CreatePurchaseDefaultSettings(CreateDefaultPurchaseSettings, Rec);
    end;

    local procedure ValidateSalesDefaultSettings(CreateDefaultSalesSettings: Boolean)
    begin
        this.UseOrderTypeSales := CreateDefaultSalesSettings;
        this.CheckSalesDocRetReason := CreateDefaultSalesSettings;
        this.CheckSalesDocUnitPrice := CreateDefaultSalesSettings;
        this.CheckWhseShipStatus := CreateDefaultSalesSettings;
        this.CheckWhseShipAgent := CreateDefaultSalesSettings;

        this.BETFNFashionSetupWizardCodeunit.CreateSalesDefaultSettings(CreateDefaultSalesSettings, Rec);
    end;
}
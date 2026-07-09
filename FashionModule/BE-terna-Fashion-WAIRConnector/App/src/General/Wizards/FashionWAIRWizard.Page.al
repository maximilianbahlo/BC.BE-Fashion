namespace BeTerna.Fashion.WAIRConnector;

using System.Environment;
using System.Environment.Configuration;
using System.Utilities;

page 5241092 "Fashion-WAIR Wizard"
{
    Caption = 'Fashion-WAIR Wizard';
    PageType = NavigatePage;
    SourceTable = "Fashion-WAIR Setup";
    SourceTableTemporary = true;
    Extensible = true;
    ApplicationArea = All;
    Permissions =
        tabledata "Fashion-WAIR Setup" = R,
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
                Visible = TopBannerVisible and not FinishActionEnabled;
                field(MediaResourcesStandard; MediaResourcesStandard."Media Reference")
                {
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
                    Editable = false;
                    ShowCaption = false;
                }
            }
            group(Start)
            {
                Caption = 'Start';
                Visible = StartVisible;
                group("Welcome to Introduction")
                {
                    Caption = 'Welcome to the Setup Guide for the BE-terna Fashion-WAIR Connector';
                    group("Let's go!")
                    {
                        Caption = 'Let''s go!';
                        InstructionalText = 'The setup guide helps you to setup the company for the BE-terna Fashion-WAIR Connector.';
                    }
                }
            }
            group(Step1)
            {
                ShowCaption = false;
                Visible = Step1Visible;

                group("Fashion-WAIR Connector Setup")
                {
                    Caption = 'Step 1: Define Setup Details';

                    group(Implementations)
                    {
                        Caption = 'Would you like to use the standard implementations provided by BE-terna? (If not, choose your own implementations)';
                        InstructionalText = 'The implementations will connect the right interface to the right data in your system. If you choose the standard implementations, you can be up and running in no time with the default setup. You can always change the implementations later if needed.';

                        field("Master Export Implementation"; Rec."Master Export Implementation")
                        {

                        }
                        field("Historic Export Implementation"; Rec."Historic Export Implementation")
                        {

                        }
                        field("Op. Export Implementation"; Rec."Op. Export Implementation")
                        {

                        }
                        field("Stock Target Import Impl."; Rec."Stock Target Import Impl.")
                        {

                        }
                        field("Transfer Import Impl."; Rec."Transfer Import Impl.")
                        {

                        }
                    }

                    group(ChunkSizes)
                    {
                        Caption = 'Define the chunk sizes for exporting data to the WAIR system. The chunk size determines how many records are processed in each batch when exporting data.';
                        InstructionalText = 'Setting appropriate chunk sizes can help optimize performance and reduce the risk of timeouts during data export.';

                        field("Chunk Size Stock Mutations"; Rec."Chunk Size Stock Mutations")
                        {

                        }
                        field("Chunk Size Sales"; Rec."Chunk Size Sales")
                        {

                        }
                    }
                }
            }

            group(Step2)
            {
                ShowCaption = false;
                Visible = Step2Visible;

                group("Attachment Types")
                {
                    Caption = 'Step 2: Map WAIR Attachment Types';

                    group(AttachmentTypes)
                    {
                        Caption = 'Define the attachment types that will be used in the WAIR integration. This will allow you to categorize and manage images effectively within the WAIR system.';
                        InstructionalText = 'The WAIR Attachment Type is used to categorize and manage images within the WAIR system.';

                        part(AttachmentTypesSetupPart; "Attachment Types Setup Part")
                        {

                        }
                    }
                }
            }

            group(Step3)
            {
                ShowCaption = false;
                Visible = Step3Visible;

                group("Discount Reasons")
                {
                    Caption = 'Step 3: Map WAIR Discount Reasons';

                    group(DiscountReasons)
                    {
                        Caption = 'Define the discount reasons that will be used in the WAIR integration. This will allow you to categorize and manage discounts effectively within the WAIR system.';
                        InstructionalText = 'The WAIR Discount Reason is used to categorize and manage discounts within the WAIR system.';

                        part(DiscountReasonsSetupPart; "Discount Reasons Setup Part")
                        {

                        }
                    }
                }
            }

            group(Step4)
            {
                ShowCaption = false;
                Visible = Step4Visible;

                group(Numbering)
                {
                    Caption = 'Step 4: Define WAIR Numbering';

                    group("No. Series")
                    {
                        Caption = 'Define the No. Series that will be used in the WAIR integration for imported information.';
                        InstructionalText = 'The WAIR Numbering Series is used to identify processes triggered from the WAIR system.';

                        field("WR Stock Target Nos."; Rec."WR Stock Target Nos.")
                        {

                        }
                        field("WR Transfer Nos."; Rec."WR Transfer Nos.")
                        {

                        }
                    }
                }
            }

            group(Step5)
            {
                ShowCaption = false;
                Visible = Step5Visible;

                group("Hierarchy Levels")
                {
                    Caption = 'Step 5: Map WAIR Hierarchy Levels';

                    group(HierarchyLevels)
                    {
                        Caption = 'Define the Hierarchy Levels that will be used in the WAIR integration.';
                        InstructionalText = 'The WAIR Hierarchy Levels are used to map the Fashion Hierarchy to the WAIR system.';

                        part(MerchCategorySetupPart; "Merch Cat. Level Setup Part")
                        {

                        }
                    }
                }
            }

            group(Finish)
            {
                Caption = 'Finish';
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
                ApplicationArea = All;
                Caption = 'Back';
                Enabled = BackActionEnabled;
                Image = PreviousRecord;
                InFooterBar = true;
                trigger OnAction()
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
                trigger OnAction()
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
                begin
                    FinishAction();
                end;
            }
        }
    }

    trigger OnInit()
    begin
        LoadTopBanners();
    end;

    trigger OnOpenPage()
    var
        RecordVar: Record "Fashion-WAIR Setup";
    begin
        Rec.Init();
        if RecordVar.Get() then
            Rec.TransferFields(RecordVar);

        Rec.Insert(false);

        Step := Step::Start;
        EnableControls();
    end;

    var
        MediaRepositoryDone: Record "Media Repository";
        MediaRepositoryStandard: Record "Media Repository";
        MediaResourcesDone: Record "Media Resources";
        MediaResourcesStandard: Record "Media Resources";
#pragma warning disable LC0088
        Step: Option Start,Step1,Step2,Step3,Step4,Step5,Finish; // enum not useful in this case
#pragma warning restore LC0088
        BackActionEnabled: Boolean;
        FinishActionEnabled: Boolean;
        NextActionEnabled: Boolean;
        StartVisible: Boolean;
        Step1Visible: Boolean;
        Step2Visible: Boolean;
        Step3Visible: Boolean;
        Step4Visible: Boolean;
        Step5Visible: Boolean;
        StepFinalVisible: Boolean;
        TopBannerVisible: Boolean;

#pragma warning disable LC0010
    local procedure EnableControls()
#pragma warning restore LC0010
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
            Step::Step5:
                ShowStep5();
            Step::Finish:
                ShowStepFinal();
        end;
    end;

    local procedure StoreRecordVar()
    var
        RecordVar: Record "Fashion-WAIR Setup";
    begin
        if not RecordVar.Get() then begin
            RecordVar.Init();
            RecordVar.Insert(false);
        end;

        RecordVar.TransferFields(Rec, false);
        RecordVar.Modify(true);
    end;

    local procedure FinishAction()
    var
        GuidedExperience: Codeunit "Guided Experience";
    begin
        StoreRecordVar();
        GuidedExperience.CompleteAssistedSetup(ObjectType::Page, Page::"Fashion-WAIR Wizard");
        CurrPage.Close();
    end;

    local procedure NextStep(Backwards: Boolean)
    begin
        if Backwards then
            Step := Step - 1
        else
            Step := Step + 1;

        EnableControls();
    end;

    local procedure ShowStart()
    begin
        StartVisible := true;

        FinishActionEnabled := false;
        BackActionEnabled := false;
    end;

    local procedure ShowStep1()
    begin
        Step1Visible := true;

        FinishActionEnabled := false;
        BackActionEnabled := true;
    end;

    local procedure ShowStep2()
    begin
        Step2Visible := true;

        FinishActionEnabled := false;
        BackActionEnabled := true;
    end;

    local procedure ShowStep3()
    begin
        Step3Visible := true;

        FinishActionEnabled := false;
        BackActionEnabled := true;
    end;

    local procedure ShowStep4()
    begin
        Step4Visible := true;

        FinishActionEnabled := false;
        BackActionEnabled := true;
    end;

    local procedure ShowStep5()
    begin
        Step5Visible := true;

        FinishActionEnabled := false;
        BackActionEnabled := true;
    end;

    local procedure ShowStepFinal()
    begin
        StepFinalVisible := true;

        NextActionEnabled := false;
        BackActionEnabled := true;
        FinishActionEnabled := true;
    end;

    local procedure ResetControls()
    begin
        FinishActionEnabled := false;
        BackActionEnabled := true;
        NextActionEnabled := true;

        StartVisible := false;
        Step1Visible := false;
        Step2Visible := false;
        Step3Visible := false;
        Step4Visible := false;
        Step5Visible := false;
        StepFinalVisible := false;
    end;

    local procedure LoadTopBanners()
    begin
        if MediaRepositoryStandard.Get('AssistedSetup-NoText-400px.png', Format(CurrentClientType())) and
            MediaRepositoryDone.Get('AssistedSetupDone-NoText-400px.png', Format(CurrentClientType()))
        then
            if MediaResourcesStandard.Get(MediaRepositoryStandard."Media Resources Ref") and
                MediaResourcesDone.Get(MediaRepositoryDone."Media Resources Ref")
        then
                TopBannerVisible := MediaResourcesDone."Media Reference".HasValue();
    end;
}
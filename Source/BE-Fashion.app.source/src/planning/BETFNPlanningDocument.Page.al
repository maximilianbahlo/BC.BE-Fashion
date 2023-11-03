/// <summary>
/// 
/// 
/// Modules: [planning]
/// </summary>
#pragma warning disable AL0432
page 5138640 "BET FN Planning Document"
{
    // BEDAV ASH 141104 : Funktion zum Aktualisieren der Beschreibungsfelder im Beleg

    UsageCategory = None;
    Caption = 'Planning Document';
    DataCaptionFields = Description;
    PageType = Card;
    SourceTable = "BET FN Planning Document";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    var
                        PlanDoc_LT: Record "BET FN Planning Document";
                    begin
                        PlanDoc_LT := xRec;
                        if Rec.AssistEdit(PlanDoc_LT) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
#pragma warning disable AL0432
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                    Editable = false;
                }
#pragma warning restore AL0432
                field("Planning Type"; Rec."Planning Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Type.';
                    Editable = DocNotCreated_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
            }
            group(Periods)
            {
                Caption = 'Period';
                group(PlanningPeriod)
                {
                    Caption = 'Planning Period';
                    field("Financial Year"; Rec."Financial Year")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Financial Year.';
                        Editable = DocNotCreated_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Start Date"; Rec."Start Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Start Date.';
                        Caption = 'Start Date';
                        Editable = DocNotCreated_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("End Date"; Rec."End Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the End Date.';
                        Editable = DocNotCreated_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("No. of Date-Records"; Rec."No. of Date-Records")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Date-Records.';
                        Caption = 'No. of Months';
                        Editable = false;
                        Enabled = false;
                        StyleExpr = NoOfMonthStyle_G;
                    }
                    field("Planning Season"; Rec."Planning Season")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Planning Season.';
                        Caption = 'Season Code';
                        Editable = DocNotCreated_G;
                    }
                }
                group(ReferencePeriod)
                {
                    Caption = 'Reference Period';
                    field("Financial Year Ref. Period"; Rec."Financial Year Ref. Period")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Financial Year Ref. Period.';
                        Editable = DocNotCreated_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Start Date Ref. Period"; Rec."Start Date Ref. Period")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Start Date Ref. Period.';
                        Editable = DocNotCreated_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("End Date Ref. Period"; Rec."End Date Ref. Period")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the End Date Ref. Period.';
                        Editable = DocNotCreated_G;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("No. of Ref.-Records"; Rec."No. of Ref.-Records")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Ref.-Records.';
                        Editable = false;
                        Enabled = false;
                        StyleExpr = NoOfMonthStyle_G;
                    }
                    field("Comparing Season"; Rec."Comparing Season")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Comparing Season.';
                        Editable = DocNotCreated_G;
                        Lookup = true;
                    }
                }
            }
            group(DocumentStatus)
            {
                Caption = 'Status';
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                }
                field("Is Copy"; Rec."Is Copy")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Is Copy.';
                    Editable = false;
                }
                field("Copy From Document No."; Rec."Copy From Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Copy From Document No.';
                    Editable = false;
                }
                field("Related Planning Document No."; Rec."Related Planning Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Related Planning Document No.';
                    Editable = false;
                }
                group(TimeStamps)
                {
                    Caption = 'Time Stamps';
                    field("Planning Document Created"; Rec."Planning Document Created")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Planning Document Created.';
                        Editable = false;
                    }
                    field("Timestamp Reference Values"; Rec."Timestamp Reference Values")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Timestamp Reference Values.';
                        Caption = 'Reference Values Created';
                        Editable = false;
                    }
                    field("Timestamp Planning Values"; Rec."Timestamp Planning Values")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Timestamp Planning Values.';
                        Editable = false;
                    }
                    field("Planning Values Exported"; Rec."Planning Values Exported")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Planning Values Exported.';
                        Editable = false;
                    }
#pragma warning disable AL0432
                    field("Last Update Control Doc."; Rec."Last Update Control Doc.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Update Control Doc.';
                        Editable = false;
                        Visible = false;
                    }
#pragma warning restore AL0432
                }
            }
            group(Extra)
            {
                Caption = 'Extra';
                field("Layout Template"; Rec."Layout Template")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Layout Template.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LayoutTemplate_LT: Record "BET FN Planning Layout Tmplt";
                        RecRefTemplate_L: RecordRef;
                        RecRefDoc_L: RecordRef;
                        FieldRefTemplate_L: FieldRef;
                        FieldRefDoc_L: FieldRef;
                        i_L: Integer;
                    begin
                        LayoutTemplate_LT.Reset();
                        if Page.RunModal(0, LayoutTemplate_LT) = Action::LookupOK then begin
                            if LayoutTemplate_LT.Get(LayoutTemplate_LT.Code) then begin
                                Rec."Layout Template" := LayoutTemplate_LT.Code;
                                RecRefTemplate_L.GetTable(LayoutTemplate_LT);
                                RecRefDoc_L.GetTable(Rec);
                                for i_L := 12000 to 15000 do
                                    if RecRefTemplate_L.FieldExist(i_L) and RecRefDoc_L.FieldExist(i_L) then begin
                                        FieldRefTemplate_L := RecRefTemplate_L.Field(i_L);
                                        FieldRefDoc_L := RecRefDoc_L.Field(i_L);
                                        FieldRefDoc_L.Value := FieldRefTemplate_L.Value();
                                    end;
                                RecRefDoc_L.Modify();
                            end;
                            CurrPage.Update(false);
                        end;
                    end;
                }
                field("Use Global Layout"; Rec."Use Global Layout")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Use Global Layout.';
                }
#pragma warning disable AL0432
                field("Calculation Type"; Rec."Calculation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Type.';
                    Visible = false;
                    Editable = false;
                }
#pragma warning restore AL0432
                field("Distribution Type"; Rec."Distribution Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution Type.';
                }
                field("Auto Filter On Level Changing"; Rec."Auto Filter On Level Changing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Auto Filter On Level Changing.';
                }
                field("Starting Level"; Rec."Starting Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Level.';
                }
                field("Show Date Description"; Rec."Show Date Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Show Date Description.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Name.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Prepare)
            {
                Caption = 'Prepare Planning';
                action(DefineLevels)
                {
                    ApplicationArea = All;
                    Caption = 'Define Planning Levels';
                    Tooltip = 'Define Planning Levels';
                    Image = CheckList;

                    trigger OnAction()
                    begin
                        ShowPlanningLevels();
                    end;
                }
                action(CreateDocument)
                {
                    ApplicationArea = All;
                    Caption = 'Create Planning Document';
                    ToolTip = 'Create Planning Document';
                    Image = CreateDocument;

                    trigger OnAction()
                    begin
                        CreatePlanningDocument();
                    end;
                }
                action(CalcRefValues)
                {
                    ApplicationArea = All;
                    Caption = 'Get Reference Values';
                    ToolTip = 'Get Reference Values';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        GetReferenceValues();
                    end;
                }
                action(ResetDoc)
                {
                    ApplicationArea = All;
                    Caption = 'Reset Planning Document';
                    ToolTip = 'Reset Planning Document';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        ResetPlanningDocument();
                    end;
                }
            }
            group(DocumentMenu)
            {
                Caption = 'Document';
                action(OpenPlanDoc)
                {
                    ApplicationArea = All;
                    Caption = 'Open Planning View';
                    Tooltip = 'Open Planning View';
                    Image = PlanningWorksheet;

                    trigger OnAction()
                    begin
                        OpenPlanningView();
                    end;
                }
                action(CopyPlanDoc)
                {
                    ApplicationArea = All;
                    Caption = 'Copy Document';
                    Tooltip = 'Copy Document';
                    Image = CopyDocument;
                    ShortCutKey = 'Ctrl+D';

                    trigger OnAction()
                    begin
                        CopyPlanningDocument();
                    end;
                }
                action(CreateControlDoc)
                {
                    ApplicationArea = All;
                    Caption = 'Create Control Document';
                    Tooltip = 'Create Control Document';
                    Image = CalculatePlanChange;
                    ShortCutKey = 'Ctrl+K';

                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '22.3';
                    ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

                    trigger OnAction()
                    begin
#pragma warning disable AL0432
                        CreateControlDocument();
#pragma warning restore AL0432
                    end;
                }
                action(UpdateDescriptionsAction)
                {
                    ApplicationArea = All;
                    Caption = 'Update Descriptions';
                    Tooltip = 'Update Descriptions';
                    Image = RefreshText;

                    trigger OnAction()
                    begin
                        UpdateDescriptions();
                    end;
                }
                action(PrintDocument)
                {
                    ApplicationArea = All;
                    Caption = 'Beleg Drucken';
                    Tooltip = 'Beleg Drucken';
                    Image = PrintDocument;
                    Visible = false;

                    trigger OnAction()
                    begin
                        PrintDoc();
                    end;
                }
            }
            group(Release)
            {
                Caption = 'Status';
                action(ReleaseDoc)
                {
                    ApplicationArea = All;
                    Caption = 'Release planning document';
                    Tooltip = 'Release planning document';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    begin
                        ReleaseDocument();
                    end;
                }
                action(ResetStatus)
                {
                    ApplicationArea = All;
                    Caption = 'Reset status';
                    Tooltip = 'Reset status';
                    Image = ResetStatus;

                    trigger OnAction()
                    begin
                        ReopenPlanDoc();
                    end;
                }
                action(ImportPlanningValues)
                {
                    ApplicationArea = All;
                    Caption = 'Import Planning Data...';
                    Tooltip = 'Import Planning Data...';
                    Image = ImportLog;
                    Visible = false;

                    trigger OnAction()
                    begin
                        GetValuesFromPlanningEntries();
                    end;
                }
            }
        }
        area(navigation)
        {
            group(TEST)
            {
                Caption = 'TEST';
                Visible = false;
                action(DeleteInvalidLines)
                {
                    ApplicationArea = All;
                    Caption = 'Delete invalid Records';
                    Tooltip = 'Delete invalid Records';
                    Image = DeleteRow;

                    trigger OnAction()
                    var
                        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
                    begin
                        PlanDocMgmt_LC.DeleteInvalidCombinations(Rec);
                    end;
                }
                action(FindUnsavedLines)
                {
                    ApplicationArea = All;
                    Caption = 'Find not saved views';
                    Tooltip = 'Find not saved views';
                    Image = Find;
                    Visible = false;

                    trigger OnAction()
                    var
                        PL3_LC: Codeunit "BET FN Planning Functions";
                    begin
                        PL3_LC.PlanView_CheckForUnsavedLines(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref(DefineLevels_Promoted; DefineLevels)
                {
                }
                actionref(CreateDocument_Promoted; CreateDocument)
                {
                }
                actionref(CalcRefValues_Promoted; CalcRefValues)
                {
                }
                actionref(ResetDoc_Promoted; ResetDoc)
                {
                }
#pragma warning disable AL0432
                actionref(CreateControlDoc_Promoted; CreateControlDoc)
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '22.3';
                    ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
                }
#pragma warning restore AL0432
                actionref(UpdateDescriptionsAction_Promoted; UpdateDescriptionsAction)
                {
                }
                actionref(ReleaseDoc_Promoted; ReleaseDoc)
                {
                }
                actionref(ResetStatus_Promoted; ResetStatus)
                {
                }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(OpenPlanDoc_Promoted; OpenPlanDoc)
                {
                }
                actionref(PrintDocument_Promoted; PrintDocument)
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."No. of Date-Records" = Rec."No. of Ref.-Records" then
            NoOfMonthStyle_G := 'None'
        else
            NoOfMonthStyle_G := 'Attention';

        DocNotCreated_G := (Rec."Planning Document Created" = 0DT);   //### Editierbarkeit der Felder bei offenem/erstelltem Beleg
    end;

    trigger OnOpenPage()
    begin

    end;

    var
        DocNotCreated_G: Boolean;
        NoOfMonthStyle_G: Text;
        DocumentNotCreatedErr: Label 'Document not yet created.';
        PlanningDocumentMsg: Label 'Planning Document';

    procedure ShowPlanningLevels()
    var
        PlanDocMgt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        PlanDocMgt_LC.ShowPlanDocLevels(Rec);
    end;

    procedure OpenPlanningView()
    var
        PlanDocMgt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        PlanDocMgt_LC.OpenPlanningView(Rec);
    end;

    procedure CopyPlanningDocument()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
#pragma warning disable AL0432
        PlanDocMgmt_LC.CopyPlanningDocument(Rec, true);
#pragma warning restore AL0432
    end;

    [Obsolete('Pending removal', '22.3')]
    procedure CreateControlDocument()
    var
    begin
    end;

    procedure CreatePlanningDocument()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        PlanDocMgmt_LC.CreatePlanningDocumentLevels(Rec, true);
    end;

    procedure GetReferenceValues()
    var
        CalcRefValue_LC: Codeunit "BET FN Reference Value Mgt";
        CalcRefValuesQst: Label 'Calculate Reference Values?';
    begin
        if Rec."Planning Document Created" = 0DT then
            Error(DocumentNotCreatedErr);
        if Confirm(CalcRefValuesQst, false) then
            CalcRefValue_LC.CalcReferenceValueCube(Rec);
    end;

    procedure ResetPlanningDocument()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
        DeleteLevelsForPlanDocQst: Label 'Delete Levels for Planning Document ?';
    begin
        if Confirm(DeleteLevelsForPlanDocQst, false, PlanningDocumentMsg) then
            PlanDocMgmt_LC.ResetPlanningDocument(Rec);
    end;

    procedure ReleaseDocument()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        PlanDocMgmt_LC.ReleasePlanDoc(Rec, true);
    end;

    procedure ReopenPlanDoc()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        PlanDocMgmt_LC.ReopenPlanDoc(Rec, true);
    end;

    procedure GetValuesFromPlanningEntries()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        PlanDocMgmt_LC.ImportPlanningValues(Rec);
    end;

    procedure UpdateDescriptions()
    var
        PlanDocMgt_LC: Codeunit "BET FN Planning Document Mgt";
        UpdateDescriptionsQst: Label 'Update descriptions in this document?';
    begin
        if not Confirm(UpdateDescriptionsQst, false) then
            exit;

        PlanDocMgt_LC.UpdateDescriptions(Rec."No.");
    end;

    procedure PrintDoc()
    var
        PrintPlanDoc_LR: Report "BET FN Planning Fin Yr 12 Mths";
    begin

        PrintPlanDoc_LR.SetDocumentNo(Rec."No.");
        PrintPlanDoc_LR.Run();
    end;
}


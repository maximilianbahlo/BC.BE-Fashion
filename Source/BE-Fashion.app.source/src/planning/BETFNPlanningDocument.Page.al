/// <summary>
/// 
/// 
/// Modules: [planning]
/// </summary>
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
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Editable = DocNotCreated_G;
                }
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
                    field("Last Update Control Doc."; Rec."Last Update Control Doc.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Update Control Doc.';
                        Editable = false;
                    }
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
                field("Calculation Type"; Rec."Calculation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Type.';
                    Editable = DocNotCreated_G;
                }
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
                    Caption = '&Create Planning Document';
                    Tooltip = '&Create Planning Document';
                    Image = CreateDocument;

                    trigger OnAction()
                    begin
                        CreatePlanningDocument();
                    end;
                }
                action(CalcRefValues)
                {
                    ApplicationArea = All;
                    Caption = '&Get Reference Values';
                    Tooltip = '&Get Reference Values';
                    Image = Statistics;

                    trigger OnAction()
                    begin
                        GetReferenceValues();
                    end;
                }
                action(ResetDoc)
                {
                    ApplicationArea = All;
                    Caption = '&Reset Planning Document';
                    Tooltip = '&Reset Planning Document';
                    Image = Delete;

                    trigger OnAction()
                    begin
                        ResetPlanningDocument();
                    end;
                }
            }
            group(DocumentMenu)
            {
                Caption = '&Document';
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

                    trigger OnAction()
                    begin
                        CreateControlDocument();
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
                    Visible = ControlDocVisible_G;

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
                actionref(CreateControlDoc_Promoted; CreateControlDoc)
                {
                }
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

        ControlDocVisible_G := (Rec."Document Type" = Rec."Document Type"::"Control Document");
    end;

    trigger OnOpenPage()
    begin
        COLOR1_G := 255;
        COLOR2_G := 0;
    end;

    var
        DocNotCreated_G: Boolean;
        ControlDocVisible_G: Boolean;
        COLOR1_G: Integer;
        COLOR2_G: Integer;
        NoOfMonthStyle_G: Text;
        DocumentNotCreatedErr: Label 'Document not yet created.';
        PlanningDocumentMsg: Label 'Planning Document';
        ControlDocumentMsg: Label 'Control Document';

    procedure ShowPlanningLevels()
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
    begin
        //if "Planning Document Created" = 0DT then
        //  Error(Text007_G);

        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.FilterGroup(2);
        PlanDocLevel_LT.SetRange("Planning Document No.", Rec."No.");
        PlanDocLevel_LT.FilterGroup(0);
        Page.RunModal(Page::"BET FN Planning Document Lvls", PlanDocLevel_LT);
    end;

    procedure OpenPlanningView()
    var
        PlanView_LT: Record "BET FN Planning View";
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
    begin
        if Rec."Planning Document Created" = 0DT then
            Error(DocumentNotCreatedErr);

        PlanView_LT.Reset();
        PlanView_LT.SetCurrentKey("Planning Document No.", "Planning Document Level", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        PlanView_LT.SetRange("Planning Document No.", Rec."No.");
        PlanView_LT.SetRange("Planning Document Level", 0);

        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", Rec."No.");
        PlanDocLevel_LT.SetRange("Index Code", Rec."Starting Level");
        if PlanDocLevel_LT.FindFirst() then
            PlanView_LT.SetRange("Planning Document Level", PlanDocLevel_LT."Planning Document Level Index");

        case Rec."Document Type" of
            Rec."Document Type"::"Planning Document":
                Page.Run(Page::"BET FN Planning View", PlanView_LT);
            Rec."Document Type"::"Control Document":
                Page.Run(Page::"BET FN Planning View OTB", PlanView_LT);
        end;
    end;

    procedure CopyPlanningDocument()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
    begin
        PlanDocMgmt_LC.CopyPlanningDocument(Rec, true);
    end;

    procedure CreateControlDocument()
    var
        ControlDocMgmt_LC: Codeunit "BET FN Control Document Mgt";
        FunctionNotAvailableErr: Label 'Function only available for planning documents.';
    begin
        if Rec."Planning Document Created" = 0DT then
            Error(DocumentNotCreatedErr);
        if Rec."Document Type" = Rec."Document Type"::"Planning Document" then
            ControlDocMgmt_LC.CreateControlDocumentManual(Rec."No.")
        else
            Error(FunctionNotAvailableErr);
    end;

    procedure CreatePlanningDocument()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
        msg_L: Text[30];
        CreateLevelsForPlanDocQst: Label 'Create Levels for Planning Document ?';
    begin
        Rec.TestField("Planning Document Created", 0DT);
        Rec.TestField("Financial Year");
        if Rec."Document Type" = Rec."Document Type"::"Planning Document" then
            msg_L := PlanningDocumentMsg
        else
            if Rec."Document Type" = Rec."Document Type"::"Control Document" then
                msg_L := ControlDocumentMsg;

        if Confirm(CreateLevelsForPlanDocQst, true, msg_L) then
            PlanDocMgmt_LC.CreatePlanningDocumentLevels(Rec);
    end;

    procedure GetReferenceValues()
    var
        CalcRefValue_LC: Codeunit "BET FN Reference Value Mgt";
        Window_L: Dialog;
        CalcActValuesLbl: Label 'Calc. actual values\@1@@@@@@@@@@@@@@@@@@@@@@';
        CalcRefValuesQst: Label 'Calculate Reference Values?';
    begin
        if Rec."Planning Document Created" = 0DT then
            Error(DocumentNotCreatedErr);
        if Confirm(CalcRefValuesQst, false) then begin
            //### für freie Kontrollbelege
            if (Rec."Document Type" = Rec."Document Type"::"Control Document") and
               (Rec."Related Planning Document No." = '') then
                Window_L.Open(CalcActValuesLbl);
            CalcRefValue_LC.CalcReferenceValueCube(Rec);
        end;
    end;

    procedure ResetPlanningDocument()
    var
        PlanDocMgmt_LC: Codeunit "BET FN Planning Document Mgt";
        msg_L: Text[30];
        DeleteLevelsForPlanDocQst: Label 'Delete Levels for Planning Document ?';
    begin
        if Rec."Document Type" = Rec."Document Type"::"Planning Document" then
            msg_L := PlanningDocumentMsg
        else
            if Rec."Document Type" = Rec."Document Type"::"Control Document" then
                msg_L := ControlDocumentMsg;
        if Confirm(DeleteLevelsForPlanDocQst, false, msg_L) then
            PlanDocMgmt_LC.ResetPlanningDocument(Rec);
    end;

    procedure ReleaseDocument()
    var
        PlanType_LT: Record "BET FN Planning Type";
        ExportPlanResult_LC: Codeunit "BET FN Export Planning Result";
        ExportPlanningDataQst: Label 'Export Planning Data?';
    begin
        if Rec."Planning Document Created" = 0DT then
            Error(DocumentNotCreatedErr);
        if not Confirm(ExportPlanningDataQst, true) then
            exit;

        if not (PlanType_LT.Get(Rec."Planning Type") and (not PlanType_LT."Write Planning Entries")) then
            ExportPlanResult_LC.ExportDocument(Rec);

        Rec."Planning Values Exported" := CreateDateTime(WorkDate(), Time());
        Rec.Status := Rec.Status::Released;
        CurrPage.Update();
    end;

    procedure ReopenPlanDoc()
    var
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
        DocumentNotReleasedErr: Label 'Document has not yet been released.';
        DocumentClosedErr: Label 'Document has already been closed.';
    begin
        if Rec.Status = Rec.Status::Open then
            Error(DocumentNotReleasedErr);

        if Rec.Status = Rec.Status::Finished then
            Error(DocumentClosedErr);

        if Rec.Status = Rec.Status::Released then begin
            Rec.Status := Rec.Status::Open;
            Rec."Planning Values Exported" := 0DT;
            CurrPage.Update();

            //### noch zugehörige Planungsposten löschen:
            PlanFunctions_LC.DeletePlanningEntries(Rec."No.");
        end;
    end;

    procedure GetValuesFromPlanningEntries()
    var
        ControlDocMgmt_LC: Codeunit "BET FN Control Document Mgt";
        DocumentExportedQst: Label 'Document already exported.\%1', Comment = '%1';
        ProcedureNotAvailableErr: Label 'Procedure only available for control document.';
    begin
        if Rec."Document Type" <> Rec."Document Type"::"Control Document" then
            Error(ProcedureNotAvailableErr);

        if Rec."Planning Document Created" = 0DT then
            Error(DocumentNotCreatedErr);

        if not Confirm(DocumentExportedQst) then
            exit;

        ControlDocMgmt_LC.ImportFromPlanningEntries(Rec, false);
    end;

    procedure UpdateDescriptions()
    var
        PlanDocMgt_LC: Codeunit "BET FN Planning Document Mgt";
        UpdateDescriptionsQst: Label 'Update descriptions in this document?';
    begin
        //### BEDAV ASH 141104...
        if not Confirm(UpdateDescriptionsQst, false) then
            exit;

        PlanDocMgt_LC.UpdateDescriptions(Rec."No.");
        //### ...BEDAV ASH 141104
    end;

    procedure PrintDoc()
    var
        PrintPlanDoc_LR: Report "BET FN Planning Fin Yr 12 Mths";
    begin

        PrintPlanDoc_LR.SetDocumentNo(Rec."No.");
        PrintPlanDoc_LR.Run();
    end;
}


namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;

page 5594891 "No. Series Administrations"
{
    ApplicationArea = All;
    Caption = 'No. Series Administrations';
    PageType = List;
    DelayedInsert = true;
    SourceTable = "No. Series Administration";
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("To Process"; Rec."To Process")
                {
                }
                field(Processed; Rec.Processed)
                {
                }
                field("Company Name"; Rec."Company Name")
                {
                }
                field("Table No."; Rec."Table No.")
                {
                }
                field("Table Caption"; Rec."Table Caption")
                {
                }
                field("Table Obsolete State"; Rec."Table Obsolete State")
                {
                    StyleExpr = StyleTableObsoleteState;
                }
                field("Field No."; Rec."Field No.")
                {
                }
                field("Field Caption"; Rec."Field Caption")
                {
                }
                field("Field Obsolete State"; Rec."Field Obsolete State")
                {
                    StyleExpr = StyleFieldObsoleteState;
                }
                field("No. Series Code"; Rec."No. Series Code")
                {
                }
                field("No. Series Description"; Rec."No. Series Description")
                {
                }
                field("No. Series Prefix Sequence"; Rec."No. Series Prefix Sequence")
                {
                }
                field("No. Series Prefix"; Rec."No. Series Prefix")
                {
                }
                field("No. Series Company Sign"; Rec."No. Series Company Sign")
                {
                }
                field("No. Series Year Sign"; Rec."No. Series Year Sign")
                {
                }
                field("No. Series No. Length"; Rec."No. Series No. Length")
                {
                }
                field("Starting Date"; Rec."Starting Date")
                {
                }
                field("Starting No."; Rec."Starting No.")
                {
                }
                field("Ending No."; Rec."Ending No.")
                {
                }
                field("Last Date Used"; Rec."Last Date Used")
                {
                }
                field("Last No. Used"; Rec."Last No. Used")
                {
                }
                field("Warning No."; Rec."Warning No.")
                {
                }
                field("Increment-by No."; Rec."Increment-by No.")
                {
                }
                field("Default Nos."; Rec."Default Nos.")
                {
                }
                field("Manual Nos."; Rec."Manual Nos.")
                {
                }
                field("Date Order"; Rec."Date Order")
                {
                }
                field(AllowGapsCtrl; AllowGaps)
                {
                    Caption = 'Allow Gaps in Nos.';
                    ToolTip = 'Specifies that a number assigned from the number series can later be deleted. This is practical for records, such as item cards and warehouse documents that, unlike financial transactions, can be deleted and cause gaps in the number sequence. This setting also means that new numbers will be generated and assigned in a faster, non-blocking way. NOTE: If an error occurs on a new record that will be assigned a number from such a number series when it is completed, the number in question will be lost, causing a gap in the sequence.';
                    Editable = false;
                }
                field(Implementation; Rec.Implementation)
                {
                    trigger OnValidate()
                    begin
                        UpdateLineActionOnPage();
                    end;
                }
                field("Processed (User)"; Rec."Processed (User)")
                {
                }
                field("Processed (Date)"; Rec."Processed (Date)")
                {
                }
                field("Processed (Time)"; Rec."Processed (Time)")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                Image = "Action";

                action(DefineBlackList)
                {
                    Caption = 'Define Black List (if it is necessary)';
                    ToolTip = 'Define combinations of tables and fields that should be blocked from having number series assigned to them. This is necessary when there are specific tables and fields that should not have number series, for example for regulatory reasons.';
                    ApplicationArea = All;
                    Image = BlanketOrder;
                    RunObject = page "No. Series Admin. Black List";
                }

                action(InitalizeAll)
                {
                    Caption = 'Initialize All';
                    ToolTip = 'Deletes all existing No. Series Administration records and reinitializes them for the selected companies. The system searches for all table fields that reference No. Series in setup tables and creates new administration records for each valid combination, skipping entries that are on the black list. A confirmation dialog and a company selection are shown before any changes are made.';
                    Image = Insert;

                    trigger OnAction()
                    begin
                        NoSeriesAdminManagement.NewInitializationNoSeriesAdministrationLines(true, true);
                    end;
                }
                action(InitializeWithExistingData)
                {
                    Caption = 'Initialize with existing data';
                    ToolTip = 'Populates all existing records in the No. Series table based on the current field values ​​within the selected tenants and their setup fields. During this process, the current no. series code is extracted from each field in the tables, and the records are updated with the corresponding number series code, description, settings (default numbers, manual numbers, etc.), and other configuration data derived from the number series definition. Existing settings are overwritten by these default values.';
                    ApplicationArea = All;
                    Image = InsertFromCheckJournal;

                    trigger OnAction()
                    begin
                        NoSeriesAdminManagement.InitializationNoSeriesAdministrationLinesWithExistingData(true);
                    end;
                }
                action(CreateNoSeriesAndAssignDeleteExistingNoSerieLines)
                {
                    Caption = 'Create No. Series and Assign to setups (delete existing No. Serie lines)';
                    ToolTip = 'Creates new number series and assigns them to the setup tables. Existing no. serie lines are deleted and replaced. The action is performed for all companies.';
                    ApplicationArea = All;
                    Image = CreateForm;

                    trigger OnAction()
                    begin
                        NoSeriesAdminManagement.CreateNoSeriesAndUpdateSetups(true, true);
                    end;
                }
                action(CreateNoSeriesAndAssignUpdateExistingNoSerieLines)
                {
                    Caption = 'Create No. Series and Assign to setups (update existing No. Serie lines)';
                    ToolTip = 'Creates new number series and assigns them to the setup tables. no. serie lines are added. The action is performed for all companies.';
                    ApplicationArea = All;
                    Image = CreateForm;

                    trigger OnAction()
                    begin
                        NoSeriesAdminManagement.CreateNoSeriesAndUpdateSetups(true, false);
                    end;
                }
            }
            group(AdditionalFunctions)
            {
                Caption = 'Additional Functions';
                action(SetProcess)
                {
                    Caption = 'Set To Process';
                    ToolTip = 'Sets the "To Process" flag for the selected records, indicating that they should be included in the next processing run.';
                    ApplicationArea = All;
                    Image = ExecuteBatch;

                    trigger OnAction()
                    var
                        NoSeriesAdministration: Record "No. Series Administration";
                    begin
                        CurrPage.SetSelectionFilter(NoSeriesAdministration);
                        NoSeriesAdminManagement.SetToProcess(NoSeriesAdministration, true);
                    end;
                }
                action(ResetProcess)
                {
                    Caption = 'Reset To Process';
                    ToolTip = 'Resets the "To Process" flag for the selected records, indicating that they should not be included in the next processing run.';
                    ApplicationArea = All;
                    Image = ExecuteBatch;

                    trigger OnAction()
                    var
                        NoSeriesAdministration: Record "No. Series Administration";
                    begin
                        CurrPage.SetSelectionFilter(NoSeriesAdministration);
                        NoSeriesAdminManagement.SetToProcess(NoSeriesAdministration, false);
                    end;
                }
                action(SetProcessed)
                {
                    Caption = 'Set Processed';
                    ToolTip = 'Sets the "Processed" flag for the selected records, indicating that they have been processed.';
                    ApplicationArea = All;
                    Image = ExecuteAndPostBatch;

                    trigger OnAction()
                    var
                        NoSeriesAdministration: Record "No. Series Administration";
                    begin
                        CurrPage.SetSelectionFilter(NoSeriesAdministration);
                        NoSeriesAdminManagement.SetProcessed(NoSeriesAdministration, true);
                    end;
                }
                action(ResetProcessed)
                {
                    Caption = 'Reset Processed';
                    ToolTip = 'Resets the "Processed" flag for the selected records, indicating that they have not been processed.';
                    ApplicationArea = All;
                    Image = ExecuteAndPostBatch;

                    trigger OnAction()
                    var
                        NoSeriesAdministration: Record "No. Series Administration";
                    begin
                        CurrPage.SetSelectionFilter(NoSeriesAdministration);
                        NoSeriesAdminManagement.SetProcessed(NoSeriesAdministration, false);
                    end;
                }
                action(CopyLinesFromCompanyToOtherCompanies)
                {
                    Caption = 'Copy Lines from Company to Other Companies';
                    ToolTip = 'Executes the Copy Lines from Company to Other Companies action.';
                    ApplicationArea = All;
                    Image = CopyWorksheet;

                    trigger OnAction()
                    begin
                        NoSeriesAdminManagement.CopyLinesFromOneCompanyToOtherCompanies();
                    end;
                }
            }
            group(Information)
            {
                Caption = 'Information';
                action(OpenSetup)
                {
                    Caption = 'Open Setup Table';
                    ToolTip = 'Opens the No. Series Setup page for the selected record, allowing you to view and edit the number series configuration for the specific table and field combination.';
                    ApplicationArea = All;
                    Image = Setup;

                    trigger OnAction()
                    begin
                        NoSeriesAdminManagement.OpenSetup(Rec);
                    end;
                }
            }
        }

        area(Promoted)
        {
            group(ProcessGroup)
            {
                Caption = 'Process';
                actionref(DefineBlackList_Promoted; DefineBlackList)
                {
                }
                actionref(InitalizeAll_Promoted; InitalizeAll)
                {
                }
                actionref(InitializeWithExistingData_Promoted; InitializeWithExistingData)
                {
                }
                actionref(CreateNoSeriesAndAssignDeleteExistingNoSerieLines_Promoted; CreateNoSeriesAndAssignDeleteExistingNoSerieLines)
                {
                }
                actionref(CreateNoSeriesAndAssignUpdateExistingNoSerieLines_Promoted; CreateNoSeriesAndAssignUpdateExistingNoSerieLines)
                {
                }
            }
            group(AdditionalFunctionsGroup)
            {
                Caption = 'Additional Functions';
                actionref(SetProcess_Promoted; SetProcess)
                {
                }
                actionref(ResetProcess_Promoted; ResetProcess)
                {
                }
                actionref(SetProcessed_Promoted; SetProcessed)
                {
                }
                actionref(ResetProcessed_Promoted; ResetProcessed)
                {
                }
            }
            group(InformationGroup)
            {
                Caption = 'Information';
                actionref(OpenSetup_Promoted; OpenSetup)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateLineActionOnPage();
        SetStyle();
    end;


    /// <summary>
    /// Updates action-related UI state based on the current administration line implementation.
    /// </summary>
    protected procedure UpdateLineActionOnPage()
    var
        NoSeriesSingle: Interface "No. Series - Single";
    begin
        NoSeriesSingle := Rec.Implementation;
        AllowGaps := NoSeriesSingle.MayProduceGaps();
    end;

    /// <summary>
    /// Sets style expressions for obsolete table and field states of the current administration line.
    /// </summary>
    local procedure SetStyle()
    begin
        StyleCellDataTable := StyleCellDataTable::None;
        StyleCellDataField := StyleCellDataField::None;

        case Rec."Table Obsolete State" of
            Rec."Table Obsolete State"::Pending:
                StyleCellDataTable := StyleCellDataTable::Ambiguous;
            Rec."Table Obsolete State"::Removed:
                StyleCellDataTable := StyleCellDataTable::Attention;
        end;

        case Rec."Field Obsolete State" of
            Rec."Field Obsolete State"::Pending:
                StyleCellDataField := StyleCellDataField::Ambiguous;
            Rec."Field Obsolete State"::Removed:
                StyleCellDataField := StyleCellDataField::Attention;
        end;
        StyleFieldObsoleteState := Format(StyleCellDataField);
        StyleTableObsoleteState := Format(StyleCellDataTable);
    end;

    var
        NoSeriesAdminManagement: Codeunit "No Series Admin Management";
        AllowGaps: Boolean;
        StyleCellDataTable: PageStyle;
        StyleCellDataField: PageStyle;
        StyleFieldObsoleteState: Text;
        StyleTableObsoleteState: Text;

}
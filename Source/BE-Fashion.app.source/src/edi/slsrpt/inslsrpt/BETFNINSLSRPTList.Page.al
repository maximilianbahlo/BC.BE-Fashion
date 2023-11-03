/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079469 "BET FN IN SLSRPT List"
{
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN SLSRPTs';
    CardPageID = "BET FN IN SLSRPT";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN SLSRPT Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Document created"; Rec."Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date (internal).';
                }
                field("Sales Period Beginning (int.)"; Rec."Sales Period Beginning (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning (internal).';
                }
                field("Sales Period End (internal)"; Rec."Sales Period End (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End (internal).';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("Message Version"; Rec."Message Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Version.';
                }
                field("Message Release"; Rec."Message Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Release.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesreport No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End.';
                }
                field("GLN Sender/Seller"; Rec."GLN Sender/Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender/Seller.';
                }
                field("GLN Receiver/Supplier"; Rec."GLN Receiver/Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver/Supplier.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                    Visible = false;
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
            action("2 - Check &IN SLSRPT (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Check IN SLSRPT (Selection)';
                ToolTip = '2 - Check IN SLSRPT (Selection)';
                Image = Approve;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    RecordVariant: Variant;
                    CheckInSlsrptDocQst: Label 'Check %1 IN SLSRPT Documents?', Comment = '%1';
                begin
                    INSLSRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);
                    if Confirm(CheckInSlsrptDocQst, false, INSLSRPTHeader_LT.Count(), Rec."No.") then begin
                        //INSLSRPTMgt_LC.BatchCheckINSLSRPT(INSLSRPTHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("SLSRPT Message name");

                        RecordVariant := INSLSRPTHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."SLSRPT Message name", RecordVariant, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Verarbeite IN SLSRPT (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Verarbeite IN SLSRPT (Selection)';
                ToolTip = '2 - Verarbeite IN SLSRPT (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22601 Pending removal - action will be replaced by new action Process IN SLSRPT (Selection)';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    RecordVariant: Variant;
                    ProcessInSlsrptDocQst: Label 'Do you want to process %1 IN SLSRPT Documents?', Comment = '%1';
                begin
                    INSLSRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);

                    if Confirm(ProcessInSlsrptDocQst, false, INSLSRPTHeader_LT.Count(), Rec."No.") then begin
                        //INSLSRPTMgt_LC.BatchProcessInSLSRPT(INSLSRPTHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("SLSRPT Message name");
                        RecordVariant := INSLSRPTHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."SLSRPT Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Process IN SLSRPT (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Process IN SLSRPT (Selection)';
                ToolTip = '2 - Process IN SLSRPT (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    RecordVariant: Variant;
                    ProcessInSlsrptDocQst: Label 'Do you want to process %1 IN SLSRPT Documents?', Comment = '%1';
                begin
                    INSLSRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);

                    if Confirm(ProcessInSlsrptDocQst, false, INSLSRPTHeader_LT.Count(), Rec."No.") then begin
                        //INSLSRPTMgt_LC.BatchProcessInSLSRPT(INSLSRPTHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("SLSRPT Message name");
                        RecordVariant := INSLSRPTHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."SLSRPT Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("Archive Documents manually (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Archive Documents manually (Selection)';
                Tooltip = 'Archive Documents manually (Selection)';
                Image = DeleteAllBreakpoints;

                trigger OnAction()
                var
                    INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                    EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                    RecRef_LTR: RecordRef;
                begin
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);
                    RecRef_LTR.GetTable(INSLSRPTHeader_LT);
                    EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("2 - Check &IN SLSRPT (Selection)_Promoted"; "2 - Check &IN SLSRPT (Selection)")
                {
                }
#pragma warning disable AL0432
                actionref("2 - &Verarbeite IN SLSRPT (Selection)_Promoted"; "2 - &Verarbeite IN SLSRPT (Selection)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22601 Pending removal - action will be replaced by new action Process IN SLSRPT (Selection)';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("2 - &Process IN SLSRPT (Selection)_Promoted"; "2 - &Process IN SLSRPT (Selection)")
                {
                }
            }
        }
    }
}
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079469 "BET FN IN SLSRPT List"
{
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN SLSRPTs';
    CardPageId = "BET FN IN SLSRPT";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN SLSRPT Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("Document created"; Rec."Document created")
                {
                    ToolTip = 'Specifies if the Document has been created.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ToolTip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ToolTip = 'Specifies the Document Creation Time.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                    ToolTip = 'Specifies the Document Date (internal).';
                }
                field("Sales Period Beginning (int.)"; Rec."Sales Period Beginning (int.)")
                {
                    ToolTip = 'Specifies the Sales Period Beginning (internal).';
                }
                field("Sales Period End (internal)"; Rec."Sales Period End (internal)")
                {
                    ToolTip = 'Specifies the Sales Period End (internal).';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ToolTip = 'Specifies the Currency Code (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ToolTip = 'Specifies the Message Name.';
                }
                field("Message Version"; Rec."Message Version")
                {
                    ToolTip = 'Specifies the Message Version.';
                }
                field("Message Release"; Rec."Message Release")
                {
                    ToolTip = 'Specifies the Message Release.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ToolTip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ToolTip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ToolTip = 'Specifies the Record Key 2.';
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    ToolTip = 'Specifies the Salesreport No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ToolTip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ToolTip = 'Specifies the Sales Period End.';
                }
                field("GLN Sender/Seller"; Rec."GLN Sender/Seller")
                {
                    ToolTip = 'Specifies the GLN Sender/Seller.';
                }
                field("GLN Receiver/Supplier"; Rec."GLN Receiver/Supplier")
                {
                    ToolTip = 'Specifies the GLN Receiver/Supplier.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ToolTip = 'Specifies the Purchasing Department.';
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("2 - Check &IN SLSRPT (Selection)")
            {
                Caption = '2 - Check IN SLSRPT (Selection)';
                ToolTip = '2 - Check IN SLSRPT (Selection)';
                Image = Approve;
                ShortcutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CheckInSlsrptDocQst: Label 'Check %1 IN SLSRPT Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INSLSRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);
                    if ConfirmManagement.GetResponse(StrSubstNo(CheckInSlsrptDocQst, INSLSRPTHeader_LT.Count(), Rec."No."), false) then begin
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
                Caption = '2 - Verarbeite IN SLSRPT (Selection)';
                ToolTip = '2 - Verarbeite IN SLSRPT (Selection)';
                Image = New;
                ShortcutKey = 'Ctrl+2';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22601 Pending removal - action will be replaced by new action Process IN SLSRPT (Selection)';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcessInSlsrptDocQst: Label 'Do you want to process %1 IN SLSRPT Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INSLSRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);

                    if ConfirmManagement.GetResponse(StrSubstNo(ProcessInSlsrptDocQst, INSLSRPTHeader_LT.Count(), Rec."No."), false) then begin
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
                Caption = '2 - Process IN SLSRPT (Selection)';
                ToolTip = '2 - Process IN SLSRPT (Selection)';
                Image = New;
                ShortcutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcessInSlsrptDocQst: Label 'Do you want to process %1 IN SLSRPT Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INSLSRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);

                    if ConfirmManagement.GetResponse(StrSubstNo(ProcessInSlsrptDocQst, INSLSRPTHeader_LT.Count(), Rec."No."), false) then begin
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
                Caption = 'Archive Documents manually (Selection)';
                ToolTip = 'Archive Documents manually (Selection)';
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
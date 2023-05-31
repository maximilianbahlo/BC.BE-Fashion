/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079495 "BET FN IN DESADV List"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN DESADVs';
    CardPageID = "BET FN IN DESADV";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN DESADV Header";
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
                    Caption = 'Document created';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of the last created warehouse receipt.';
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of the last posted warehouse receipt.';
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
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Delivery Receipt Date (int.)"; Rec."Delivery Receipt Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt Date (internal).';
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No. (internal).';
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Vendor (internal).';
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Participant Name.';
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
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver Name.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
            }
        }
        area(factboxes)
        {
            part("EDI Sender Information"; "BET FN EDI Participant FactBox")
            {
                ApplicationArea = All;
                Caption = 'EDI Sender Information';
                SubPageLink = GLN = FIELD("GLN Vendor (internal)"),
                              "Source Type" = CONST(Vendor);
            }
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
            action("1 - Check &IN DESADV (Selection)")
            {
                ApplicationArea = All;
                Caption = '1 - Check IN DESADV (Selection)';
                ToolTip = '1 - Check IN DESADV (Selection)';
                Image = Approve;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    RecordVariant: Variant;
                    CheckInDesadvDocQst: Label 'Check %1 IN DESADV Documents?', Comment = '%1';
                begin
                    INDESADVHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INDESADVHeader_LT);
                    if Confirm(StrSubstNo(CheckInDesadvDocQst, INDESADVHeader_LT.Count()), false) then begin
                        //INDESADVMgt_LC.BatchCheckINDESADV(INDESADVHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("DESADV Message name");

                        RecordVariant := INDESADVHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."DESADV Message name", RecordVariant, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Verarbeite IN DESADV (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Verarbeite IN DESADV (Selection)';
                ToolTip = '2 - Verarbeite IN DESADV (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action 2 - Process IN DESADV (Selection)';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    RecordVariant: Variant;
                    ProcessInDesadvDocQst: Label 'Do you want to process %1 IN DESADV Documents?', Comment = '%1';
                begin
                    INDESADVHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INDESADVHeader_LT);

                    if Confirm(StrSubstNo(ProcessInDesadvDocQst, INDESADVHeader_LT.Count()), false) then begin
                        //INDESADVMgt_LC.BatchProcessInDESADV(INDESADVHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("DESADV Message name");
                        RecordVariant := INDESADVHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."DESADV Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - Process IN DESADV (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Process IN DESADV (Selection)';
                Tooltip = '2 - Process IN DESADV (Selection).';
                Image = New;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    RecordVariant: Variant;
                    ProcessInDesadvDocQst: Label 'Do you want to process %1 IN DESADV Documents?', Comment = '%1';
                begin
                    INDESADVHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INDESADVHeader_LT);

                    if Confirm(StrSubstNo(ProcessInDesadvDocQst, INDESADVHeader_LT.Count()), false) then begin
                        //INDESADVMgt_LC.BatchProcessInDESADV(INDESADVHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("DESADV Message name");
                        RecordVariant := INDESADVHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."DESADV Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("Archive Documents manually")
            {
                ApplicationArea = All;
                Caption = 'Archive Documents manually';
                Tooltip = 'Archive Documents manually';
                Image = DeleteAllBreakpoints;

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                    EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                    RecRef_LTR: RecordRef;
                begin
                    CurrPage.SetSelectionFilter(INDESADVHeader_LT);
                    RecRef_LTR.GetTable(INDESADVHeader_LT);
                    EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                end;
            }
        }
        area(navigation)
        {
            action(VERPAC)
            {
                ApplicationArea = All;
                Caption = 'VERPAC';
                Tooltip = 'VERPAC';
                Image = List;
                RunObject = Page "BET FN VERPAC";
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("1 - Check &IN DESADV (Selection)_Promoted"; "1 - Check &IN DESADV (Selection)")
                {
                }
                actionref("2 - &Verarbeite IN DESADV (Selection)_Promoted"; "2 - &Verarbeite IN DESADV (Selection)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action 2 - Process IN DESADV (Selection)';
                    ObsoleteTag = '21.4';
                }
                actionref("2 - Process IN DESADV (Selection)_Promoted"; "2 - Process IN DESADV (Selection)")
                {
                }
            }
        }
    }
}
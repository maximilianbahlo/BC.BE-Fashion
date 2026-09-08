/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079495 "BET FN IN DESADV List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = r;
    ApplicationArea = All;
    Caption = 'IN DESADVs';
    CardPageId = "BET FN IN DESADV";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN DESADV Header";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN IN DESADV Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Document created"; Rec."Document created")
                {
                    Caption = 'Document created';
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                }
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                    Visible = false;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Delivery Receipt Date (int.)"; Rec."Delivery Receipt Date (int.)")
                {
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part("EDI Sender Information"; "BET FN EDI Participant FactBox")
            {
                Caption = 'EDI Sender Information';
                SubPageLink = GLN = field("GLN Vendor (internal)"),
                              "SourceType" = const(Vendor);
            }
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
            action("1 - Check &IN DESADV (Selection)")
            {
                Caption = '1 - Check IN DESADV (Selection)';
                ToolTip = '1 - Check IN DESADV (Selection)';
                Image = Approve;
                ShortcutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CheckInDesadvDocQst: Label 'Check %1 IN DESADV Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INDESADVHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INDESADVHeader_LT);
                    if ConfirmManagement.GetResponse(StrSubstNo(CheckInDesadvDocQst, INDESADVHeader_LT.Count()), false) then begin
                        //INDESADVMgt_LC.BatchCheckINDESADV(INDESADVHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("DESADV Message name");

                        RecordVariant := INDESADVHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."DESADV Message name", RecordVariant, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - Process IN DESADV (Selection)")
            {
                Caption = '2 - Process IN DESADV (Selection)';
                ToolTip = '2 - Process IN DESADV (Selection).';
                Image = New;
                ShortcutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcessInDesadvDocQst: Label 'Do you want to process %1 IN DESADV Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INDESADVHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INDESADVHeader_LT);

                    if ConfirmManagement.GetResponse(StrSubstNo(ProcessInDesadvDocQst, INDESADVHeader_LT.Count()), false) then begin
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
                Caption = 'Archive Documents manually';
                ToolTip = 'Archive Documents manually';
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
        area(Navigation)
        {
            action(VERPAC)
            {
                Caption = 'VERPAC';
                ToolTip = 'VERPAC';
                Image = List;
                RunObject = page "BET FN VERPAC";
                RunPageLink = "Document No." = field("No.");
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
                actionref("2 - Process IN DESADV (Selection)_Promoted"; "2 - Process IN DESADV (Selection)")
                {
                }
            }
        }
    }
}
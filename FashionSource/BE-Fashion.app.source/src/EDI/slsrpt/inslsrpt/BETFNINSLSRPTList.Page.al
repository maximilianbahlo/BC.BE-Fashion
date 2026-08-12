/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079469 "BET FN IN SLSRPT List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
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
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN IN SLSRPT Header" = r;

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
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Document created"; Rec."Document created")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                }
                field("Document Creation Time"; Rec."Document Creation Time")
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
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                }
                field("Sales Period Beginning (int.)"; Rec."Sales Period Beginning (int.)")
                {
                }
                field("Sales Period End (internal)"; Rec."Sales Period End (internal)")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
                }
                field("Message Version"; Rec."Message Version")
                {
                }
                field("Message Release"; Rec."Message Release")
                {
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                }
                field("GLN Sender/Seller"; Rec."GLN Sender/Seller")
                {
                }
                field("GLN Receiver/Supplier"; Rec."GLN Receiver/Supplier")
                {
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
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
                    ConfirmManagement: Codeunit "Confirm Management";
                    CheckInSlsrptDocQst: Label 'Check %1 IN SLSRPT Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INSLSRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);
                    if ConfirmManagement.GetResponse(StrSubstNo(CheckInSlsrptDocQst, Rec."No."), false) then begin
                        //INSLSRPTMgt_LC.BatchCheckINSLSRPT(INSLSRPTHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("SLSRPT Message name");

                        RecordVariant := INSLSRPTHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."SLSRPT Message name", RecordVariant, false);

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
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcessInSlsrptDocQst: Label 'Do you want to process %1 IN SLSRPT Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INSLSRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);

                    if ConfirmManagement.GetResponse(StrSubstNo(ProcessInSlsrptDocQst, Rec."No."), false) then begin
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
            action("Archive Document as duplicate manually (Selection)")
            {
                Caption = 'Archive Document as duplicate manually (Selection)';
                ToolTip = 'Archive the selected documents as duplicate manually. This is needed because another version of the SLSRPT cannot be processed because it has the same "Salesrport No.".';
                Image = DeleteAllBreakpoints;

                trigger OnAction()
                var
                    BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
                    BETFNINSLSMgt: Codeunit "BET FN IN SLSRPT Mgt";
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                    RecRef: RecordRef;
                begin
                    CurrPage.SetSelectionFilter(BETFNINSLSRPTHeader);
                    BETFNINSLSMgt.SetDuplicate(BETFNINSLSRPTHeader, true);
                    RecRef.GetTable(BETFNINSLSRPTHeader);
                    BETFNEDIMgt.MoveEDIRecordManualToArchive(RecRef);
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
                actionref("2 - &Process IN SLSRPT (Selection)_Promoted"; "2 - &Process IN SLSRPT (Selection)")
                {
                }
            }
        }
    }
}
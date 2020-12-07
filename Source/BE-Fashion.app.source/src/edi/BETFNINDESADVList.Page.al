/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079495 "BET FN IN DESADV List"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN DESADV List';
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
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Document created"; "Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                    Caption = 'Document created';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Posted Document No."; "Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document No.';
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Delivery Receipt Date (int.)"; "Delivery Receipt Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt Date (internal).';
                }
                field("Delivery Receipt No. (int.)"; "Delivery Receipt No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No. (internal).';
                }
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Vendor (internal).';
                }
                field("GLN Participant Name"; "GLN Participant Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Participant Name.';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; "ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("Receiver Name"; "Receiver Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver Name.';
                }
                field("ID Sender"; "ID Sender")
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
                Caption = '1 - Check &IN DESADV (Selection)';
                Tooltip = '1 - Check &IN DESADV (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                    INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    CheckInDesadvDocQst: Label 'Check %1 IN DESADV Documents?', Comment = '%1';
                begin
                    INDESADVHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INDESADVHeader_LT);
                    if Confirm(StrSubstNo(CheckInDesadvDocQst, INDESADVHeader_LT.Count()), false) then
                        INDESADVMgt_LC.BatchCheckINDESADV(INDESADVHeader_LT);
                end;
            }
            action("2 - &Verarbeite IN DESADV (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - &Verarbeite IN DESADV (Selection)';
                Tooltip = '2 - &Verarbeite IN DESADV (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                    INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                    ProcessInDesadvDocQst: Label 'Do you want to process %1 IN DESADV Documents?', Comment = '%1';
                begin
                    INDESADVHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INDESADVHeader_LT);
                    if Confirm(StrSubstNo(ProcessInDesadvDocQst, INDESADVHeader_LT.Count()), false) then
                        INDESADVMgt_LC.BatchProcessInDESADV(INDESADVHeader_LT, false);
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
    }
}


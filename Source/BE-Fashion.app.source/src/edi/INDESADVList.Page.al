page 5079495 "IN DESADV List"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN DESADV List';
    CardPageID = "IN DESADV";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN DESADV Header";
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
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Document created"; "Document created")
                {
                    Caption = 'Document created';
                }
                field("Document No."; "Document No.")
                {
                }
                field("Posted Document No."; "Posted Document No.")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Delivery Receipt Date (int.)"; "Delivery Receipt Date (int.)")
                {
                }
                field("Delivery Receipt No. (int.)"; "Delivery Receipt No. (int.)")
                {
                }
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                }
                field("GLN Participant Name"; "GLN Participant Name")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Message Name"; "Message Name")
                {
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("Receiver Name"; "Receiver Name")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
            }
        }
        area(factboxes)
        {
            part("EDI Sender Information"; "EDI Participant FactBox")
            {
                Caption = 'EDI Sender Information';
                SubPageLink = GLN = FIELD("GLN Vendor (internal)"),
                              "Source Type" = CONST(Vendor);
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
        area(processing)
        {
            action("1 - Check &IN DESADV (Selection)")
            {
                Caption = '1 - Check &IN DESADV (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "IN DESADV Header";
                    INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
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
                Caption = '2 - &Verarbeite IN DESADV (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "IN DESADV Header";
                    INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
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
                Caption = 'Archive Documents manually';
                Image = DeleteAllBreakpoints;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;

                trigger OnAction()
                var
                    INDESADVHeader_LT: Record "IN DESADV Header";
                    EDIMgt_LC: Codeunit "EDI Mgt.";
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
                Caption = 'VERPAC';
                Image = List;
                RunObject = Page VERPAC;
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
    }
}


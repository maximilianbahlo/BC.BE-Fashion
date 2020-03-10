page 5079480 "IN ORDRSP List"
{
    // BEDAV BL 02.02.2017 : Layout

    Caption = 'IN ORDRSP List';
    CardPageID = "IN ORDRSP";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN ORDRSP Header";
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
                    Visible = false;
                }
                field("Document Type"; "Document Type")
                {
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                    Visible = false;
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                    Visible = false;
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                }
                field("Currency Factor (internal)"; "Currency Factor (internal)")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("Customer Order No. (internal)"; "Customer Order No. (internal)")
                {
                }
                field("Vendor Order No. (internal)"; "Vendor Order No. (internal)")
                {
                }
                field("Order Response No. (internal)"; "Order Response No. (internal)")
                {
                }
                field("Order Response Date (internal)"; "Order Response Date (internal)")
                {
                }
                field("Record Key"; "Record Key")
                {
                    Visible = false;
                }
                field("Message Name"; "Message Name")
                {
                    Visible = false;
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
                field("GLN Participant Name"; "GLN Participant Name")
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
            action("2 - Check &IN ORDRSP (Selection)")
            {
                Caption = '2 - Check &IN ORDRSP (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "IN ORDRSP Header";
                    INORDRSPMgt_LC: Codeunit "IN ORDRSP Mgt.";
                    CheckInOrdrspDocQst: Label 'Check %1 IN ORDRSP Documents?', Comment = '%1';
                begin
                    INORDRSPHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);
                    if Confirm(CheckInOrdrspDocQst, false, INORDRSPHeader_LT.Count(), "No.") then
                        INORDRSPMgt_LC.BatchCheckINORDRSP(INORDRSPHeader_LT);
                end;
            }
            action("2 - &Verarbeite IN ORDRSP (Selection)")
            {
                Caption = '2 - &Verarbeite IN ORDRSP (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "IN ORDRSP Header";
                    INORDRSPMgt_LC: Codeunit "IN ORDRSP Mgt.";
                    ProcessInOrdrspDocQst: Label 'Do you want to process %1 IN ORDRSP Documents?', Comment = '%1';
                begin
                    INORDRSPHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);
                    if Confirm(ProcessInOrdrspDocQst, false, INORDRSPHeader_LT.Count(), "No.") then
                        INORDRSPMgt_LC.BatchProcessInORDRSP(INORDRSPHeader_LT, false);
                end;
            }
            action("Archive Documents (Selection)")
            {
                Caption = 'Archive Documents (Selection)';
                Image = DeleteAllBreakpoints;

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "IN ORDRSP Header";
                    EDIMgt_LC: Codeunit "EDI Mgt.";
                    RecRef_LTR: RecordRef;
                begin
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);
                    RecRef_LTR.GetTable(INORDRSPHeader_LT);
                    EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                end;
            }
        }
    }
}


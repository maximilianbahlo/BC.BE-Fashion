page 5079474 "IN INVRPT List"
{
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN INVRPT List';
    CardPageID = "IN INVRPT";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN INVRPT Header";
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
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                }
                field("Inventory Calculated"; "Inventory Calculated")
                {
                }
                field("Item Jnl. Templ."; "Item Jnl. Templ.")
                {
                }
                field("Item Jnl. Name"; "Item Jnl. Name")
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
                field("Inventory Report Date (int.)"; "Inventory Report Date (int.)")
                {
                }
                field("Location Code (internal)"; "Location Code (internal)")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Message Name"; "Message Name")
                {
                }
                field("Message Version"; "Message Version")
                {
                }
                field("Message Release"; "Message Release")
                {
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field("GLN Seller"; "GLN Seller")
                {
                }
                field("GLN Supplier"; "GLN Supplier")
                {
                }
                field("GLN Reporter"; "GLN Reporter")
                {
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                }
                field("GLN Location"; "GLN Location")
                {
                }
                field("Report Document Type"; "Report Document Type")
                {
                }
                field("GLN Sender Location"; "GLN Sender Location")
                {
                }
                field("GLN Receiver Location"; "GLN Receiver Location")
                {
                }
                field("Transfer Date"; "Transfer Date")
                {
                }
                field("Department of Branch Inv. Rep."; "Department of Branch Inv. Rep.")
                {
                }
                field("Department of Receiving Branch"; "Department of Receiving Branch")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "IN INVRPT Statistic FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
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
            action("2 - Check &IN INVRPT (Selection)")
            {
                Caption = '2 - Check &IN INVRPT (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "IN INVRPT Header";
                    ININVRPTMgt_LC: Codeunit "IN INVRPT Mgt.";
                    CheckInInvrptDocQst: Label 'Check %1 IN INVRPT Documents?', Comment = '%1';
                begin
                    ININVRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVRPTHeader_LT);
                    if Confirm(CheckInInvrptDocQst, false, ININVRPTHeader_LT.Count(), "No.") then
                        ININVRPTMgt_LC.BatchCheckInInvrpt(ININVRPTHeader_LT);
                end;
            }
            action("2 - &Verarbeite IN INVRPT (Selection)")
            {
                Caption = '2 - &Verarbeite IN INVRPT (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "IN INVRPT Header";
                    ININVRPTMgt_LC: Codeunit "IN INVRPT Mgt.";
                    ProcessInInvrptDocQst: Label 'Do you want to process %1 IN INVRPT Documents?', Comment = '%1';
                begin
                    ININVRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVRPTHeader_LT);
                    if Confirm(ProcessInInvrptDocQst, false, ININVRPTHeader_LT.Count(), "No.") then
                        ININVRPTMgt_LC.BatchProcessInInvrpt(ININVRPTHeader_LT, false);
                end;
            }
            action("Archive Documents manually (Selection)")
            {
                Caption = 'Archive Documents manually (Selection)';
                Image = DeleteAllBreakpoints;

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "IN INVRPT Header";
                    EDIMgt_LC: Codeunit "EDI Mgt.";
                    RecRef_LTR: RecordRef;
                begin
                    CurrPage.SetSelectionFilter(ININVRPTHeader_LT);
                    RecRef_LTR.GetTable(ININVRPTHeader_LT);
                    EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                end;
            }
        }
    }
}


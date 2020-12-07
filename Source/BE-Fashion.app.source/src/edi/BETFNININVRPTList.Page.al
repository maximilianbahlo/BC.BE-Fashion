/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079474 "BET FN IN INVRPT List"
{
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN INVRPT List';
    CardPageID = "BET FN IN INVRPT";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN INVRPT Header";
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
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
                field("Inventory Calculated"; "Inventory Calculated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Calculated.';
                }
                field("Item Jnl. Templ."; "Item Jnl. Templ.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Jnl. Templ.';
                }
                field("Item Jnl. Name"; "Item Jnl. Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Jnl. Name.';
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
                field("Inventory Report Date (int.)"; "Inventory Report Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date (internal).';
                }
                field("Location Code (internal)"; "Location Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code (internal).';
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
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
                field("Message Version"; "Message Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Version.';
                }
                field("Message Release"; "Message Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Release.';
                }
                field("ID Receiver"; "ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; "ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; "Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report No.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date.';
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("GLN Seller"; "GLN Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Seller.';
                }
                field("GLN Supplier"; "GLN Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Supplier.';
                }
                field("GLN Reporter"; "GLN Reporter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Reporter.';
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                }
                field("GLN Location"; "GLN Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Location.';
                }
                field("Report Document Type"; "Report Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report Document Type.';
                }
                field("GLN Sender Location"; "GLN Sender Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender Location.';
                }
                field("GLN Receiver Location"; "GLN Receiver Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver Location.';
                }
                field("Transfer Date"; "Transfer Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date.';
                }
                field("Department of Branch Inv. Rep."; "Department of Branch Inv. Rep.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Branch Inv. Rep.';
                }
                field("Department of Receiving Branch"; "Department of Receiving Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Receiving Branch.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "BET FN IN INVRPT Stats FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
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
            action("2 - Check &IN INVRPT (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Check &IN INVRPT (Selection)';
                Tooltip = '2 - Check &IN INVRPT (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                    ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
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
                ApplicationArea = All;
                Caption = '2 - &Verarbeite IN INVRPT (Selection)';
                Tooltip = '2 - &Verarbeite IN INVRPT (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                    ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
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
                ApplicationArea = All;
                Caption = 'Archive Documents manually (Selection)';
                Tooltip = 'Archive Documents manually (Selection)';
                Image = DeleteAllBreakpoints;

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                    EDIMgt_LC: Codeunit "BET FN EDI Mgt";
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


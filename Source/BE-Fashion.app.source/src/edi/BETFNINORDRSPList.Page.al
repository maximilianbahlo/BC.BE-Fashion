/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079480 "BET FN IN ORDRSP List"
{
    // BEDAV BL 02.02.2017 : Layout

    ApplicationArea = All;
    Caption = 'IN ORDRSP List';
    CardPageID = "BET FN IN ORDRSP";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN ORDRSP Header";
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
                    Visible = false;
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                    Visible = false;
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                    Visible = false;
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
                    Visible = false;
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
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Vendor (internal).';
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Vendor No.';
                }
                field("Currency Factor (internal)"; "Currency Factor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (internal).';
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Customer Order No. (internal)"; "Customer Order No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No. (internal).';
                }
                field("Vendor Order No. (internal)"; "Vendor Order No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No. (internal).';
                }
                field("Order Response No. (internal)"; "Order Response No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No. (internal).';
                }
                field("Order Response Date (internal)"; "Order Response Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response Date (internal).';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                    Visible = false;
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                    Visible = false;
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
                field("GLN Participant Name"; "GLN Participant Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Participant Name.';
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
            action("2 - Check &IN ORDRSP (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Check &IN ORDRSP (Selection)';
                Tooltip = '2 - Check &IN ORDRSP (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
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
                ApplicationArea = All;
                Caption = '2 - &Verarbeite IN ORDRSP (Selection)';
                Tooltip = '2 - &Verarbeite IN ORDRSP (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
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
                ApplicationArea = All;
                Caption = 'Archive Documents (Selection)';
                Tooltip = 'Archive Documents (Selection)';
                Image = DeleteAllBreakpoints;

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    EDIMgt_LC: Codeunit "BET FN EDI Mgt";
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


/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079480 "BET FN IN ORDRSP List"
{
    // BEDAV BL 02.02.2017 : Layout

    ApplicationArea = All;
    Caption = 'IN ORDRSPs';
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
                    Visible = false;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                    Visible = false;
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                    Visible = false;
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
                    Visible = false;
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
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Vendor (internal).';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Vendor No.';
                }
                field("Currency Factor (internal)"; Rec."Currency Factor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (internal).';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Customer Order No. (internal)"; Rec."Customer Order No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No. (internal).';
                }
                field("Vendor Order No. (internal)"; Rec."Vendor Order No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No. (internal).';
                }
                field("Order Response No. (internal)"; Rec."Order Response No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No. (internal).';
                }
                field("Order Response Date (internal)"; Rec."Order Response Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response Date (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                    Visible = false;
                }
                field("Message Name"; Rec."Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                    Visible = false;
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
                field("GLN Participant Name"; Rec."GLN Participant Name")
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
                Caption = '2 - Check IN ORDRSP (Selection)';
                ToolTip = '2 - Check IN ORDRSP (Selection)';
                Image = Approve;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
                    RecordVariant: Variant;
                    CheckInOrdrspDocQst: Label 'Check %1 IN ORDRSP Documents?', Comment = '%1';
                begin
                    INORDRSPHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);
                    if Confirm(CheckInOrdrspDocQst, false, INORDRSPHeader_LT.Count(), Rec."No.") then begin
                        //INORDRSPMgt_LC.BatchCheckINORDRSP(INORDRSPHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("ORDRSP Message name");

                        RecordVariant := INORDRSPHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."ORDRSP Message name", RecordVariant, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Verarbeite IN ORDRSP (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Verarbeite IN ORDRSP (Selection)';
                ToolTip = '2 - Verarbeite IN ORDRSP (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22597 Pending removal - action will be replaced by new action Process IN ORDRSP (Selection)';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
                    RecordVariant: Variant;
                    ProcessInOrdrspDocQst: Label 'Do you want to process %1 IN ORDRSP Documents?', Comment = '%1';
                begin
                    INORDRSPHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);

                    if Confirm(ProcessInOrdrspDocQst, false, INORDRSPHeader_LT.Count(), Rec."No.") then begin
                        //INORDRSPMgt_LC.BatchProcessInORDRSP(INORDRSPHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("ORDRSP Message name");
                        RecordVariant := INORDRSPHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."ORDRSP Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Process IN ORDRSP (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Process IN ORDRSP (Selection)';
                ToolTip = '2 - Process IN ORDRSP (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
                    RecordVariant: Variant;
                    ProcessInOrdrspDocQst: Label 'Do you want to process %1 IN ORDRSP Documents?', Comment = '%1';
                begin
                    INORDRSPHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);

                    if Confirm(ProcessInOrdrspDocQst, false, INORDRSPHeader_LT.Count(), Rec."No.") then begin
                        //INORDRSPMgt_LC.BatchProcessInORDRSP(INORDRSPHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("ORDRSP Message name");
                        RecordVariant := INORDRSPHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."ORDRSP Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("2 - Check &IN ORDRSP (Selection)_Promoted"; "2 - Check &IN ORDRSP (Selection)")
                {
                }
                actionref("2 - &Verarbeite IN ORDRSP (Selection)_Promoted"; "2 - &Verarbeite IN ORDRSP (Selection)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22597 Pending removal - action will be replaced by new action Process IN ORDRSP (Selection)';
                    ObsoleteTag = '21.3';
                }
                actionref("2 - &Process IN ORDRSP (Selection)_Promoted"; "2 - &Process IN ORDRSP (Selection)")
                {
                }
            }
        }
    }
}
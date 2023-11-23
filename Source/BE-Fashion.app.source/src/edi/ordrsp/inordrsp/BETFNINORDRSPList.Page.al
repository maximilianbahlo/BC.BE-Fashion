/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079480 "BET FN IN ORDRSP List"
{
    // BEDAV BL 02.02.2017 : Layout

    ApplicationArea = All;
    Caption = 'IN ORDRSPs';
    CardPageId = "BET FN IN ORDRSP";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN ORDRSP Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("Document created"; Rec."Document created")
                {
                    ToolTip = 'Specifies if the Document has been created.';
                    Visible = false;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Visible = false;
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ToolTip = 'Specifies the Document Creation Date.';
                    Visible = false;
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ToolTip = 'Specifies the Document Creation Time.';
                    Visible = false;
                }
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                    Visible = false;
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ToolTip = 'Specifies the EDI Partner Description.';
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                    ToolTip = 'Specifies the GLN Vendor (internal).';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    ToolTip = 'Specifies the Pay-to Vendor No.';
                }
                field("Currency Factor (internal)"; Rec."Currency Factor (internal)")
                {
                    ToolTip = 'Specifies the Currency Factor (internal).';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ToolTip = 'Specifies the Currency Code (internal).';
                }
                field("Customer Order No. (internal)"; Rec."Customer Order No. (internal)")
                {
                    ToolTip = 'Specifies the Customer Order No. (internal).';
                }
                field("Vendor Order No. (internal)"; Rec."Vendor Order No. (internal)")
                {
                    ToolTip = 'Specifies the Vendor Order No. (internal).';
                }
                field("Order Response No. (internal)"; Rec."Order Response No. (internal)")
                {
                    ToolTip = 'Specifies the Order Response No. (internal).';
                }
                field("Order Response Date (internal)"; Rec."Order Response Date (internal)")
                {
                    ToolTip = 'Specifies the Order Response Date (internal).';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                    Visible = false;
                }
                field("Message Name"; Rec."Message Name")
                {
                    ToolTip = 'Specifies the Message Name.';
                    Visible = false;
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ToolTip = 'Specifies the Receiver ID.';
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                    ToolTip = 'Specifies the Receiver Name.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ToolTip = 'Specifies the Sender ID.';
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                    ToolTip = 'Specifies the GLN Participant Name.';
                }
            }
        }
        area(FactBoxes)
        {
            part("EDI Sender Information"; "BET FN EDI Participant FactBox")
            {
                Caption = 'EDI Sender Information';
                SubPageLink = GLN = field("GLN Vendor (internal)"),
                              "Source Type" = const(Vendor);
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
            action("2 - Check &IN ORDRSP (Selection)")
            {
                Caption = '2 - Check IN ORDRSP (Selection)';
                ToolTip = '2 - Check IN ORDRSP (Selection)';
                Image = Approve;
                ShortcutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CheckInOrdrspDocQst: Label 'Check %1 IN ORDRSP Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INORDRSPHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);
                    if ConfirmManagement.GetResponse(StrSubstNo(CheckInOrdrspDocQst, INORDRSPHeader_LT.Count(), Rec."No."), false) then begin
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
                Caption = '2 - Verarbeite IN ORDRSP (Selection)';
                ToolTip = '2 - Verarbeite IN ORDRSP (Selection)';
                Image = New;
                ShortcutKey = 'Ctrl+2';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22597 Pending removal - action will be replaced by new action Process IN ORDRSP (Selection)';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcessInOrdrspDocQst: Label 'Do you want to process %1 IN ORDRSP Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INORDRSPHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);

                    if ConfirmManagement.GetResponse(StrSubstNo(ProcessInOrdrspDocQst, INORDRSPHeader_LT.Count(), Rec."No."), false) then begin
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
                Caption = '2 - Process IN ORDRSP (Selection)';
                ToolTip = '2 - Process IN ORDRSP (Selection)';
                Image = New;
                ShortcutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcessInOrdrspDocQst: Label 'Do you want to process %1 IN ORDRSP Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    INORDRSPHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(INORDRSPHeader_LT);

                    if ConfirmManagement.GetResponse(StrSubstNo(ProcessInOrdrspDocQst, INORDRSPHeader_LT.Count(), Rec."No."), false) then begin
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
                Caption = 'Archive Documents (Selection)';
                ToolTip = 'Archive Documents (Selection)';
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
#pragma warning disable AL0432
                actionref("2 - &Verarbeite IN ORDRSP (Selection)_Promoted"; "2 - &Verarbeite IN ORDRSP (Selection)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22597 Pending removal - action will be replaced by new action Process IN ORDRSP (Selection)';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("2 - &Process IN ORDRSP (Selection)_Promoted"; "2 - &Process IN ORDRSP (Selection)")
                {
                }
            }
        }
    }
}
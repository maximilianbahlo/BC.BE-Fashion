/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079474 "BET FN IN INVRPT List"
{
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN INVRPTs';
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
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
                field("Inventory Calculated"; Rec."Inventory Calculated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Calculated.';
                }
                field("Item Jnl. Templ."; Rec."Item Jnl. Templ.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Jnl. Templ.';
                }
                field("Item Jnl. Name"; Rec."Item Jnl. Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Jnl. Name.';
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
                }
                field("Inventory Report Date (int.)"; Rec."Inventory Report Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date (internal).';
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code (internal).';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("Message Version"; Rec."Message Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Version.';
                }
                field("Message Release"; Rec."Message Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Release.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("GLN Seller"; Rec."GLN Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Seller.';
                }
                field("GLN Supplier"; Rec."GLN Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Supplier.';
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Reporter.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                }
                field("GLN Location"; Rec."GLN Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Location.';
                }
                field("Report Document Type"; Rec."Report Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report Document Type.';
                }
                field("GLN Sender Location"; Rec."GLN Sender Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender Location.';
                }
                field("GLN Receiver Location"; Rec."GLN Receiver Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver Location.';
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date.';
                }
                field("Department of Branch Inv. Rep."; Rec."Department of Branch Inv. Rep.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Branch Inv. Rep.';
                }
                field("Department of Receiving Branch"; Rec."Department of Receiving Branch")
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
                SubPageLink = "No." = field("No.");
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
                Caption = '2 - Check IN INVRPT (Selection)';
                ToolTip = '2 - Check IN INVRPT (Selection)';
                Image = Approve;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                    RecordVariant: Variant;
                    CheckInInvrptDocQst: Label 'Check %1 IN INVRPT Documents?', Comment = '%1';
                begin
                    ININVRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVRPTHeader_LT);

                    if Confirm(CheckInInvrptDocQst, false, ININVRPTHeader_LT.Count(), Rec."No.") then begin
                        //ININVRPTMgt_LC.BatchCheckInInvrpt(ININVRPTHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVRPT Message name");

                        RecordVariant := ININVRPTHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."INVRPT Message name", RecordVariant, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Verarbeite IN INVRPT (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Verarbeite IN INVRPT (Selection)';
                ToolTip = '2 - Verarbeite IN INVRPT (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22593 Pending removal - action will be replaced by new action 2 - &Process IN INVRPT (Selection)';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                    RecordVariant: Variant;
                    ProcessInInvrptDocQst: Label 'Do you want to process %1 IN INVRPT Documents?', Comment = '%1';
                begin
                    ININVRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVRPTHeader_LT);

                    if Confirm(ProcessInInvrptDocQst, false, ININVRPTHeader_LT.Count(), Rec."No.") then begin
                        //ININVRPTMgt_LC.BatchProcessInInvrpt(ININVRPTHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVRPT Message name");
                        RecordVariant := ININVRPTHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVRPT Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Process IN INVRPT (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Process IN INVRPT (Selection)';
                ToolTip = '2 - Process IN INVRPT (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                    RecordVariant: Variant;
                    ProcessInInvrptDocQst: Label 'Do you want to process %1 IN INVRPT Documents?', Comment = '%1';
                begin
                    ININVRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVRPTHeader_LT);

                    if Confirm(ProcessInInvrptDocQst, false, ININVRPTHeader_LT.Count(), Rec."No.") then begin
                        //ININVRPTMgt_LC.BatchProcessInInvrpt(ININVRPTHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVRPT Message name");
                        RecordVariant := ININVRPTHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVRPT Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("2 - Check &IN INVRPT (Selection)_Promoted"; "2 - Check &IN INVRPT (Selection)")
                {
                }
#pragma warning disable AL0432
                actionref("2 - &Verarbeite IN INVRPT (Selection)_Promoted"; "2 - &Verarbeite IN INVRPT (Selection)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22593 Pending removal - action will be replaced by new action 2 - &Process IN INVRPT (Selection)';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("2 - &Process IN INVRPT (Selection)_Promoted"; "2 - &Process IN INVRPT (Selection)")
                {
                }
            }
        }
    }
}
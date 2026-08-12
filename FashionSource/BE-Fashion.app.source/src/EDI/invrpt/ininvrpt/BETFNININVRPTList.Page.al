/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079474 "BET FN IN INVRPT List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'IN INVRPTs';
    CardPageId = "BET FN IN INVRPT";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN INVRPT Header";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN IN INVRPT Header" = r;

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
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                }
                field("Inventory Calculated"; Rec."Inventory Calculated")
                {
                }
                field("Item Jnl. Templ."; Rec."Item Jnl. Templ.")
                {
                }
                field("Item Jnl. Name"; Rec."Item Jnl. Name")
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
                field("Inventory Report Date (int.)"; Rec."Inventory Report Date (int.)")
                {
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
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
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("GLN Seller"; Rec."GLN Seller")
                {
                }
                field("GLN Supplier"; Rec."GLN Supplier")
                {
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                }
                field("GLN Location"; Rec."GLN Location")
                {
                }
                field("Report Document Type"; Rec."Report Document Type")
                {
                }
                field("GLN Sender Location"; Rec."GLN Sender Location")
                {
                }
                field("GLN Receiver Location"; Rec."GLN Receiver Location")
                {
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                }
                field("Department of Branch Inv. Rep."; Rec."Department of Branch Inv. Rep.")
                {
                }
                field("Department of Receiving Branch"; Rec."Department of Receiving Branch")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079204; "BET FN IN INVRPT Stats FactB")
            {
                SubPageLink = "No." = field("No.");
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
            action("2 - Check &IN INVRPT (Selection)")
            {
                Caption = '2 - Check IN INVRPT (Selection)';
                ToolTip = '2 - Check IN INVRPT (Selection)';
                Image = Approve;
                ShortcutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CheckInInvrptDocQst: Label 'Check %1 IN INVRPT Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    ININVRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVRPTHeader_LT);

                    if ConfirmManagement.GetResponse(StrSubstNo(CheckInInvrptDocQst, Rec."No."), false) then begin
                        //ININVRPTMgt_LC.BatchCheckInInvrpt(ININVRPTHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVRPT Message name");

                        RecordVariant := ININVRPTHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."INVRPT Message name", RecordVariant, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Process IN INVRPT (Selection)")
            {
                Caption = '2 - Process IN INVRPT (Selection)';
                ToolTip = '2 - Process IN INVRPT (Selection)';
                Image = New;
                ShortcutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcessInInvrptDocQst: Label 'Do you want to process %1 IN INVRPT Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    ININVRPTHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVRPTHeader_LT);

                    if ConfirmManagement.GetResponse(StrSubstNo(ProcessInInvrptDocQst, Rec."No."), false) then begin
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
                Caption = 'Archive Documents manually (Selection)';
                ToolTip = 'Archive Documents manually (Selection)';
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
                actionref("2 - &Process IN INVRPT (Selection)_Promoted"; "2 - &Process IN INVRPT (Selection)")
                {
                }
            }
        }
    }
}
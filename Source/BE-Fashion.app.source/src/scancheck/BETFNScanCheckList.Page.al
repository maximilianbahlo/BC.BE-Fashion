/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
page 5407681 "BET FN Scan Check List"
{
    Caption = 'Scan Documents';
    // CardPageID = "BET FN Scan Check"; // TODO is not used, need refactoring 
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Scan Check Header";
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTableView = sorting("Creation Date", "Source No.") order(ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    Tooltip = 'Specifies the value of the Document No. field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    Tooltip = 'Specifies the value of the Source Type field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    Tooltip = 'Specifies the value of the Source Subtype field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field(SourceTable_G; SourceTable_G)
                {
                    Tooltip = 'Specifies the value of the source table field.';
                    ApplicationArea = All;
                    Caption = 'Source Document';
                    Importance = Promoted;
                    DrillDown = true;

                    trigger OnDrillDown()
                    var
                        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                    begin
                        BETFNScanCheckMgt.OpenScanCheck(Rec."Document No.");
                    end;
                }
                field("Source No."; Rec."Source No.")
                {
                    Tooltip = 'Specifies the value of the Source No. field.';
                    ApplicationArea = All;
                }
                field("Source Batch Name"; Rec."Source Batch Name")
                {
                    Tooltip = 'Specifies the value of the Source Batch Name field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("InfoField_G[1]"; InfoField_G[1])
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    CaptionClass = InfoCaption_G[1];
                    Importance = Promoted;
                    Visible = InfoField1Vis_G;
                }
                field("InfoField_G[2]"; InfoField_G[2])
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    CaptionClass = InfoCaption_G[2];
                    Importance = Promoted;
                    Visible = InfoField2Vis_G;
                }
                field("InfoField_G[3]"; InfoField_G[3])
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    CaptionClass = InfoCaption_G[3];
                    Importance = Promoted;
                    Visible = InfoField3Vis_G;
                }
                field("InfoField_G[4]"; InfoField_G[4])
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    CaptionClass = InfoCaption_G[4];
                    Importance = Promoted;
                    Visible = InfoField4Vis_G;
                }
                field("Document Location Code"; Rec."Document Location Code")
                {
                    Tooltip = 'Specifies the value of the Document Location Code field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("New Document Location Code"; Rec."New Document Location Code")
                {
                    Tooltip = 'Specifies the value of the New Document Location Code field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    Tooltip = 'Specifies the value of the Creation Date field.';
                    ApplicationArea = All;
                }
                field("Creation User"; Rec."Creation User")
                {
                    Tooltip = 'Specifies the value of the Creation User field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Scan Finished"; Rec."Scan Finished")
                {
                    Tooltip = 'Specifies the value of the Scan Finished field.';
                    ApplicationArea = All;
                }
                field("Scan Finished Date"; Rec."Scan Finished Date")
                {
                    Tooltip = 'Specifies the value of the Finished Date field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Scan Finished User"; Rec."Scan Finished User")
                {
                    Tooltip = 'Specifies the value of the Finished User field.';
                    ApplicationArea = All;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Open Source Document")
            {
                ApplicationArea = All;
                Caption = 'Open Source Document';
                ToolTip = 'Open Source Document';
                Image = GetSourceDoc;

                trigger OnAction()
                var
                    TransferHeader: Record "Transfer Header";
                    TranferReceiptHeader: Record "Transfer Receipt Header";
                    WarehouseReceiptHeader: Record "Warehouse Receipt Header";
                    BETFNLabelPrintJobJeader: Record "BET FN Label Print Job Header";
                    PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
                begin
                    case Rec."Source Type" of
                        Database::"Transfer Header":
                            begin
                                TransferHeader.Reset();
                                TransferHeader.Get(Rec."Source No.");
                                TransferHeader.SetRecFilter();
                                Page.Run(Page::"Transfer Order", TransferHeader);
                            end;
                        Database::"Transfer Receipt Header":
                            begin
                                TranferReceiptHeader.Reset();
                                TranferReceiptHeader.Get(Rec."Source No.");
                                TranferReceiptHeader.SetRecFilter();
                                Page.Run(Page::"Posted Transfer Receipt", TranferReceiptHeader);
                            end;
                        Database::"Warehouse Receipt Header":
                            begin
                                WarehouseReceiptHeader.Reset();
                                WarehouseReceiptHeader.Get(Rec."Source No.");
                                WarehouseReceiptHeader.SetRecFilter();
                                Page.Run(Page::"Warehouse Receipt", WarehouseReceiptHeader);
                            end;
                        Database::"BET FN Label Print Job Header":
                            begin
                                BETFNLabelPrintJobJeader.Reset();
                                BETFNLabelPrintJobJeader.Get(Rec."Source No.");
                                BETFNLabelPrintJobJeader.SetRecFilter();
                                Page.Run(Page::"BET FN Label Print Job", BETFNLabelPrintJobJeader);
                            end;
                        Database::"Phys. Invt. Record Header":
                            begin
                                PhysInvtRecordHeader.Reset();
                                PhysInvtRecordHeader.Get(Rec."Source No.");
                                PhysInvtRecordHeader.SetRecFilter();
                                Page.Run(Page::"Phys. Inventory Recording");
                            end;
                    end;
                end;
            }

        }
        area(Promoted)
        {
            group(Navigate)
            {
                Caption = 'Navigate';
                actionref("Open Source Document_Promoted"; "Open Source Document")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetGlobals(Rec);
    end;

    trigger OnOpenPage()
    begin
        SetVisibilityAndCaption();
    end;

    var
        SourceTable_G: Text;
        InfoField_G: array[4] of Text;
        InfoCaption_G: array[4] of Text;
        InfoField1Vis_G: Boolean;
        InfoField2Vis_G: Boolean;
        InfoField3Vis_G: Boolean;
        InfoField4Vis_G: Boolean;

    procedure SetGlobals(ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        KeyRef_LKR: KeyRef;
        RecFound_L: Boolean;
    begin
        Clear(InfoCaption_G);
        Clear(InfoField_G);
        if ScanCheckSourceTable_LT.Get(ScanCheckHeader_PT."Source Type") then
            if (ScanCheckSourceTable_LT."Info Field No. 1" <> 0) then begin
                RecordRef_LRR.Open(ScanCheckHeader_PT."Source Type");
                RecordRef_LRR.FindFirst();
                KeyRef_LKR := RecordRef_LRR.KeyIndex(1);
                case KeyRef_LKR.FieldCount of
                    1:
                        begin
                            FieldRef_LFR := KeyRef_LKR.FieldIndex(1);
                            FieldRef_LFR.SetRange(ScanCheckHeader_PT."Source No.");
                            if RecordRef_LRR.FindFirst() then
                                RecFound_L := true;
                        end;
                    2:
                        begin
                            FieldRef_LFR := KeyRef_LKR.FieldIndex(1);
                            FieldRef_LFR.SetRange(ScanCheckHeader_PT."Source Subtype");
                            FieldRef_LFR := KeyRef_LKR.FieldIndex(2);
                            FieldRef_LFR.SetRange(ScanCheckHeader_PT."Source No.");
                            if RecordRef_LRR.FindFirst() then
                                RecFound_L := true;
                        end;
                end;
                if RecFound_L then begin
                    InfoCaption_G[1] := ScanCheckSourceTable_LT."Info Field Name 1";
                    InfoField_G[1] := Format(RecordRef_LRR.Field(ScanCheckSourceTable_LT."Info Field No. 1"));
                    if ScanCheckSourceTable_LT."Info Field No. 2" <> 0 then begin
                        InfoCaption_G[2] := ScanCheckSourceTable_LT."Info Field Name 2";
                        InfoField_G[2] := Format(RecordRef_LRR.Field(ScanCheckSourceTable_LT."Info Field No. 2"));
                    end;
                    if ScanCheckSourceTable_LT."Info Field No. 3" <> 0 then begin
                        InfoCaption_G[3] := ScanCheckSourceTable_LT."Info Field Name 3";
                        InfoField_G[3] := Format(RecordRef_LRR.Field(ScanCheckSourceTable_LT."Info Field No. 3"));
                    end;
                    if ScanCheckSourceTable_LT."Info Field No. 4" <> 0 then begin
                        InfoCaption_G[4] := ScanCheckSourceTable_LT."Info Field Name 4";
                        InfoField_G[4] := Format(RecordRef_LRR.Field(ScanCheckSourceTable_LT."Info Field No. 4"));
                    end;
                end;
            end;

        SourceTable_G := ScanCheckMgt_LC.GetTableCaption(ScanCheckHeader_PT."Source Type");
    end;

    local procedure SetVisibilityAndCaption()
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        RecordRef_LRR: RecordRef;
        SourceTable_L: Integer;
    begin
        if Rec.GetFilter("Source Type") <> '' then
            Evaluate(SourceTable_L, Rec.GetFilter("Source Type"))
        else begin
            Rec.FilterGroup(2);
            if Rec.GetFilter("Source Type") <> '' then
                Evaluate(SourceTable_L, Rec.GetFilter("Source Type"));
            Rec.FilterGroup(0);
        end;

        if SourceTable_L <> 0 then begin
            ScanCheckSourceTable_LT.Get(SourceTable_L);
            InfoField1Vis_G := ScanCheckSourceTable_LT."Info Field No. 1" <> 0;
            InfoField2Vis_G := ScanCheckSourceTable_LT."Info Field No. 2" <> 0;
            InfoField3Vis_G := ScanCheckSourceTable_LT."Info Field No. 3" <> 0;
            InfoField4Vis_G := ScanCheckSourceTable_LT."Info Field No. 4" <> 0;
        end else begin
            InfoField1Vis_G := false;
            InfoField2Vis_G := false;
            InfoField3Vis_G := false;
            InfoField4Vis_G := false;
        end;

        if SourceTable_L <> 0 then begin
            RecordRef_LRR.Open(SourceTable_L);
            CurrPage.Caption(RecordRef_LRR.Caption);
        end;
    end;
}


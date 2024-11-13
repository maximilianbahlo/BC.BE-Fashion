/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
page 5407682 "BET FN Scan Check"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Scan Check Header";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Item)
            {
                Caption = 'Item';
                group(Control5079219)
                {
                    ShowCaption = false;
                    field("Scan Field"; Rec."Scan Field")
                    {
                        ToolTip = 'Specifies the value of the Scan Field field.';

                        trigger OnValidate()
                        var
                            ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                            Barcode_L: Code[20];
                        begin
                            Barcode_L := CopyStr(Rec."Scan Field", 1, 20);

                            Clear(ScanCheckMgt_LC);
                            ScanCheckMgt_LC.ControlScan(Barcode_L, Cancel_G, Qty_G, Rec);

                            Clear(Rec."Scan Field");
                            Cancel_G := false;
                            CurrPage.Update(false);
                        end;
                    }
                    field(ScanField; Barcode_G)
                    {
                        ToolTip = 'Specifies the value of the scan field.';
                        Caption = 'Scan';
                        Visible = false;

                        trigger OnValidate()
                        var
                            ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                            Barcode_L: Code[20];
                        begin
                            if Barcode_G = '' then
                                exit;

                            Barcode_L := Barcode_G;

                            Clear(ScanCheckMgt_LC);
                            ScanCheckMgt_LC.ControlScan(Barcode_L, Cancel_G, Qty_G, Rec);

                            Clear(Barcode_G);
                            Cancel_G := false;
                            CurrPage.Update(false);
                            //CurrPage.SubPage.Page.UpdateSubPage;

                            CurrPage.BETADDFocusHandler.Focus('Scan');
                        end;
                    }
                    field(Cancel_G; Cancel_G)
                    {
                        ToolTip = 'Specifies the value of the cancel field.';
                        Caption = 'Cancel';
                        QuickEntry = false;
                    }
                    field("Add new Lines allowed"; Rec."Add new Lines allowed")
                    {
                        ToolTip = 'Specifies the value of the Add new Lines allowed field.';
                        QuickEntry = false;
                        Visible = AddNewLineVis_G;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                }
                usercontrol(BETADDFocusHandler; "BET ADD FocusHandler")
                {
                }
            }
            group("Need further Input")
            {
                Caption = 'Further Input';
                Visible = NeedFurtherInput;
                field("Vendor Shipment No."; VendorShipmentNo_G)
                {
                    ToolTip = 'Specifies the Vendor Shipment No.';
                    Caption = 'Vendor Shipment No.';
                    Visible = VendorShipmentNoVis_G;

                    trigger OnValidate()
                    begin
                        Rec."Vendor Shipment No." := VendorShipmentNo_G;
                        Rec.Modify();
                    end;
                }
                field("Vendor Cr. Memo No."; VendorCrMemoNo)
                {
                    ToolTip = 'Specifies the Vendor Cr. Memo No.';
                    Caption = 'Vendor Cr. Memo No.';
                    Visible = VendorCrMemoNoVisible;

                    trigger OnValidate()
                    begin
                        Rec."Vendor Cr. Memo No." := VendorCrMemoNo;
                        Rec.Modify();
                    end;
                }
            }
            group(Allgemein)
            {
                Editable = false;
                group(Control50008)
                {
                    ShowCaption = false;
                    field("Document No."; Rec."Document No.")
                    {
                        ToolTip = 'Specifies the value of the Document No. field.';
                    }
                    field(SourceTable_G; SourceTable_G)
                    {
                        ToolTip = 'Specifies the value of the source table field.';
                        Caption = 'Source Document';
                        Importance = Promoted;
                    }
                    field("Source No."; Rec."Source No.")
                    {
                        ToolTip = 'Specifies the value of the Source No. field.';
                        Importance = Promoted;
                    }
                    field(ScanCheckProcessType; Rec."Scan Check Process Type")
                    {
                        ToolTip = 'Specifies in what scan check process type the current scan check is.';
                        Caption = 'Scan Check Process Type';
                    }
                    field("InfoField_G[1]"; InfoField_G[1])
                    {
                        ToolTip = 'Specifies the value of the information field.';
                        CaptionClass = InfoCaption_G[1];
                        Importance = Promoted;
                        Visible = InfoField1Vis_G;
                    }
                    field("InfoField_G[2]"; InfoField_G[2])
                    {
                        ToolTip = 'Specifies the value of the information field.';
                        CaptionClass = InfoCaption_G[2];
                        Importance = Promoted;
                        Visible = InfoField2Vis_G;
                    }
                    field("InfoField_G[3]"; InfoField_G[3])
                    {
                        ToolTip = 'Specifies the value of the information field.';
                        CaptionClass = InfoCaption_G[3];
                        Importance = Promoted;
                        Visible = InfoField3Vis_G;
                    }
                    field("InfoField_G[4]"; InfoField_G[4])
                    {
                        ToolTip = 'Specifies the value of the information field.';
                        CaptionClass = InfoCaption_G[4];
                        Importance = Promoted;
                        Visible = InfoField4Vis_G;
                    }
                    field("Source Type"; Rec."Source Type")
                    {
                        ToolTip = 'Specifies the value of the Source Type field.';
                        Visible = false;
                    }
                    field("Source Subtype"; Rec."Source Subtype")
                    {
                        ToolTip = 'Specifies the value of the Source Subtype field.';
                        Visible = false;
                    }
                    field("Source Batch Name"; Rec."Source Batch Name")
                    {
                        ToolTip = 'Specifies the value of the Source Batch Name field.';
                        Visible = false;
                    }
                }
                group(Control50009)
                {
                    ShowCaption = false;
                    Visible = not IsTabletClient;
                    field("Creation Date"; Rec."Creation Date")
                    {
                        ToolTip = 'Specifies the value of the Creation Date field.';
                    }
                    field("Creation User"; Rec."Creation User")
                    {
                        ToolTip = 'Specifies the value of the Creation User field.';
                    }
                    field("Scan Finished"; Rec."Scan Finished")
                    {
                        ToolTip = 'Specifies the value of the Finished field.';
                    }
                    field("Scan Finished Date"; Rec."Scan Finished Date")
                    {
                        ToolTip = 'Specifies the value of the Finished Date field.';
                    }
                    field("Scan Finished User"; Rec."Scan Finished User")
                    {
                        ToolTip = 'Specifies the value of the Finished User field.';
                    }
                    field("Approval needed"; Rec."Approval needed")
                    {
                        ToolTip = 'Specifies the value of the Approval needed field.';
                    }
                    field("Approval Reason"; Rec."Approval Reason")
                    {
                        ToolTip = 'Specifies the value of the Approval Reason field.';
                    }
                    field("Document is approved"; Rec."Document is approved")
                    {
                        ToolTip = 'Specifies the value of the Document is approved field.';
                    }
                    field("Document Posted"; Rec."Document Posted")
                    {
                        ToolTip = 'Specifies the value of the Document Posted field.';
                    }
                }
                group(Control5079226)
                {
                    ShowCaption = false;
                    field("No. of Difference Lines"; Rec."No. of Difference Lines")
                    {
                        ToolTip = 'Specifies the value of the No. of Difference Lines field.';
                    }
                    field("Qty. Expected"; Rec."Qty. Expected")
                    {
                        ToolTip = 'Specifies the value of the Qty. Expected field.';
                    }
                    field("Qty. Recorded"; Rec."Qty. Recorded")
                    {
                        ToolTip = 'Specifies the value of the Qty. Recorded field.';
                    }
                    field("Qty. Difference"; Rec."Qty. Difference")
                    {
                        ToolTip = 'Specifies the value of the Qty. Difference field.';
                    }
                }
            }
            part(SubPage; "BET FN Scan Check Sub")
            {
                Editable = false;
                SubPageLink = "Document No." = field("Document No.");
                SubPageView = sorting("Document No.", "Item No.", Colour, "Size Run", "Sequence Size");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Set cancel")
            {
                Caption = 'Set cancel';
                ToolTip = 'Set cancel';
                Image = Cancel;

                trigger OnAction()
                begin
                    Cancel_G := not Cancel_G;
                end;
            }
            action("Set Add new lines")
            {
                Caption = 'Set Add new lines';
                ToolTip = 'Set Add new lines';
                Image = Add;
                Visible = AddNewLineVis_G;

                trigger OnAction()
                begin
                    Rec."Add new Lines allowed" := not Rec."Add new Lines allowed";
                    Rec.Modify();
                end;
            }
            action(CompleteConfirm)
            {
                Caption = 'Complete Confirmation';
                ToolTip = 'Complete Confirmation';
                Image = Confirm;
                Visible = ShowCompleteConfirmation_G;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    ScanCheckMgt_LC.StartCompleteConfirmation(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action(FinishScan)
            {
                Caption = 'Finish Scan & Post Document';
                ToolTip = 'Finish Scan & Post Document';
                Image = ReleaseDoc;
                Visible = ShowFinishAndPost;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    Clear(ScanCheckMgt_LC);
                    if ScanCheckMgt_LC.FinishScanPostDocDeleteScan(Rec, true) then
                        CurrPage.Close();
                end;
            }
            action("Reopen Scan")
            {
                Caption = 'Reopen Scan';
                ToolTip = 'Will reopen the Scanpage to continue the process or cancel some scans.';
                Visible = ShowReopen;
                Image = ReOpen;

                trigger OnAction()
                var
                    ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                begin
                    Clear(ScanCheckMgt);
                    ScanCheckMgt.ReOpenScanCheck(Rec, true);
                    CurrPage.Update(false);
                end;
            }
            action(ApproveDoc)
            {
                Caption = 'Approve';
                ToolTip = 'Approve';
                Image = Approve;
                Visible = ShowApprove_G;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    Clear(ScanCheckMgt_LC);
                    ScanCheckMgt_LC.ApproveScanCheck(Rec, true);
                end;
            }
            action(PostDoc)
            {
                Caption = 'Post Document';
                ToolTip = 'Post Document';
                Image = Post;
                Visible = ShowPost_G;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    Clear(ScanCheckMgt_LC);
                    if ScanCheckMgt_LC.FinishScanPostDocDeleteScan(Rec, true) then
                        CurrPage.Close();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Set cancel_Promoted"; "Set cancel")
                {
                }
                actionref("Set Add new lines_Promoted"; "Set Add new lines")
                {
                }
                actionref(CompleteConfirm_Promoted; CompleteConfirm)
                {
                }
                actionref(FinishScan_Promoted; FinishScan)
                {
                }
                actionref("Reopen Scan_Promoted"; "Reopen Scan")
                {

                }
                actionref(ApproveDoc_Promoted; ApproveDoc)
                {
                }
                actionref(PostDoc_Promoted; PostDoc)
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetStatus();
    end;

    trigger OnAfterGetRecord()
    begin
        if xNo_G <> Rec."Document No." then begin
            CurrPage.SubPage.Page.UpdateSubFilter(Rec."Source Type");
            xNo_G := Rec."Document No.";
            SetGlobals(Rec);
        end;
    end;

    trigger OnOpenPage()
    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
    begin
        Qty_G := 1;
        if Rec."Document No." <> '' then
            SetGlobals(Rec);

        // [store-manager]
        IsTabletClient := BETFNMobileStoremanagerMgt.CheckTabletClient();
    end;

    var
        AddNewLineVis_G: Boolean;
        Cancel_G: Boolean;
        InfoField1Vis_G: Boolean;
        InfoField2Vis_G: Boolean;
        InfoField3Vis_G: Boolean;
        InfoField4Vis_G: Boolean;
        IsTabletClient: Boolean; // [store-manager]
        NeedFurtherInput: Boolean;
        ShowApprove_G: Boolean;
        ShowCompleteConfirmation_G: Boolean;
        ShowFinishAndPost: Boolean;
        ShowPost_G: Boolean;
        ShowReopen: Boolean;
        VendorCrMemoNoVisible: Boolean;
        VendorShipmentNoVis_G: Boolean;
        Barcode_G: Code[20];
        xNo_G: Code[20];
        VendorCrMemoNo: Code[35];
        VendorShipmentNo_G: Code[35];
        Qty_G: Decimal;
        InfoCaption_G: array[4] of Text;
        InfoField_G: array[4] of Text;
        SourceTable_G: Text;

    procedure SetGlobals(ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        RecFound_L: Boolean;
        KeyRef_LKR: KeyRef;
    begin
        ShowCompleteConfirmation_G := true;
        ShowFinishAndPost := true;
        ShowReopen := false;
        AddNewLineVis_G := true;
        Clear(InfoCaption_G);
        Clear(InfoField_G);
        InfoField1Vis_G := false;
        InfoField2Vis_G := false;
        InfoField3Vis_G := false;
        InfoField4Vis_G := false;
        NeedFurtherInput := false;
        VendorCrMemoNoVisible := false;
        VendorShipmentNoVis_G := false;

        if ScanCheckSourceTable_LT.Get(ScanCheckHeader_PT."Source Type") then begin
            ShowCompleteConfirmation_G := ScanCheckSourceTable_LT."Allow complete confirmation";
            AddNewLineVis_G := ScanCheckSourceTable_LT."Allow unknown SKU" in [ScanCheckSourceTable_LT."Allow unknown SKU"::OptionalNo, ScanCheckSourceTable_LT."Allow unknown SKU"::OptionalYes];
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
                    InfoField1Vis_G := true;
                    if ScanCheckSourceTable_LT."Info Field No. 2" <> 0 then begin
                        InfoCaption_G[2] := ScanCheckSourceTable_LT."Info Field Name 2";
                        InfoField_G[2] := Format(RecordRef_LRR.Field(ScanCheckSourceTable_LT."Info Field No. 2"));
                        InfoField2Vis_G := true;
                    end;
                    if ScanCheckSourceTable_LT."Info Field No. 3" <> 0 then begin
                        InfoCaption_G[3] := ScanCheckSourceTable_LT."Info Field Name 3";
                        InfoField_G[3] := Format(RecordRef_LRR.Field(ScanCheckSourceTable_LT."Info Field No. 3"));
                        InfoField3Vis_G := true;
                    end;
                    if ScanCheckSourceTable_LT."Info Field No. 4" <> 0 then begin
                        InfoCaption_G[4] := ScanCheckSourceTable_LT."Info Field Name 4";
                        InfoField_G[4] := Format(RecordRef_LRR.Field(ScanCheckSourceTable_LT."Info Field No. 4"));
                        InfoField4Vis_G := true;
                    end;
                end;
            end;
            // Set fields for specific processes
            case ScanCheckHeader_PT."Source Type" of
                Database::"Warehouse Receipt Header":
                    // Use Vendor Shipment No
                    if WarehouseReceiptHeader.Get(ScanCheckHeader_PT."Source No.") and
                    (WarehouseReceiptHeader."BET FN Source Type" = Database::"Purchase Line") then begin
                        NeedFurtherInput := true;
                        VendorShipmentNoVis_G := true;
                        VendorShipmentNo_G := WarehouseReceiptHeader."Vendor Shipment No.";
                    end;
                Database::"Purchase Header":
                    if (PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", ScanCheckHeader_PT."Source No.")) and ((ScanCheckHeader_PT."Scan Check Process Type" = ScanCheckHeader_PT."Scan Check Process Type"::Invoice)
                    or (ScanCheckHeader_PT."Scan Check Process Type" = ScanCheckHeader_PT."Scan Check Process Type"::"Shipment & Invoice")) then begin
                        NeedFurtherInput := true;
                        VendorCrMemoNoVisible := true;
                        VendorCrMemoNo := PurchaseHeader."Vendor Cr. Memo No.";
                    end
            end;
        end;
        SourceTable_G := ScanCheckMgt_LC.GetTableCaption(ScanCheckHeader_PT."Source Type");
    end;

    local procedure SetStatus()
    begin
        ShowPost_G := Rec."Approval needed" and Rec."Document is approved";
        // Avoid error "Scan Already Finished" after posting error:
        ShowPost_G := Rec."Scan Finished" and not Rec."Document Posted";
        ShowFinishAndPost := not Rec."Scan Finished";
        ShowApprove_G := Rec."Approval needed";
        ShowReopen := Rec."Scan Finished" and not Rec."Document Posted";
    end;
}


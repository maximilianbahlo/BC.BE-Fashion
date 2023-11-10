/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
page 5407685 "BET FN Scan Check Brick"
{
    Caption = 'Scan Document Check';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Scan Check Line";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Item)
            {
                Caption = 'Item';
                field(NewItemInput_G; NewItemInput_G)
                {
                    Tooltip = 'Specifies the add item field.';
                    ApplicationArea = All;
                    Caption = 'Add Item';
                    Visible = NewItemVisible_G;

                    trigger OnValidate()
                    begin
                        // if NewItemInput_G <> '' then begin
                        //  ScanCheckMgt_GC.AddNewItem(ScanCheckHeader_GT,NewItemInput_G);
                        //  NewItemInput_G := '';
                        // end;
                    end;
                }
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    begin
                        CurrPage.BETFNScanField.Caption(BarcodeScanCapLbl);
                        CurrPage.BETFNScanField.Focus();
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        ScanCheckLine: Record "BET FN Scan Check Line";
                        TempBETFNScanCheckLine: Record "BET FN Scan Check Line" temporary;
                        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                        BETFNWhseRcptFrMgt: Codeunit "BET FN Whse. Rcpt. Fr. Mgt.";
                        Barcode: Code[20];
                        LineNo: Integer;
                        IsHandled: Boolean;
                    begin
                        OnBeforeScan(Rec, Value, Cancel_G, LineView_G, IsHandled);
                        if IsHandled then
                            exit;

                        Barcode := CopyStr(Value, 1, 20);

                        Clear(ScanCheckMgt);
                        LineNo := ScanCheckMgt.ControlScan(Barcode, Cancel_G, Qty_G, ScanCheckHeader_GT);
                        if LineView_G = LineView_G::SKU then begin
                            if ScanCheckLine.Get(Rec."Document No.", LineNo) then
                                Rec := ScanCheckLine;
                            BETFNWhseRcptFrMgt.UpdateScanLinesFromWhseRcptPackage(Rec, TempBETFNScanCheckLine);
                        end;

                        OnAfterScan(Rec, Value, Cancel_G, LineView_G, LineNo, IsHandled);

                        Cancel_G := false;
                        CurrPage.Update(false);
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
                field(Cancel_G; Cancel_G)
                {
                    Tooltip = 'Specifies the value of the cancel field.';
                    ApplicationArea = All;
                    Caption = 'Cancel';
                }
                field(AddNewLinesAllowed; ScanCheckHeader_GT."Add new Lines allowed")
                {
                    Tooltip = 'Specifies if adding of new lines is allowed.';
                    ApplicationArea = All;
                    QuickEntry = false;
                    Visible = AddNewLineVis_G;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
            }
            group("Need further Input")
            {
                Caption = 'Further Input';
                Visible = NeedFurtherInput;
                field("Vendor Shipment No."; ScanCheckHeader_GT."Vendor Shipment No.")
                {
                    Tooltip = 'Specifies the Vendor Shipment No.';
                    Caption = 'Vendor Shipment No.';
                    ApplicationArea = All;
                    Visible = VendorShipmentNoVis_G;

                    trigger OnValidate()
                    begin
                        ScanCheckHeader_GT.Modify();
                    end;
                }
                field("Vendor Cr. Memo No."; ScanCheckHeader_GT."Vendor Cr. Memo No.")
                {
                    Tooltip = 'Specifies the Vendor Cr. Memo No.';
                    Caption = 'Vendor Cr. Memo No.';
                    ApplicationArea = All;
                    Visible = VendorCrMemoNoVisible;

                    trigger OnValidate()
                    begin
                        ScanCheckHeader_GT.Modify();
                    end;
                }
            }
            group(Allgemein)
            {
                Editable = false;

                group(Info)
                {
                    ShowCaption = false;
                    group(Control50034)
                    {
                        ShowCaption = false;
                        field(ScanCheckHeaderDocumentNo; ScanCheckHeader_GT."Document No.")
                        {
                            Tooltip = 'Specifies the the scan check header document no.';
                            ApplicationArea = All;
                            Caption = 'Scan Document No.';
                            Visible = false;
                        }
                        field(SourceTable_G; SourceTable_G)
                        {
                            Tooltip = 'Specifies the value of the source table field.';
                            ApplicationArea = All;
                            Caption = 'Source Document';
                        }
                        field(ScanCheckHeaderSourceNo; ScanCheckHeader_GT."Source No.")
                        {
                            Tooltip = 'Specifies the the scan check header source no.';
                            ApplicationArea = All;
                            Caption = 'Source No.';
                        }
                        field(ScanCheckProcessType; ScanCheckHeader_GT."Scan Check Process Type")
                        {
                            Tooltip = 'Specifies in what scan check process type the current scan check is.';
                            ApplicationArea = All;
                            Caption = 'Scan Check Process Type';
                        }
                        field(InfoField1; InfoField_G[1])
                        {
                            Tooltip = 'Specifies the value of the information field.';
                            ApplicationArea = All;
                            CaptionClass = InfoCaption_G[1];
                            Importance = Promoted;
                            Visible = InfoField1Vis_G;
                        }
                        field(InfoField2; InfoField_G[2])
                        {
                            Tooltip = 'Specifies the value of the information field.';
                            ApplicationArea = All;
                            CaptionClass = InfoCaption_G[2];
                            Importance = Promoted;
                            Visible = InfoField2Vis_G;
                        }
                        field(InfoField3; InfoField_G[3])
                        {
                            Tooltip = 'Specifies the value of the information field.';
                            ApplicationArea = All;
                            CaptionClass = InfoCaption_G[3];
                            Importance = Promoted;
                            Visible = InfoField3Vis_G;
                        }
                        field(InfoField4; InfoField_G[4])
                        {
                            Tooltip = 'Specifies the value of the information field.';
                            ApplicationArea = All;
                            CaptionClass = InfoCaption_G[4];
                            Importance = Promoted;
                            Visible = InfoField4Vis_G;
                        }
                    }
                    group(Status)
                    {
                        Caption = 'Status';
                        Visible = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#28267 Pending - Pending removal- This group will be removed.';
                        ObsoleteTag = '23.0';
                        field(ScanFinished; ScanCheckHeader_GT."Scan Finished")
                        {
                            Tooltip = 'Specifies the value of the Scan Finished field.';
                            ApplicationArea = All;
                            Caption = 'Scan Finished';
                            Editable = false;
                        }
                        field(ApprovalNeeded; ScanCheckHeader_GT."Approval needed")
                        {
                            Tooltip = 'Specifies the value of the Approval needed field.';
                            ApplicationArea = All;
                            Caption = 'Approval needed';
                            Editable = false;
                        }
                        field(DocumentApproved; ScanCheckHeader_GT."Document is approved")
                        {
                            Tooltip = 'Specifies the value of the Document is approved field.';
                            ApplicationArea = All;
                            Caption = 'Document is approved';
                            Editable = false;
                        }
                        field(DocumentPosted; ScanCheckHeader_GT."Document Posted")
                        {
                            Tooltip = 'Specifies the value of the Document Posted field.';
                            ApplicationArea = All;
                            Caption = 'Document Posted';
                            Editable = false;
                        }
                    }
                }

                group(Control50023)
                {
                    ShowCaption = false;
                    field(CreationDate; ScanCheckHeader_GT."Creation Date")
                    {
                        Tooltip = 'Specifies the value of the Creation Date field.';
                        ApplicationArea = All;
                        Caption = 'Creation Date';
                    }
                    field(NoOfDifferenceLines; ScanCheckHeader_GT."No. of Difference Lines")
                    {
                        Tooltip = 'Specifies the value of the No. of Difference Lines field.';
                        ApplicationArea = All;
                        BlankZero = true;
                        Caption = 'No. of lines with differences';
                    }
                    field(QuantityRecorded; ScanCheckHeader_GT."Qty. Recorded")
                    {
                        Tooltip = 'Specifies the value of the Qty. Recorded field.';
                        ApplicationArea = All;
                        BlankZero = true;
                        Caption = 'Qty. Recorded';
                        Importance = Promoted;
                    }
                    field(QuantityExpected; ScanCheckHeader_GT."Qty. Expected")
                    {
                        Tooltip = 'Specifies the value of the Qty. Expected field.';
                        ApplicationArea = All;
                        BlankZero = true;
                        Caption = 'Qty. Expected';
                        Importance = Promoted;
                    }
                    field(QuantityDifference; ScanCheckHeader_GT."Qty. Difference")
                    {
                        Tooltip = 'Specifies the value of the Qty. Difference field.';
                        ApplicationArea = All;
                        BlankZero = true;
                        Caption = 'Qty. Difference';
                    }
                }
            }
            group("Scan Status")
            {
                Caption = 'Status';
                field("Scan Finished"; ScanCheckHeader_GT."Scan Finished")
                {
                    Tooltip = 'Specifies the value of the Scan Finished field.';
                    ApplicationArea = All;
                    Caption = 'Scan Finished';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Document Posted"; ScanCheckHeader_GT."Document Posted")
                {
                    Tooltip = 'Specifies the value of the Document Posted field.';
                    ApplicationArea = All;
                    Caption = 'Document Posted';
                    Editable = false;
                    Importance = Promoted;
                }
                field("Approval Needed"; ScanCheckHeader_GT."Approval needed")
                {
                    Tooltip = 'Specifies the value of the Approval needed field.';
                    ApplicationArea = All;
                    Caption = 'Approval needed';
                    Editable = false;
                }
                field("Approval Reason"; ScanCheckHeader_GT."Approval Reason")
                {
                    Tooltip = 'Specifies the value of the Approval Reason field.';
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Document Approved"; ScanCheckHeader_GT."Document is approved")
                {
                    Tooltip = 'Specifies the value of the Document is approved field.';
                    ApplicationArea = All;
                    Caption = 'Document is approved';
                    Editable = false;
                }
            }
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    Tooltip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Tooltip = 'Specifies the value of the Item Description field.';
                    ApplicationArea = All;
                    StyleExpr = StyleItemDescField_G;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Tooltip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Tooltip = 'Specifies the value of the Colour field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Tooltip = 'Specifies the value of the Size Run field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                }
                field(Size; Rec.Size)
                {
                    Tooltip = 'Specifies the value of the Size field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                }
                field("Qty. Recorded"; Rec."Qty. Recorded")
                {
                    Tooltip = 'Specifies the value of the Qty. Recorded field.';
                    ApplicationArea = All;
                    Editable = QtyRecEditable_G;
                    StyleExpr = StyleQtyField_G;
                }
                field("Qty. Expected"; Rec."Qty. Expected")
                {
                    Tooltip = 'Specifies the value of the Qty. Expected field.';
                    ApplicationArea = All;
                    BlankZero = true;
                    Editable = false;
                    StyleExpr = StyleQtyField_G;
                    Visible = ShowExp_G;
                }
                field("Qty. Difference"; Rec."Qty. Difference")
                {
                    Tooltip = 'Specifies the value of the Qty. Difference field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleQtyField_G;
                    Visible = ShowExp_G;
                }
                field("Has Difference"; Rec."Has Difference")
                {
                    Tooltip = 'Specifies the value of the Has Difference field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleQtyField_G;
                    Visible = ShowExp_G;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    Tooltip = 'Specifies the value of the Serial No. field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Tooltip = 'Specifies the value of the Lot No. field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    Tooltip = 'Specifies the value of the EAN-Code field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                }
                field(Comment; Rec.Comment)
                {
                    Tooltip = 'Specifies the value of the Comment field.';
                    ApplicationArea = All;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("Line Type"; Rec."Line Type")
                {
                    Tooltip = 'Specifies the value of the Line Type field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Tooltip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field("New Location Code"; Rec."New Location Code")
                {
                    Tooltip = 'Specifies the value of the New Location Code field.';
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StyleNormalField_G;
                    Visible = false;
                }
                field(Picture; Rec.Picture)
                {
                    Tooltip = 'Specifies the value of the Picture field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Variant Text"; Rec."Variant Text")
                {
                    Tooltip = 'Specifies the value of the Variant Text field.';
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(FilterItem)
            {
                ApplicationArea = All;
                Caption = 'Item sums';
                Tooltip = 'Item sums';
                Image = FilterLines;
                Visible = SumItem_G;

                trigger OnAction()
                begin
                    FilterLines(1, true);
                end;
            }
            action(FilterColour)
            {
                ApplicationArea = All;
                Caption = 'Colour sums';
                Tooltip = 'Colour sums';
                Image = FilterLines;
                Visible = SumColour_G;

                trigger OnAction()
                begin
                    FilterLines(2, true);
                end;
            }
            action(FilterVariant)
            {
                ApplicationArea = All;
                Caption = 'Item Variant sum';
                Tooltip = 'Item Variant sum';
                Image = FilterLines;
                Visible = SumVariant_G;

                trigger OnAction()
                begin
                    FilterLines(3, true);
                end;
            }
            action(FilterIdent)
            {
                ApplicationArea = All;
                Caption = 'SKU';
                Tooltip = 'SKU';
                Image = FilterLines;
                Visible = ShowTree_G;

                trigger OnAction()
                begin
                    FilterLines(4, true);
                end;
            }
            action(FilterTree)
            {
                ApplicationArea = All;
                Caption = 'Tree view';
                Tooltip = 'Tree view';
                Image = FilterLines;
                Visible = ShowTree_G;

                trigger OnAction()
                begin
                    FilterLines(0, true);
                end;
            }
            action(ShowOnlyDifference)
            {
                ApplicationArea = All;
                Caption = 'Show only differences';
                Tooltip = 'Show only differences';
                Image = FilterLines;
                Visible = ShowDifferenceFct_G;

                trigger OnAction()
                begin
                    FilterDifferences(true);
                end;
            }
            action(ShowAll)
            {
                ApplicationArea = All;
                Caption = 'Show all';
                Tooltip = 'Show all';
                Image = FilterLines;
                Visible = ShowAllFct_G;

                trigger OnAction()
                begin
                    FilterDifferences(false);
                end;
            }
            action(ShowCard)
            {
                ApplicationArea = All;
                Caption = 'Card';
                Image = View;
                Scope = Repeater;
                ToolTip = 'Opens card page for selected line to edit';
                Visible = false;

                trigger OnAction()
                begin
                    //BEStoreManagement_GC.OpenItemPage("Item No.");
                end;
            }
            action(ChooseColour)
            {
                ApplicationArea = All;
                Caption = 'Choose Colour';
                Tooltip = 'Choose Colour';
                Image = SelectField;
                Scope = Repeater;
                Visible = false;

                trigger OnAction()
                begin
                    // Colour_L := Colour;
                    // BEStoreManagement_GC.GetItemColour("Item No.",Colour_L);
                    // if Colour_L <> Colour then begin
                    //  Validate(Colour,Colour_L);
                    //  Modify();
                    //  //CurrPage.Update();
                    // end;
                end;
            }
            action(ChooseSize)
            {
                ApplicationArea = All;
                Caption = 'Choose Size';
                Tooltip = 'Choose Size';
                Image = SelectField;
                Scope = Repeater;
                Visible = false;

                trigger OnAction()
                var
                    Variant_L: Code[10];
                begin
                    Variant_L := Rec."Variant Code";
                    // BEStoreManagement_GC.GetItemSize("Item No.",Colour,Variant_L);
                    // if Variant_L <> "Variant Code" then begin
                    //  Validate("Variant Code",Variant_L);
                    //  Modify();
                    //  //CurrPage.Update();
                    // end;
                end;
            }
            action(ChooseQty)
            {
                ApplicationArea = All;
                Caption = 'Choose Quantity';
                Tooltip = 'Choose Quantity';
                Image = SelectField;
                Scope = Repeater;
                Visible = false;

                trigger OnAction()
                begin
                    // if BEStoreManagement_GC.GetQtyNumPad(0,Qty_L) then begin
                    //  Validate("Qty. Recorded",Qty_L);
                    //  Modify();
                    // end;
                end;
            }
            action(CompleteConfirm)
            {
                ApplicationArea = All;
                Caption = 'Complete Confirmation';
                Tooltip = 'Complete Confirmation';
                Image = Confirm;
                InFooterBar = true;
                Visible = ShowCompleteConfirmation_G;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    ScanCheckMgt_LC.StartCompleteConfirmation(ScanCheckHeader_GT, true);
                    CurrPage.Update();
                end;
            }
            action(FinishScan)
            {
                ApplicationArea = All;
                Caption = 'Finish Scan & Post Document';
                Tooltip = 'Finish Scan & Post Document';
                Image = ReleaseDoc;
                InFooterBar = true;
                Visible = ShowFinishAndPost;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    Clear(ScanCheckMgt_LC);
                    if ScanCheckMgt_LC.FinishScanPostDocDeleteScan(ScanCheckHeader_GT, true) then
                        CurrPage.Close();
                end;
            }
            action("Reopen Scan")
            {
                ApplicationArea = All;
                Caption = 'Reopen Scan';
                Tooltip = 'Will reopen the Scanpage to continue the process or cancel some scans.';
                Visible = ShowReopen;
                Image = ReOpen;

                trigger OnAction()
                var
                    ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                begin
                    Clear(ScanCheckMgt);
                    ScanCheckMgt.ReOpenScanCheck(ScanCheckHeader_GT, true);
                    CurrPage.Update();
                end;
            }
            action(ApproveDoc)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Tooltip = 'Approve';
                Image = Approve;
                Visible = ShowApprove_G;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    Clear(ScanCheckMgt_LC);
                    ScanCheckMgt_LC.ApproveScanCheck(ScanCheckHeader_GT, true);
                end;
            }
            action(PostDoc)
            {
                ApplicationArea = All;
                Caption = 'Post Document';
                Tooltip = 'Post Document';
                Image = Post;
                Visible = ShowPost_G;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    Clear(ScanCheckMgt_LC);
                    if ScanCheckMgt_LC.FinishScanPostDocDeleteScan(ScanCheckHeader_GT, true) then
                        CurrPage.Close();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(FilterItem_Promoted; FilterItem)
                {
                }
                actionref(FilterColour_Promoted; FilterColour)
                {
                }
                actionref(FilterVariant_Promoted; FilterVariant)
                {
                }
                actionref(FilterIdent_Promoted; FilterIdent)
                {
                }
                actionref(FilterTree_Promoted; FilterTree)
                {
                }
                actionref(ShowOnlyDifference_Promoted; ShowOnlyDifference)
                {
                }
                actionref(ShowAll_Promoted; ShowAll)
                {
                }
                actionref(ShowCard_Promoted; ShowCard)
                {
                }
                actionref(ChooseColour_Promoted; ChooseColour)
                {
                }
                actionref(ChooseSize_Promoted; ChooseSize)
                {
                }
                actionref(ChooseQty_Promoted; ChooseQty)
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
        QtyRecVisible_G := QtyRecEditable_G and (Rec."Line Type" = Rec."Line Type"::SKU);
        SetStatus();
    end;

    trigger OnAfterGetRecord()
    begin
        GetStyle();
        ScanCheckHeader_GT.CalcFields("No. of Difference Lines", "Qty. Difference", "Qty. Expected", "Qty. Recorded");
    end;

    trigger OnClosePage()
    begin
        //ScanCheckHeader_GT.Modify();
    end;

    trigger OnOpenPage()
    var
    // BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";
    begin
        Qty_G := 1;
        SetGlobals(ScanCheckHeader_GT);

        // [store-manager]
        // IsTabletClient := BETFNMobileStoremanagerMgt.CheckTabletClient()
    end;

    var
        ScanCheckHeader_GT: Record "BET FN Scan Check Header";
        SumItem_G: Boolean;
        SumColour_G: Boolean;
        SumVariant_G: Boolean;
        ShowTree_G: Boolean;
        StyleQtyField_G: Text;
        StyleNormalField_G: Text;
        StyleItemDescField_G: Text;
        LineView_G: Option Tree,Item,Colour,Variant,SKU;
        ShowDifferenceFct_G: Boolean;
        ShowAllFct_G: Boolean;
        VendorShipmentNo_G: Code[35];
        VendorCrMemoNo: Code[35];
        Cancel_G: Boolean;
        Qty_G: Decimal;
        ShowCompleteConfirmation_G: Boolean;
        SourceTable_G: Text;
        AddNewLineVis_G: Boolean;
        InfoField_G: array[4] of Text;
        InfoCaption_G: array[4] of Text;
        InfoField1Vis_G: Boolean;
        InfoField2Vis_G: Boolean;
        InfoField3Vis_G: Boolean;
        InfoField4Vis_G: Boolean;
        ShowApprove_G: Boolean;
        ShowFinishAndPost: Boolean;
        ShowReopen: Boolean;
        ShowPost_G: Boolean;
        OnlyRecQty_G: Boolean;
        SelectVariantAllowed_G: Boolean;
        QtyRecEditable_G: Boolean;
        QtyRecVisible_G: Boolean;
        NewItemInput_G: Text;
        NewItemVisible_G: Boolean;
        ShowExp_G: Boolean;
        NeedFurtherInput: Boolean;
        VendorShipmentNoVis_G: Boolean;
        VendorCrMemoNoVisible: Boolean;
        // IsTabletClient: Boolean; // [store-manager]
        BarcodeScanCapLbl: Label 'Scan Barcode';

    local procedure FilterLines(LineType_P: Option Tree,Item,Colour,Variant,SKU; Update_P: Boolean)
    begin
        Rec.FilterGroup(2);
        case LineType_P of
            LineType_P::Tree:
                Rec.SetRange("Line Type");
            LineType_P::Item:
                Rec.SetRange("Line Type", Rec."Line Type"::Item);
            LineType_P::Colour:
                Rec.SetRange("Line Type", Rec."Line Type"::Colour);
            LineType_P::Variant:
                Rec.SetRange("Line Type", Rec."Line Type"::Variant);
            LineType_P::SKU:
                Rec.SetRange("Line Type", Rec."Line Type"::SKU);
        end;
        Rec.FilterGroup(0);
        LineView_G := LineType_P;
        if Update_P then
            CurrPage.Update();
    end;

    local procedure FilterDifferences(FilterDifference_P: Boolean)
    begin
        Rec.FilterGroup(2);
        if FilterDifference_P then
            Rec.SetRange(Rec."Has Difference", true)
        else
            Rec.SetRange(Rec."Has Difference");
        Rec.FilterGroup(0);
        ShowDifferenceFct_G := not FilterDifference_P and not OnlyRecQty_G;
        ShowAllFct_G := FilterDifference_P and not OnlyRecQty_G;
        CurrPage.Update();
    end;

    local procedure SetVisibility(SourceType_P: Integer)
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
    begin
        SumItem_G := false;
        SumColour_G := false;
        SumVariant_G := false;
        if ScanCheckSourceTable_LT.Get(SourceType_P) then begin
            SumItem_G := ScanCheckSourceTable_LT."Scan Check Sum Item";
            SumColour_G := ScanCheckSourceTable_LT."Scan Check Sum Item Colour";
            SumVariant_G := ScanCheckSourceTable_LT."Scan Check Sum Item Variant";
        end;
        ShowTree_G := SumItem_G or SumColour_G or SumVariant_G;
    end;

    procedure UpdateSubFilter(SourceType_P: Integer)
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
    begin
        if ScanCheckSourceTable_LT.Get(SourceType_P) then
            FilterLines(ScanCheckSourceTable_LT."Default View", false);

        SetVisibility(SourceType_P);
        ShowDifferenceFct_G := not OnlyRecQty_G;
        ShowAllFct_G := false;
        CurrPage.Update();
    end;

    procedure UpdateSubPage()
    begin
        CurrPage.Update();
    end;

    local procedure GetStyle()
    begin
        // Qty fields
        case true of
            Rec."Qty. Difference" > 0:
                StyleQtyField_G := 'StrongAccent';
            Rec."Qty. Difference" = 0:
                StyleQtyField_G := 'Favorable';
            Rec."Qty. Difference" < 0:
                StyleQtyField_G := 'Attention'
        end;

        // all other fields
        if LineView_G <> LineView_G::Tree then
            StyleNormalField_G := 'Standard'
        else
            case Rec."Line Type" of
                Rec."Line Type"::Item:
                    StyleNormalField_G := 'StrongAccent';
                Rec."Line Type"::Colour:
                    StyleNormalField_G := 'StandardAccent';
                Rec."Line Type"::Variant:
                    StyleNormalField_G := 'StandardAccent';
                Rec."Line Type"::SKU:
                    StyleNormalField_G := 'Standard';
            end;

        if (Rec."Line Type" = Rec."Line Type"::SKU) and (Rec."Variant Code" = '') then
            StyleItemDescField_G := 'Attention'
        else
            StyleItemDescField_G := StyleNormalField_G;
    end;

    procedure SetHeader(ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    begin
        ScanCheckHeader_GT := ScanCheckHeader_PT;
        SetGlobals(ScanCheckHeader_PT);
        UpdateSubFilter(ScanCheckHeader_PT."Source Type");
        CurrPage.Caption := SourceTable_G + ' ' + ScanCheckHeader_PT."Source No.";
        Rec.FilterGroup(2);
        Rec.SetRange("Document No.", ScanCheckHeader_GT."Document No.");
        Rec.FilterGroup(0);
    end;

    procedure SetGlobals(ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PurchaseHeader: Record "Purchase Header";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        KeyRef_LKR: KeyRef;
        RecFound_L: Boolean;
    begin
        // Set Default appearance
        ShowCompleteConfirmation_G := true;
        ShowFinishAndPost := true;
        ShowReopen := false;
        AddNewLineVis_G := true;
        OnlyRecQty_G := ScanCheckHeader_PT."Only Qty. Recorded avail.";
        ShowExp_G := not OnlyRecQty_G;
        Clear(InfoCaption_G);
        Clear(InfoField_G);
        InfoField1Vis_G := false;
        InfoField2Vis_G := false;
        InfoField3Vis_G := false;
        InfoField4Vis_G := false;
        VendorShipmentNoVis_G := false;
        VendorCrMemoNoVisible := false;
        NeedFurtherInput := false;

        // Get appearance informations from scan checl source table and set the values
        if ScanCheckSourceTable_LT.Get(ScanCheckHeader_PT."Source Type") then begin

            // What is allowed?
            ShowCompleteConfirmation_G := ScanCheckSourceTable_LT."Allow complete confirmation";
            SelectVariantAllowed_G := ScanCheckSourceTable_LT."Allow to change Variant";
            QtyRecEditable_G := ScanCheckSourceTable_LT."Allow manual quantity input";
            AddNewLineVis_G := ScanCheckSourceTable_LT."Allow unknown SKU" in [ScanCheckSourceTable_LT."Allow unknown SKU"::OptionalNo, ScanCheckSourceTable_LT."Allow unknown SKU"::OptionalYes];
            NewItemVisible_G := ScanCheckSourceTable_LT."Allow to change Variant";

            // Set info fields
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
                        if WarehouseReceiptHeader."Vendor Shipment No." <> '' then
                            ScanCheckHeader_PT.Validate("Vendor Shipment No.", WarehouseReceiptHeader."Vendor Shipment No.");
                    end;

                Database::"Purchase Header":
                    //Use Vendor Cr. Memo No.
                    if (PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", ScanCheckHeader_PT."Source No.")) then
                        if (ScanCheckHeader_PT."Scan Check Process Type" = ScanCheckHeader_PT."Scan Check Process Type"::Invoice)
                        or (ScanCheckHeader_PT."Scan Check Process Type" = ScanCheckHeader_PT."Scan Check Process Type"::"Shipment & Invoice") then begin
                            NeedFurtherInput := true;
                            VendorCrMemoNoVisible := true;
                            if PurchaseHeader."Vendor Cr. Memo No." <> '' then
                                ScanCheckHeader_PT.Validate("Vendor Cr. Memo No.", PurchaseHeader."Vendor Cr. Memo No.");
                        end
            end;
        end;
        SourceTable_G := ScanCheckMgt_LC.GetTableCaption(ScanCheckHeader_PT."Source Type");
    end;

    local procedure SetStatus()
    begin
        ShowPost_G := ScanCheckHeader_GT."Approval needed" and ScanCheckHeader_GT."Document is approved";
        // Avoid error "Scan Already Finished" after posting error:
        ShowPost_G := ScanCheckHeader_GT."Scan Finished" and not ScanCheckHeader_GT."Document Posted";
        ShowFinishAndPost := not ScanCheckHeader_GT."Scan Finished";
        ShowReopen := ScanCheckHeader_GT."Scan Finished" and not ScanCheckHeader_GT."Document Posted";
        ShowApprove_G := ScanCheckHeader_GT."Approval needed" and not ScanCheckHeader_GT."Document is approved";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeScan(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; Value: Text; Cancel_G: Boolean; LineView_G: Option; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterScan(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; Value: Text; Cancel_G: Boolean; LineView_G: Option; var Line_L: Integer; var IsHandled: Boolean)
    begin
    end;
}
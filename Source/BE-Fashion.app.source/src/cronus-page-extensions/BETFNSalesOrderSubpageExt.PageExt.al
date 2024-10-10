/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079401 "BET FN Sales Order Subpage Ext" extends "Sales Order Subform"
{
    layout
    {
        modify(Control1)
        {
            FreezeColumn = Description;
        }

        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
                Visible = false;
            }
        }

        moveafter("No."; Description)

        modify("Item Reference No.")
        {
            trigger OnBeforeValidate()
            begin
                ItemReferenceNoOnAfterValidate();
            end;
        }
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
            }
        }

        addafter(Description)
        {
            field("BET FN Lot Code"; Rec."BET FN Lot Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Code.';
                Visible = false;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("BET FN Lot Quantity"; Rec."BET FN Lot Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Quantity.';
                Visible = false;

                trigger OnValidate()
                var
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    SalesLineFunctions_LC.UpdateLotQuantity_FN(Rec);
                    CurrPage.Update(true);
                end;
            }
            field("BET FN Lot Quantity Base"; Rec."BET FN Lot Quantity Base")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Quantity (Base).';
                Visible = false;
            }
        }

        addafter("Unit Price")
        {
            field("BET FN Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Suggested Retail Price.';
            }
        }

        modify("Qty. to Assign")
        {
            BlankZero = true;
        }

        addafter("Qty. Assigned")
        {
            field("BET FN Canceled"; Rec."BET FN Canceled")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the record is canceled.';
            }
            field("BET FN Cancel Date"; Rec."BET FN Cancel Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Cancel Date.';
            }
            field("BET FN Canceled Quantity"; Rec."BET FN Canceled Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the canceled quantity.';
                BlankZero = true;
            }
            field("BET FN Cancel Reason Code"; Rec."BET FN Cancel Reason Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Cancel Reason Code field.';
            }
            field("BET FN Canceled Amount LCY"; Rec."BET FN Canceled Amount LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Canceled Amount (LCY) field.';
            }
        }

        addlast(Control1)
        {
            field("BET FN Agent No"; Rec."BET FN Agent No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Agent No.';
            }
            field("BET FN Commission Code"; Rec."BET FN Commission Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Commission Code.';
            }
            field("BET FN No Of Commission Lines"; Rec."BET FN No Of Commission Lines")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of Commission Lines.';
            }
        }
    }

    actions
    {
        addafter("Insert Ext. Texts")
        {
            action("BET FN InsertAdvancedTexts")
            {
                ApplicationArea = All;
                Caption = 'Insert Advanced Texts (Fashion)';
                ToolTip = 'Insert Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    // Fashion TB
                    CurrPage.SaveRecord();
                    RecRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.InsertAdvancedTexts(RecRef_LRR, false, Rec.FieldNo("No."), true);
                end;
            }
            action("BET FN EditAdvancedTexts")
            {
                ApplicationArea = All;
                Caption = 'Edit Advanced Texts';
                ToolTip = 'Edit Advanced Texts';
                Image = TransferToLines;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    // Fashion TB
                    RecRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecRef_LRR, false);
                end;
            }
        }
        addafter("&Line")
        {
            group("BET FN F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("BET FN Matrix In")
                {
                    ApplicationArea = All;
                    Caption = 'Matrix Input';
                    ToolTip = 'Open the sales line matrix.';
                    Image = CalculateLines;
                    ShortcutKey = 'Alt+M';

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        BETFNCallSalesLineMatrix(false, true);
                    end;
                }
                action("BET FN Matrix Delivery")
                {
                    ApplicationArea = All;
                    Caption = 'Matrix Delivery';
                    ToolTip = 'Matrix Delivery';
                    Image = ShowMatrix;
                    ShortcutKey = 'Alt+F8';

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        BETFNMatrixOpenStockReceipt();
                    end;
                }
                action("BET FN Activate Cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Activate cancel';
                    ToolTip = 'Activate cancel';
                    Image = CancelLine;

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        BETFNCancelSelectedLines(true);
                    end;
                }
                action("BET FN Deactivate Cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Deactivate cancel';
                    ToolTip = 'Deactivate cancel';
                    Image = Stop;

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        BETFNCancelSelectedLines(false);
                    end;
                }
                action("BET FN Change Commission %")
                {
                    ApplicationArea = All;
                    Caption = 'Change Commission %';
                    ToolTip = 'Change Commission %';
                    Image = Percentage;

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        BETFNChangeCommission(); //BEDAV SF 04.05.15...
                    end;
                }
                action("BET FN Change Warehouse Shipment Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Change Warehouse Shipment Dates';
                    ToolTip = 'Change Warehouse Shipment Dates';
                    Image = ChangeDates;

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        BETFNChangeWhseShipmentDate(); //BEDAV SF 04.05.15
                    end;
                }
                action("BET FN Distribution Shipment Dates")
                {
                    ApplicationArea = All;
                    Caption = 'Distribution Shipment Dates';
                    ToolTip = 'Distribution Shipment Dates';
                    Image = Track;

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        BETFNCallDistribShipDate();
                    end;
                }
            }
        }
        addafter(SelectItemSubstitution)
        {
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = WageLines;
                RunObject = page "BET FN Document Commission Lns";
                RunPageLink = Type = const(Sale),
                                    "Document Type" = field("Document Type"),
                                    "Document No." = field("Document No."),
                                    "Document Line No." = field("Line No.");
                RunPageMode = View;
            }
            action("BET FN Select Item Substitution")
            {
                ApplicationArea = All;
                Caption = 'Select Item Substitution';
                ToolTip = 'Select Item Substitution';
                Image = SelectItemSubstitution;

                trigger OnAction()
                begin
                    Rec.ShowItemSub();
                end;
            }
            action("BET FN Value Added Service")
            {
                ApplicationArea = All;
                Caption = 'Value Added Services';
                ToolTip = 'Value Added Services';
                Image = ServiceAccessories;
                RunObject = page "BET FN Value Added Serv Ass Lt";
                RunPageLink = "Source Table" = const(37),
                              "Source SystemId" = field(SystemId);
            }
        }
    }

    local procedure ItemReferenceNoOnAfterValidate()
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        //beterna MTH 15.11.17...
        if Rec."BET FN Agent No" <> '' then begin
            CurrPage.SaveRecord();
            Clear(BETFNCommissionMgt);
            BETFNCommissionMgt.CreateSalesCommissionLines(Rec);
        end;
        //...beterna MTH 15.11.17
    end;

    /// <summary>
    /// BETFNChangeCommission.
    /// </summary>
    procedure BETFNChangeCommission()
    var
        SalesLine: Record "Sales Line";
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
        CommissionValue: Decimal;
        changed: Integer;
        Skipped: Integer;
        EnterNewCommissionValueTxt: Label 'Please, give an new Commission Value (No of. Lines %1):', Comment = '%1';
        FinishMsg: Label 'The new commission rate %1% has been applied to the marked sale lines.\\Modified: %2\Skipped: %3', Comment = '%1,%2,%3';
    begin
        //BEDAV SF 04.05.15...
        CurrPage.SetSelectionFilter(SalesLine);

        //if ManualCommissionChange_LP.RunModal() <> Action::OK then
        //  exit;

        if (not Evaluate(CommissionValue, InputDialog(StrSubstNo(EnterNewCommissionValueTxt, SalesLine.Count())))) and
           (CommissionValue <= 0)
        then
            exit;

        if SalesLine.FindSet() then
            repeat
                if BETFNSalesLineFunctions.ProvManualChange_FN(SalesLine, CommissionValue) then
                    changed += 1
                else
                    Skipped += 1;
            until SalesLine.Next() = 0;
        Message(FinishMsg, CommissionValue, changed, Skipped);
        //... BEDAV SF 04.05.15
    end;

    /// <summary>
    /// BETFNChangeWhseShipmentDate.
    /// </summary>
    procedure BETFNChangeWhseShipmentDate()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
        WhsShipmentDate_L: Date;
        EnterNewWHSShipmentDataTxt: Label 'Please, give an new Warehouse Shipment Daten (No of. Lines %1):', Comment = '%1';
        OrderTypeRequiresInventoryCheckErr: Label 'The Input was prevented because the order type %1 requires an inventory check.\\Input in an order type without inventory check are allowed.', Comment = '%1';
        WHSShipmentDateChangedMsg: Label 'Whse. Shipment Date was changed.';
    begin
        //BEDAV SF 04.05.15...
        CurrPage.SetSelectionFilter(SalesLine_LT);
        if SalesLine_LT.FindSet() then begin
            SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");
            if SalesHeaderFunctions_LC.IsReorder_FN(SalesHeader_LT) then
                Error(OrderTypeRequiresInventoryCheckErr, Rec."BET FN Order Type Variable");

            if (Evaluate(WhsShipmentDate_L, InputDialog(StrSubstNo(EnterNewWHSShipmentDataTxt, SalesLine_LT.Count())))) and
               (WhsShipmentDate_L <> 0D)
            then
                SalesLineFunctions_LC.ChangeWhseShipmentDateOnSalesLines_FN(SalesLine_LT, WhsShipmentDate_L);
            Message(WHSShipmentDateChangedMsg);
        end;
        //...BEDAV SF 04.05.15
    end;

    local procedure InputDialog(LabelCaption: Text) RetVal: Text
    var
        BETFNStandardDialog: Page "BET FN Standard Dialog";

    begin
        Clear(BETFNStandardDialog);
        BETFNStandardDialog.LookupMode(true);
        BETFNStandardDialog.SetUpTextValue(true, LabelCaption, '');
        if not (BETFNStandardDialog.RunModal() = Action::LookupOK) then
            exit;

        RetVal := BETFNStandardDialog.GetValueText();

    end;

    /// <summary>
    /// BETFNMatrixOpenPrefacing.
    /// </summary>
    procedure BETFNMatrixOpenPrefacing()
    var
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        SalesLineMatrix_LP: Page "BET FN Sales Line Matrix";
    begin
        Rec.TestField(Type, Rec.Type::Item);

        Rec.TestField("No.");
        MatrixLine_LT.CreateLines(Rec, true);
        Commit();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Sale);
        MatrixLine_LT.SetRange("Document Type", MatrixLine_LT."Document Type"::Order);
        MatrixLine_LT.SetRange("Document No.", Rec."Document No.");
        MatrixLine_LT.SetFilter("Line Type", '<>%1&<>%2', MatrixLine_LT."Line Type"::"Unit Cost",
                                                             MatrixLine_LT."Line Type"::"Gross S. Price");

        SalesLineMatrix_LP.DefPrefacing(Rec, true);
        SalesLineMatrix_LP.RunModal();
        Clear(SalesLineMatrix_LP);
    end;

    /// <summary>
    /// BETFNMatrixOpenStockReceipt.
    /// </summary>
    procedure BETFNMatrixOpenStockReceipt()
    var
        MatrixLine_LT: Record "BET FN Sales Line Matrix";
        SalesLineMatrix_LP: Page "BET FN Sales Line Matrix";
    begin
        Rec.TestField(Type, Rec.Type::Item);

        Rec.TestField("No.");
        MatrixLine_LT.CreateLines(Rec, false);
        Commit();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Sale);
        MatrixLine_LT.SetRange("Document Type", MatrixLine_LT."Document Type"::Order);
        MatrixLine_LT.SetRange("Document No.", Rec."Document No.");
        MatrixLine_LT.SetFilter("Line Type", '<>%1&<>%2', MatrixLine_LT."Line Type"::"Unit Cost", MatrixLine_LT."Line Type"::"Gross S. Price");

        SalesLineMatrix_LP.DefPrefacing(Rec, false);
        SalesLineMatrix_LP.RunModal();
        Clear(SalesLineMatrix_LP);
    end;

    /// <summary>
    /// BETFNCancelSelectedLines.
    /// </summary>
    /// <param name="IsCancel_P">Boolean.</param>
    procedure BETFNCancelSelectedLines(IsCancel_P: Boolean)
    var
        CancelReason_LT: Record "BET FN Cancel Reason";
        SalesHeader_LT: Record "Sales Header";
        SalesLine2_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ActivatingCancelQst: Label 'Activating Cancel for %1 line(s). Continue?', Comment = '%1';
        CancelledTxt: Label 'Canceled...';
        DeactivatingCancelQst: Label 'Deactivating Cancel for %1 line(s). Continue?', Comment = '%1';
    begin
        SalesLine_LT.Reset();
        CurrPage.SetSelectionFilter(SalesLine_LT);
        if SalesLine_LT.FindFirst() then begin
            SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");
#pragma warning disable AL0432
            OnBETFNCancelSelectedLinesBeforeSlsHdrTestStatusOpen(SalesLine_LT, SalesHeader_LT, IsCancel_P);
#pragma warning restore AL0432
            BETFNOnCancelSelectedLinesBeforeSlsHdrTestStatusOpen(SalesLine_LT, SalesHeader_LT, IsCancel_P);
            SalesHeader_LT.TestStatusOpen();

            if IsCancel_P then
                if not (Page.RunModal(Page::"BET FN Cancel Reason", CancelReason_LT) = Action::LookupOK) then
                    exit;

            if IsCancel_P then begin
                if not ConfirmManagement.GetResponse(StrSubstNo(ActivatingCancelQst, SalesLine_LT.Count()), false) then
                    exit;
            end else
                if not ConfirmManagement.GetResponse(StrSubstNo(DeactivatingCancelQst, SalesLine_LT.Count()), false) then
                    exit;

            SalesLine_LT.FindSet(true);
            //BEDAV LT 20.04.15...
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(SalesLine_LT.Count(), CancelledTxt);
            //...BEDAV LT 20.04.15
            repeat
                DialogMgt_LC.UpdateDialog(50); //BEDAV LT 20.04.15
                SalesLine2_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.", SalesLine_LT."Line No.");
                BETFNOnCancelSelectedLineAfterSalesLine2Get(SalesHeader_LT, SalesLine2_LT, IsCancel_P);
                // Fashion beterna SFI 06.07.18 alle nachfolgenden Variablen von SalesLine_LT auf SalesLine2_LT
                if IsCancel_P then begin
                    SalesLine2_LT.Validate("BET FN Canceled", true);
                    if SalesLine2_LT."BET FN Canceled Quantity" > 0 then //BEDAV LT 20.04.15
                        SalesLine2_LT."BET FN Cancel Reason Code" := CancelReason_LT.Code;
                end else begin
                    SalesLine2_LT.Validate("BET FN Canceled", false);
                    SalesLine2_LT."BET FN Cancel Reason Code" := '';
                end;
                SalesLine2_LT.Modify();
                BETFNOnCancelSelectedLineAfterSalesLine2Modify(SalesHeader_LT, SalesLine2_LT, IsCancel_P);
            until SalesLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();  //BEDAV 20.04.15
        end;
    end;

    /// <summary>
    /// BETFNCallSalesLineMatrix.
    /// </summary>
    /// <param name="IsCompleteDocument_P">Boolean.</param>
    /// <param name="ShowAllColours_P">Boolean.</param>
    procedure BETFNCallSalesLineMatrix(IsCompleteDocument_P: Boolean; ShowAllColours_P: Boolean)
    var
        SlsLineMatrix_LP: Page "BET FN Sales Line Matrix 2";
    begin
        SlsLineMatrix_LP.SetSalesLine(Rec, IsCompleteDocument_P, ShowAllColours_P);
        SlsLineMatrix_LP.Run();
    end;

    /// <summary>
    /// BETFNCallDistribShipDate.
    /// </summary>
    procedure BETFNCallDistribShipDate()
    var
        DistribHeader_LT: Record "BET FN Distribution Hdr Sale";
        SalesLine_LT: Record "Sales Line";
        DistribShipDate_LF: Page "BET FN Distribution Shipment D";
    begin
        // [distribution]
        Rec.TestField("BET FN Block Order");
        Clear(DistribShipDate_LF);
        Clear(DistribHeader_LT);
        SalesLine_LT := Rec;
        SalesLine_LT.TestField(Type, SalesLine_LT.Type::Item);
        DistribHeader_LT.SetRange("Document Type", SalesLine_LT."Document Type");
        DistribHeader_LT.SetRange("Document No.", SalesLine_LT."Document No.");
        DistribHeader_LT.SetRange("Item No.", SalesLine_LT."No.");
        if SalesLine_LT."BET FN Lot Code" = '' then begin
            SalesLine_LT.TestField("BET FN Colour");
            SalesLine_LT.TestField("BET FN Size Run");
            DistribHeader_LT.SetRange("Size Run", SalesLine_LT."BET FN Size Run");
            DistribHeader_LT.SetRange(Colour, SalesLine_LT."BET FN Colour");
        end;
        DistribHeader_LT.SetRange("Allocation Type", DistribHeader_LT."Allocation Type"::Receivable);
        DistribShipDate_LF.SetTableView(DistribHeader_LT);
        DistribShipDate_LF.Editable(true);
        DistribShipDate_LF.Run();
    end;

    /// <summary>
    /// BETFNGetNewLineNo.
    /// </summary>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    /// <returns>Return value of type Integer.</returns>
    procedure BETFNGetNewLineNo(SalesLine_PT: Record "Sales Line"): Integer
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        if SalesLine_LT.FindLast() then
            exit(SalesLine_LT."Line No." + 10000)
        else
            exit(10000);
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    [Obsolete('#25904 Pending removal - replaced by procedure BETFNOnCancelSelectedLinesBeforeSlsHdrTestStatusOpen', '22.1')]
    [IntegrationEvent(false, false)]
    local procedure OnBETFNCancelSelectedLinesBeforeSlsHdrTestStatusOpen(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; IsCancel: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLinesBeforeSlsHdrTestStatusOpen(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; IsCancel: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLineAfterSalesLine2Modify(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; IsCancel: boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLineAfterSalesLine2Get(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; IsCancel: boolean)
    begin
    end;



}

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
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }

        addafter(Description)
        {
            field("BET FN Lot Code"; Rec."BET FN Lot Code")
            {
                ApplicationArea = All;
                Visible = false;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("BET FN Lot Quantity"; Rec."BET FN Lot Quantity")
            {
                ApplicationArea = All;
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
                Visible = false;
            }
        }

        addafter("Unit Price")
        {
            field("BET FN Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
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
            }
            field("BET FN Cancel Date"; Rec."BET FN Cancel Date")
            {
                ApplicationArea = All;
                Visible = not UseCancelEntries;
                Editable = not UseCancelEntries;
                Enabled = not UseCancelEntries;
            }
            field("BET FN Canceled Quantity"; Rec."BET FN Canceled Quantity")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = not UseCancelEntries;
                Editable = not UseCancelEntries;
                Enabled = not UseCancelEntries;
            }
            field("BET FN Cancel Reason Code"; Rec."BET FN Cancel Reason Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Canceled Amount LCY"; Rec."BET FN Canceled Amount LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Canceled Amount"; Rec."BET FN Canceled Amount")
            {
                ApplicationArea = All;
            }
            field("BET FN Qty. to Cancel"; Rec."BET FN Qty. to Cancel")
            {
                ApplicationArea = All;
                Visible = UseCancelEntries;
                Editable = UseCancelEntries;
                Enabled = UseCancelEntries;
                BlankZero = true;
            }
            field("BET FN Quantity Canceled"; Rec."BET FN Quantity Canceled")
            {
                ApplicationArea = All;
                Visible = UseCancelEntries;
                Enabled = UseCancelEntries;
                BlankZero = true;
            }
        }

        addlast(Control1)
        {
            field("BET FN Agent No"; Rec."BET FN Agent No")
            {
                ApplicationArea = All;
            }
            field("BET FN Commission Code"; Rec."BET FN Commission Code")
            {
                ApplicationArea = All;
            }
            field("BET FN No Of Commission Lines"; Rec."BET FN No Of Commission Lines")
            {
                ApplicationArea = All;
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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                    BETFNLicenseCheckMgt.CheckLicense();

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
                    var
                        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                    begin
                        SalesLineFunctions_LC.BETFNCallSalesLineMatrix(Rec, false, true);
                    end;
                }
                action("BET FN Matrix Delivery")
                {
                    ApplicationArea = All;
                    Caption = 'Matrix Delivery';
                    ToolTip = 'Matrix Delivery';
                    Image = ShowMatrix;
                    ShortcutKey = 'Alt+F8';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39901 Pending removal - Use Page "BET FN Sales Line Matrix 2" (will be removed on 29)';
                    ObsoleteTag = '26.5';

                    trigger OnAction()
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();

#pragma warning disable AL0432
                        BETFNMatrixOpenStockReceipt();
#pragma warning restore AL0432
                    end;
                }
                action("BET FN Activate Cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Activate cancel';
                    ToolTip = 'Activate cancel';
                    Image = CancelLine;

                    trigger OnAction()
                    var
                        SalesLine: Record "Sales Line";
                        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();

                        SalesLine.Reset();
                        CurrPage.SetSelectionFilter(SalesLine);
                        BETFNSalesLineFunctions.BETFNCancelSelectedLines(SalesLine, true);
                    end;
                }
                action("BET FN Deactivate Cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Deactivate cancel';
                    ToolTip = 'Deactivate cancel';
                    Image = Stop;

                    trigger OnAction()
                    var
                        SalesLine: Record "Sales Line";
                        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();

                        SalesLine.Reset();
                        CurrPage.SetSelectionFilter(SalesLine);
                        BETFNSalesLineFunctions.BETFNCancelSelectedLines(SalesLine, false);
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
                        BETFNLicenseCheckMgt.CheckLicense();

                        BETFNChangeCommission();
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
                        BETFNLicenseCheckMgt.CheckLicense();

                        BETFNChangeWhseShipmentDate();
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
                        BETFNLicenseCheckMgt.CheckLicense();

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
                ObsoleteState = Pending;
                ObsoleteReason = '#21730 Action will be removed in the Future because Action exists in the Base Application';
                ObsoleteTag = '25.2';
                Image = SelectItemSubstitution;
                Visible = false;
                Enabled = false;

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
            action("BET FN Cancel Entries")
            {
                ApplicationArea = All;
                Caption = 'Cancel Entries';
                ToolTip = 'Cancel Entries';
                Image = CancelledEntries;
                Visible = UseCancelEntries;
                Enabled = UseCancelEntries;
                RunObject = page "BET FN Sales Cancel Entries";
                RunPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("Document No."),
                              "Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }

    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        UseCancelEntries: Boolean;

    trigger OnOpenPage()
    begin
        UseCancelEntries := BETFNFeatureKeyMgt.IsCancelEntryEnabled()
    end;

    local procedure ItemReferenceNoOnAfterValidate()
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        if Rec."BET FN Agent No" <> '' then begin
            CurrPage.SaveRecord();
            Clear(BETFNCommissionMgt);
            BETFNCommissionMgt.CreateSalesCommissionLines(Rec);
        end;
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
        CurrPage.SetSelectionFilter(SalesLine);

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
    end;

    /// <summary>
    /// BETFNChangeWhseShipmentDate.
    /// </summary>
    procedure BETFNChangeWhseShipmentDate()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
        WhsShipmentDate: Date;
        EnterNewWHSShipmentDataTxt: Label 'Please, give an new Warehouse Shipment Daten (No of. Lines %1):', Comment = '%1';
        OrderTypeRequiresInventoryCheckErr: Label 'The Input was prevented because the order type %1 requires an inventory check.\\Input in an order type without inventory check are allowed.', Comment = '%1';
        WHSShipmentDateChangedMsg: Label 'Whse. Shipment Date was changed.';
    begin
        CurrPage.SetSelectionFilter(SalesLine);
        if SalesLine.FindSet() then begin
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
            SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension
            if BETFNSalesHeaderFunctions.IsReorder_FN(SalesHeader) then
                Error(OrderTypeRequiresInventoryCheckErr, Rec."BET FN Order Type Variable");

            if (Evaluate(WhsShipmentDate, InputDialog(StrSubstNo(EnterNewWHSShipmentDataTxt, SalesLine.Count())))) and
               (WhsShipmentDate <> 0D)
            then
                BETFNSalesLineFunctions.ChangeWhseShipmentDateOnSalesLines_FN(SalesLine, WhsShipmentDate);
            Message(WHSShipmentDateChangedMsg);
        end;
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
    [Obsolete('#39901 Pending removal - Use Page "BET FN Sales Line Matrix 2 " (will be removed on 29)', '26.5')]
    procedure BETFNMatrixOpenPrefacing()
    var
#pragma warning disable AL0432
        BETFNSalesLineMatrix: Record "BET FN Sales Line Matrix";
        BETFNSalesLineMatrixPage: Page "BET FN Sales Line Matrix";
#pragma warning restore AL0432
    begin
        Rec.TestField(Type, Rec.Type::Item);

        Rec.TestField("No.");
        BETFNSalesLineMatrix.CreateLines(Rec, true);
        Commit();
        BETFNSalesLineMatrix.SetRange("Document Class", BETFNSalesLineMatrix."Document Class"::Sale);
        BETFNSalesLineMatrix.SetRange("Document Type", BETFNSalesLineMatrix."Document Type"::Order);
        BETFNSalesLineMatrix.SetRange("Document No.", Rec."Document No.");
        BETFNSalesLineMatrix.SetFilter("Line Type", '<>%1&<>%2', BETFNSalesLineMatrix."Line Type"::"Unit Cost",
                                                             BETFNSalesLineMatrix."Line Type"::"Gross S. Price");

        BETFNSalesLineMatrixPage.DefPrefacing(Rec, true);
        BETFNSalesLineMatrixPage.RunModal();
        Clear(BETFNSalesLineMatrixPage);
    end;

    /// <summary>
    /// BETFNMatrixOpenStockReceipt.
    /// </summary>
    [Obsolete('#39901 Pending removal - Use Page "BET FN Sales Line Matrix 2 " (will be removed on 29)', '26.5')]
    procedure BETFNMatrixOpenStockReceipt()
    var
#pragma warning disable AL0432
        BETFNSalesLineMatrix: Record "BET FN Sales Line Matrix";
        BETFNSalesLineMatrixPage: Page "BET FN Sales Line Matrix";
#pragma warning restore AL0432
    begin
        Rec.TestField(Type, Rec.Type::Item);

        Rec.TestField("No.");
        BETFNSalesLineMatrix.CreateLines(Rec, false);
        Commit();
        BETFNSalesLineMatrix.SetRange("Document Class", BETFNSalesLineMatrix."Document Class"::Sale);
        BETFNSalesLineMatrix.SetRange("Document Type", BETFNSalesLineMatrix."Document Type"::Order);
        BETFNSalesLineMatrix.SetRange("Document No.", Rec."Document No.");
        BETFNSalesLineMatrix.SetFilter("Line Type", '<>%1&<>%2', BETFNSalesLineMatrix."Line Type"::"Unit Cost", BETFNSalesLineMatrix."Line Type"::"Gross S. Price");

        BETFNSalesLineMatrixPage.DefPrefacing(Rec, false);
        BETFNSalesLineMatrixPage.RunModal();
        Clear(BETFNSalesLineMatrixPage);
    end;

    [Obsolete('#38920 Pending removal- Moved. Use BETFNCancelSelectedLines in CU "BET FN Sales Line Functions" instead (will be removed on version 29)', '26.3')]
    /// <summary>
    /// BETFNCancelSelectedLines.
    /// </summary>
    /// <param name="IsCancel">Boolean.</param>
    procedure BETFNCancelSelectedLines(IsCancel: Boolean)
    var
        BETFNCancelReason: Record "BET FN Cancel Reason";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ActivatingCancelQst: Label 'Activating Cancel for %1 line(s). Continue?', Comment = '%1';
        CancelledTxt: Label 'Canceled...';
        DeactivatingCancelQst: Label 'Deactivating Cancel for %1 line(s). Continue?', Comment = '%1';
        SalesLineCount: Integer;
    begin
        SalesLine.Reset();
        CurrPage.SetSelectionFilter(SalesLine);
        SalesLineCount := SalesLine.Count();
        if SalesLine.FindFirst() then begin
            SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
#pragma warning disable AL0432
            BETFNOnCancelSelectedLinesBeforeSlsHdrTestStatusOpen(SalesLine, SalesHeader, IsCancel);
#pragma warning restore AL0432
            SalesHeader.TestStatusOpen();

            if IsCancel then begin
                if not (Page.RunModal(Page::"BET FN Cancel Reason", BETFNCancelReason) = Action::LookupOK) then
                    exit;

                if not ConfirmManagement.GetResponse(StrSubstNo(ActivatingCancelQst, SalesLineCount), false) then
                    exit;
            end else begin
                if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                    if not (Page.RunModal(Page::"BET FN Cancel Reason", BETFNCancelReason) = Action::LookupOK) then
                        exit;

                if not ConfirmManagement.GetResponse(StrSubstNo(DeactivatingCancelQst, SalesLineCount), false) then
                    exit;
            end;

            SalesLine.FindSet(true);
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(SalesLineCount, CancelledTxt);
            repeat
                BETFNDialogMgt.UpdateDialog(50);
                SalesLine2 := SalesLine;
#pragma warning disable AL0432
                BETFNOnCancelSelectedLineAfterSalesLine2Get(SalesHeader, SalesLine2, IsCancel);
#pragma warning restore AL0432

                if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                    SalesLine2."BET FN Cancel Reason Code" := BETFNCancelReason.Code;

                if IsCancel then begin
                    SalesLine2.Validate("BET FN Canceled", true);
                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                        if SalesLine2."BET FN Canceled Quantity" > 0 then
                            SalesLine2."BET FN Cancel Reason Code" := BETFNCancelReason.Code;
                end else
                    SalesLine2.Validate("BET FN Canceled", false);

                SalesLine2.Modify();
#pragma warning disable AL0432
                BETFNOnCancelSelectedLineAfterSalesLine2Modify(SalesHeader, SalesLine2, IsCancel);
#pragma warning restore AL0432
            until SalesLine.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    /// <summary>
    /// BETFNCallSalesLineMatrix.
    /// </summary>
    /// <param name="IsCompleteDocument">Boolean.</param>
    /// <param name="ShowAllColours">Boolean.</param>
    [Obsolete('#39901 Pending removal - Use SalesLineFunctions_LC.BETFNCallSalesLineMatrix (will be removed on 29)', '26.5')]
    procedure BETFNCallSalesLineMatrix(IsCompleteDocument: Boolean; ShowAllColours: Boolean)
    var
        BETFNSalesLineMatrix2: Page "BET FN Sales Line Matrix 2";
    begin
        BETFNSalesLineMatrix2.SetSalesLine(Rec, IsCompleteDocument, ShowAllColours);
        BETFNSalesLineMatrix2.Run();
    end;

    /// <summary>
    /// BETFNCallDistribShipDate.
    /// </summary>
    procedure BETFNCallDistribShipDate()
    var
        BETFNDistributionHdrSale: Record "BET FN Distribution Hdr Sale";
        SalesLine: Record "Sales Line";
        BETFNDistributionShipmentD: Page "BET FN Distribution Shipment D";
    begin
        // [distribution]
        Rec.TestField("BET FN Block Order");
        Clear(BETFNDistributionShipmentD);
        Clear(BETFNDistributionHdrSale);
        SalesLine := Rec;
        SalesLine.TestField(Type, SalesLine.Type::Item);
        BETFNDistributionHdrSale.SetRange("Document Type", SalesLine."Document Type");
        BETFNDistributionHdrSale.SetRange("Document No.", SalesLine."Document No.");
        BETFNDistributionHdrSale.SetRange("Item No.", SalesLine."No.");
        if SalesLine."BET FN Lot Code" = '' then begin
            SalesLine.TestField("BET FN Colour");
            SalesLine.TestField("BET FN Size Run");
            BETFNDistributionHdrSale.SetRange("Size Run", SalesLine."BET FN Size Run");
            BETFNDistributionHdrSale.SetRange(Colour, SalesLine."BET FN Colour");
        end;
        BETFNDistributionHdrSale.SetRange("Allocation Type", BETFNDistributionHdrSale."Allocation Type"::Receivable);
        BETFNDistributionShipmentD.SetTableView(BETFNDistributionHdrSale);
        BETFNDistributionShipmentD.Editable(true);
        BETFNDistributionShipmentD.Run();
    end;

    /// <summary>
    /// BETFNGetNewLineNo.
    /// </summary>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <returns>Return value of type Integer.</returns>
    procedure BETFNGetNewLineNo(SalesLine: Record "Sales Line"): Integer
    var
        SalesLineLocal: Record "Sales Line";
    begin
        SalesLineLocal.Reset();
        SalesLineLocal.SetRange("Document Type", SalesLine."Document Type");
        SalesLineLocal.SetRange("Document No.", SalesLine."Document No.");
        if SalesLineLocal.FindLast() then
            exit(SalesLineLocal."Line No." + 10000)
        else
            exit(10000);
    end;

    [Obsolete('#38920 Pending removal - Moved. Use BETFNOnCancelSelectedLinesBeforeSlsHdrTestStatusOpen in CU "BET FN Sales Line Functions" (will be removed on version 31)', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLinesBeforeSlsHdrTestStatusOpen(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; IsCancel: Boolean)
    begin
    end;

    [Obsolete('#38920 Pending removal - Moved. Use BETFNOnCancelSelectedLineAfterSalesLine2Modify in CU "BET FN Sales Line Functions" (will be removed on version 31)', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLineAfterSalesLine2Modify(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; IsCancel: Boolean)
    begin
    end;

    [Obsolete('#38920 Pending removal - Moved. Use BETFNOnCancelSelectedLineAfterSalesLine2Get in CU "BET FN Sales Line Functions" instead (will be removed on version 31)', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure BETFNOnCancelSelectedLineAfterSalesLine2Get(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; IsCancel: Boolean)
    begin
    end;

}

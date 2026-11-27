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
                Visible = LotFieldsVisible;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field("BET FN Lot Quantity"; Rec."BET FN Lot Quantity")
            {
                ApplicationArea = All;
                Visible = LotFieldsVisible;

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
                Visible = LotFieldsVisible;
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
            field("BET FN Original Quantity"; Rec."BET FN Original Quantity")
            {
                ApplicationArea = All;
                Visible = false;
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
                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
            field("BET FN Quantity Canceled"; Rec."BET FN Quantity Canceled")
            {
                ApplicationArea = All;
                Visible = UseCancelEntries;
                Enabled = UseCancelEntries;
                BlankZero = true;
            }
            field("BET FN Attached To Blk Ord No"; Rec."BET FN Attached To Blk Ord No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Attached To Blk Ord Ln"; Rec."BET FN Attached To Blk Ord Ln")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addlast(Control1)
        {
            field("BET FN Agent No"; Rec."BET FN Agent No")
            {
                ApplicationArea = All;
            }
#pragma warning disable AL0432
            field("BET FN Commission Code"; Rec."BET FN Commission Code")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
            field("BET FN No Of Commission Lines"; Rec."BET FN No Of Commission Lines")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
#pragma warning restore AL0432
        }
    }

    actions
    {
        addafter("Insert Ext. Texts")
        {
            action("BET FN InsertAdvancedTexts")
            {
                AccessByPermission = tabledata "BET FN Advanced Text Mgt Hdr" = rim;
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
                AccessByPermission = tabledata "BET FN Advanced Text Mgt Hdr" = rim;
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
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                    ObsoleteTag = '29.0';

                    trigger OnAction()
                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();

#pragma warning disable AL0432
                        BETFNChangeCommission();
#pragma warning restore AL0432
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
                    AccessByPermission = tabledata "BET FN Distribution Hdr Sale" = r;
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
        addafter(GetPrices)
        {
            action("BET FN Get Prices Selected Lines")
            {
                AccessByPermission = tabledata "Sales Price Access" = r;
                ApplicationArea = All;
                Caption = 'Get Prices for Selected Lines';
                ToolTip = 'Run the price finding again for all selected lines and update the unit price and line discount with the current price information.';
                Image = UpdateUnitCost;

                trigger OnAction()
                var
                    SalesLine: Record "Sales Line";
                    BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    CurrPage.SaveRecord();
                    CurrPage.SetSelectionFilter(SalesLine);
                    BETFNSalesPriceCalcFuncs.UpdatePricesForSelectedSalesLines(SalesLine);
                    CurrPage.Update(false);
                end;
            }
        }
        addafter(SelectItemSubstitution)
        {
#pragma warning disable AL0432
            action("BET FN DocCommissionLines")
            {
                AccessByPermission = tabledata "BET FN Commission" = r;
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
#pragma warning restore AL0432
            action("BET FN Value Added Service")
            {
                AccessByPermission = tabledata "BET FN Value Added Serv. Ass." = r;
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
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        UseCancelEntries: Boolean;
        LotFieldsVisible: Boolean;

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        UseCancelEntries := BETFNFeatureKeyMgt.IsCancelEntryEnabled();
        LotFieldsVisible := BETFNFashionCheckMgt.GetLotVisibility(Page::"Sales Order Subform");
    end;

    /// <summary>
    /// BETFNChangeCommission.
    /// </summary>
    [Obsolete('#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)', '29.0')]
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
#pragma warning disable AL0432
                if BETFNSalesLineFunctions.ProvManualChange_FN(SalesLine, CommissionValue) then
#pragma warning restore AL0432
                    changed += 1
                else
                    Skipped += 1;
            until SalesLine.Next() = 0;
        Message(FinishMsg, CommissionValue, changed, Skipped);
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
    /// BETFNChangeWhseShipmentDate.
    /// </summary>
    procedure BETFNChangeWhseShipmentDate()
    var
        SalesLine: Record "Sales Line";
        BetFnSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
    begin
        CurrPage.SetSelectionFilter(SalesLine);
        BetFnSalesLineFunctions.BETFNChangeWhseShipmentDate(SalesLine, Rec."BET FN Order Type Variable");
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

        BETFNOnBeforeSetTableView(BETFNDistributionHdrSale, SalesLine);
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

    [IntegrationEvent(false, false)]
    local procedure BETFNOnBeforeSetTableView(var BetFnDistributionHdrSale: Record "BET FN Distribution Hdr Sale"; SalesLine: Record "Sales Line")
    begin
    end;

}

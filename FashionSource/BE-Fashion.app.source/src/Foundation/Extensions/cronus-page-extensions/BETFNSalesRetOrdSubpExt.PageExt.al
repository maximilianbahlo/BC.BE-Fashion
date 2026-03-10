/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079210 "BET FN Sales Ret Ord Subp Ext" extends "Sales Return Order Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
                trigger OnValidate()
                var
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                begin
                    InsertExtendedText(false);

                    if Rec."BET FN Agent No" <> '' then begin
                        CurrPage.SaveRecord();
                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.CreateSalesCommissionLines(Rec);
                    end;

                    if (Rec.Type = Rec.Type::"Charge (Item)") and (Rec."BET FN EAN Code" <> xRec."BET FN EAN Code") and
                       (xRec."BET FN EAN Code" <> '')
                    then
                        CurrPage.SaveRecord();

                    if (Rec.Reserve = Rec.Reserve::Always) and
                       (Rec."Outstanding Qty. (Base)" <> 0) and
                       (Rec."BET FN EAN Code" <> xRec."BET FN EAN Code")
                    then begin
                        CurrPage.SaveRecord();
                        Rec.AutoReserve();
                        CurrPage.Update(false);
                    end;
                end;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
                trigger OnValidate()
                var
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                begin
                    InsertExtendedText(false);

                    if Rec."BET FN Agent No" <> '' then begin
                        CurrPage.SaveRecord();
                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.CreateSalesCommissionLines(Rec);
                    end;

                    if (Rec.Type = Rec.Type::"Charge (Item)") and (Rec."BET FN GTIN Code" <> xRec."BET FN GTIN Code") and
                       (xRec."BET FN GTIN Code" <> '')
                    then
                        CurrPage.SaveRecord();

                    if (Rec.Reserve = Rec.Reserve::Always) and
                       (Rec."Outstanding Qty. (Base)" <> 0) and
                       (Rec."BET FN GTIN Code" <> xRec."BET FN GTIN Code")
                    then begin
                        CurrPage.SaveRecord();
                        Rec.AutoReserve();
                        CurrPage.Update(false);
                    end;
                end;
            }
        }

        addafter(Description)
        {
            field("BET FN Lot Code"; Rec."BET FN Lot Code")
            {
                ApplicationArea = All;
                Visible = LotFieldsVisible;
            }
            field("BET FN Lot Quantity"; Rec."BET FN Lot Quantity")
            {
                ApplicationArea = All;
                Visible = LotFieldsVisible;
            }
            field("BET FN Lot Quantity Base"; Rec."BET FN Lot Quantity Base")
            {
                ApplicationArea = All;
                Visible = LotFieldsVisible;
            }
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
        }

        addafter("Return Reason Code")
        {
            field("BET FN Return Reason Desc"; Rec."BET FN Return Reason Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter(Quantity)
        {
            field("BET FN Registered Quantity"; Rec."BET FN Registered Quantity")
            {
                ApplicationArea = All;
                BlankZero = true;
                Editable = false;
            }

            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                Editable = false;
            }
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
    }


    actions
    {
        addafter("Order &Tracking")
        {
            action("BET FN Create Substitute Order (Selection)")
            {
                ApplicationArea = All;
                Caption = 'Create Substitute Order (Selection)';
                ToolTip = 'Create Substitute Order (Selection)';
                Image = ItemSubstitution;

                trigger OnAction()
                var
                    SalesHeader_LT: Record "Sales Header";
                    SalesLine_LT: Record "Sales Line";
                    SubstituteOrderMgt_LC: Codeunit "BET FN Substitute Order Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    SalesLine_LT.Reset();
                    BETFNGetSelectionFilter(SalesLine_LT);
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
                    SalesHeader_LT.Get(Rec."Document Type", Rec."Document No.");
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension
                    Clear(SubstituteOrderMgt_LC);
                    SubstituteOrderMgt_LC.CreateSubstOrderFromReturnOrd(SalesHeader_LT, SalesLine_LT, false);
                end;
            }
            action("BET FN Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                ToolTip = 'Matrix Input';
                Image = CalculateLines;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    SalesLineFunctions_LC.BETFNCallSalesLineMatrix(Rec, false, true);
                end;
            }
            action("BET FN Change Return Reason")
            {
                ApplicationArea = All;
                Caption = 'Change Return Reason';
                ToolTip = 'Change Return Reason';
                Image = ReturnShipment;

                trigger OnAction()
                var
                    SalesLine_LT: Record "Sales Line";
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    CurrPage.SetSelectionFilter(SalesLine_LT);
                    if SalesLine_LT.FindSet() then
                        SalesLineFunctions_LC.ChangeReturnReason_FN(SalesLine_LT);
                end;
            }
        }
        addlast("F&unctions")
        {
            action("BET FN Take Picture")
            {
                ApplicationArea = All;
                Caption = 'Take Picture';
                ToolTip = 'Takes a photo via the device''s camera and assigns it to this data record.';
                Image = Camera;

                trigger OnAction()
                begin
                    BETFNTakePicture();
                end;
            }
        }
        addlast("F&unctions")
        {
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

        }
        addlast("&Line")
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
        }
    }

    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        UseCancelEntries: Boolean;
        LotFieldsVisible: Boolean;

    trigger OnOpenPage()
    var
        FashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        UseCancelEntries := BETFNFeatureKeyMgt.IsCancelEntryEnabled();
        LotFieldsVisible := FashionCheckMgt.GetLotVisibility(Page::"Sales Return Order Subform");
    end;
    // local procedure NoOnAfterValidate()
    // var
    //     CommissionMgt_LC: Codeunit "Commission Mgt.";
    // begin
    //     InsertExtendedText(false);
    //     if "Agent No." <> '' then begin
    //         CurrPage.SaveRecord();
    //         Clear(CommissionMgt_LC);
    //         CommissionMgt_LC.CreateSalesCommissionLines(Rec);
    //     end;
    //     if (Type = Type::"Charge (Item)") and ("No." <> xRec."No.") and
    //        (xRec."No." <> '')
    //     then
    //         CurrPage.SaveRecord();
    // end;

    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        SourceRef: RecordRef;

    /// <summary>
    /// BETFNTakePicture.
    /// </summary>
    procedure BETFNTakePicture()
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        SalesLine: Record "Sales Line";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        MyNotification: Notification;
        ExternalDocumentErrorLbl: Label 'No external documents can be created for table %1. Please add the table in the external documents setup.', Comment = '%1';
    begin
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
        if not BETFNFashionDocSrcTabs.Get(Database::"Sales Line") then begin
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension
            MyNotification.Message := StrSubstNo(ExternalDocumentErrorLbl, SalesLine.TableCaption);
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end
        else begin
            SourceRef.GetTable(Rec);
            BETFNFashionDocumentMgt.CreateDocumentFromCamera(SourceRef);
        end;
    end;

    /// <summary>
    /// BETFNGetSelectionFilter.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    procedure BETFNGetSelectionFilter(var SalesLine_PT: Record "Sales Line")
    begin
        Clear(SalesLine_PT);
        CurrPage.SetSelectionFilter(SalesLine_PT);
    end;

    /// <summary>
    /// BETFNFindLastRecord.
    /// </summary>
    procedure BETFNFindLastRecord()
    begin
        CurrPage.SaveRecord();
        if Rec.FindLast() then;
        CurrPage.Update(false);
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt1: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt1.CheckLicense();
    end;
}

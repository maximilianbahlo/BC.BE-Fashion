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
                ToolTip = 'Specifies the EAN Code.';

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
        }

        addafter(Description)
        {
            field("BET FN Lot Code"; Rec."BET FN Lot Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Code.';
                Visible = false;
            }
            field("BET FN Lot Quantity"; Rec."BET FN Lot Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Quantity.';
                Visible = false;
            }
            field("BET FN Lot Quantity Base"; Rec."BET FN Lot Quantity Base")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot Quantity (Base).';
                Visible = false;
            }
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
        }

        addafter("Return Reason Code")
        {
            field("BET FN Return Reason Desc"; Rec."BET FN Return Reason Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Return Reason Description.';
            }
        }

        addafter(Quantity)
        {
            field("BET FN Registered Quantity"; Rec."BET FN Registered Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies how many units were registered for return.';
                BlankZero = true;
                Editable = false;
            }

            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Gross Sales Price (LCY).';
                Editable = false;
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
                    CheckLicence();


                    SalesLine_LT.Reset();
                    BETFNGetSelectionFilter(SalesLine_LT);
                    SalesHeader_LT.Get(Rec."Document Type", Rec."Document No.");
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
                    // [licensing]
                    CheckLicence();

                    SalesLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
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
                    CheckLicence();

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
    }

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
        SourceRef: RecordRef;

    /// <summary>
    /// TakePicture.
    /// </summary>
    [Obsolete('#25904 Pending removal - replaced by procedure BETFNTakePicture', '22.1')]
    procedure TakePicture()
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
        SalesLine: Record "Sales Line";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        MyNotification: Notification;
        ExternalDocumentErrorLbl: Label 'No external documents can be created for table %1. Please add the table in the external documents setup.', Comment = '%1';
    begin
        if not BETFNFashionDocSrcTabs.Get(Database::"Sales Line") then begin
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
        if not BETFNFashionDocSrcTabs.Get(Database::"Sales Line") then begin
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
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

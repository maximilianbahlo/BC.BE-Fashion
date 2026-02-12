/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407883 "BET FN Purch Ret Ord Subp Ext" extends "Purchase Return Order Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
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
            action("BET FN Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                ToolTip = 'Open the purchase line matrix.';
                Image = CalculateLines;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
                begin
                    BETFNPurchLnMatrixMgt.MatrixOpenPrefacing(Rec);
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
                    PurchaseLine: Record "Purchase Line";
                    BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                    BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    PurchaseLine.Reset();
                    CurrPage.SetSelectionFilter(PurchaseLine);

                    BETFNPurchaseLineFunctions.BETFNCancelSelectedLines(PurchaseLine, true);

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
                    PurchaseLine: Record "Purchase Line";
                    BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                    BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    PurchaseLine.Reset();
                    CurrPage.SetSelectionFilter(PurchaseLine);

                    BETFNPurchaseLineFunctions.BETFNCancelSelectedLines(PurchaseLine, false);
                end;
            }

        }
    }

    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        UseCancelEntries: Boolean;


    trigger OnOpenPage()
    begin
        UseCancelEntries := BETFNFeatureKeyMgt.IsCancelEntryEnabled()
    end;
    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

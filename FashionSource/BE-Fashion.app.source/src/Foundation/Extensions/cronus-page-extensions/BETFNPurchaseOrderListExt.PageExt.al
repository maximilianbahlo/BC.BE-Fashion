/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407878 "BET FN Purchase Order List Ext" extends "Purchase Order List"
{
    layout
    {
        modify("No.")
        {
            Style = Attention;
            StyleExpr = NoAttention_G;
        }

        addafter("Vendor Authorization No.")
        {
            field("BET FN Buy-from Vendor Name 2"; Rec."Buy-from Vendor Name 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Buy-from Vendor Name 2.';
            }
            field("BET FN Buy-from Address"; Rec."Buy-from Address")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Buy-from Address.';
            }
            field("BET FN Buy-from Address 2"; Rec."Buy-from Address 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Buy-from Address 2.';
            }
            field("BET FN Buy-from City"; Rec."Buy-from City")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Buy-from City.';
            }
        }

        addafter("Buy-from Post Code")
        {
            field("BET FN Buy-from County"; Rec."Buy-from County")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Buy-from County.';
            }
        }

        addafter("Buy-from Country/Region Code")
        {
            field("BET FN Order Date"; Rec."Order Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Date.';
            }
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
            }
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
            }
            field("BET FN Expected Receipt Date"; Rec."Expected Receipt Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Expected Receipt Date.';
                StyleExpr = ExpRecptDateStyle_G;
            }
        }

        addafter("Ship-to Contact")
        {
            field("BET FN Agency No"; Rec."BET FN Agency No")
            {
                ApplicationArea = All;
            }
            field("BET FN Agency Name"; Rec."BET FN Agency Name")
            {
                ApplicationArea = All;
            }
            field("BET FN Factory No"; Rec."BET FN Factory No")
            {
                ApplicationArea = All;
            }
            field("BET FN Factory Name"; Rec."BET FN Factory Name")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("BET FN Total Quantity Items"; Rec."BET FN Total Quantity Items")
            {
                ApplicationArea = All;
            }
            field("BET FN Total Outstd Qty Items"; Rec."BET FN Total Outstd Qty Items")
            {
                ApplicationArea = All;
            }
        }

        addafter("Job Queue Status")
        {
            field("BET FN Replenishment No"; Rec."BET FN Replenishment No")
            {
                ApplicationArea = All;
            }
            field("BET FN NOS Order"; Rec."BET FN NOS Order")
            {
                ApplicationArea = All;
            }
        }

        #region currency-planning
        addafter("Currency Code")
        {
            field("BET FN Fixed Exchange Rate"; Rec."BET FN Fixed Exchange Rate")
            {
                ApplicationArea = All;
            }
        }
        #endregion currency-planning
    }

    actions
    {
        addafter(PostedPurchaseInvoices)
        {
            action("BET FN PostedPurchaseInvoices_FN")
            {
                ApplicationArea = Suite;
                Caption = 'Invoices';
                Image = Invoice;
                ToolTip = 'View a list of ongoing purchase invoices for the order.';

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    // Fashion LT 17.04.15
                    AvailabilityCalcMgt_LC.ShowPurchInvoicesFromOrder(Rec."No.");
                end;
            }
        }

        modify(PostBatch)
        {
            Enabled = false;
        }

        addlast("P&osting")
        {
            action("BET FN Statistic")
            {
                ApplicationArea = All;
                Caption = 'OTB Statistic';
                ToolTip = 'OTB Statistic';
                Image = CalculatePlan;
                Visible = false;

                trigger OnAction()
                var
                    PurchHead_LT: Record "Purchase Header";
                    BETFNOTBStatistic: Page "BET FN OTB Statistic";
                begin
                    PurchHead_LT.Reset();
                    PurchHead_LT.SetRange("Document Type", Rec."Document Type");
                    PurchHead_LT.SetRange("No.", Rec."No.");
                    if PurchHead_LT.Find('-') then begin
                        BETFNOTBStatistic.SetRecord(PurchHead_LT);
                        BETFNOTBStatistic.RunModal();
                    end;
                end;
            }
        }
        addlast(Category_Category9)
        {
            actionref("BET FN PostedPurchaseInvoices_FN_Promoted"; "BET FN PostedPurchaseInvoices_FN")
            {
            }
        }

        addlast(processing)
        {
            action("BET FN Update Component Lines")
            {
                ApplicationArea = All;
                Caption = 'Update Component Lines';
                ToolTip = 'Updates the component lines of the selected purchase orders.';
                Image = RefreshLines;

                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                    BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
                begin
                    Clear(PurchaseHeader);
                    CurrPage.SetSelectionFilter(PurchaseHeader);
                    BETFNPurchaseComponentMgt.UpdatePurchaseComponentLinesBatch(PurchaseHeader);
                end;
            }
            action("BET FN Cancel Remaining Qty.")
            {
                ApplicationArea = All;
                Caption = 'Cancel Remaining Quantities';
                ToolTip = 'Cancels the remaining quantities of all lines of the selected purchase orders with one cancel reason. Lines that are included in an unposted warehouse receipt are not canceled.';
                Image = CancelLine;

                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                    BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
                    BETFNPurchaseHeaderFuncs: Codeunit "BET FN Purchase Header Funcs";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    CurrPage.SetSelectionFilter(PurchaseHeader);
                    BETFNPurchaseHeaderFuncs.CancelRemainingQtyFromPurchaseOrderList(PurchaseHeader);
                end;
            }
        }
    }
    analysisviews
    {
        addlast
        {
            analysisview("Purchase Orders by Season and Vendor")
            {
                DefinitionFile = '././Analysis/Purchase Orders by Season and Vendor.analysis.json';
                Caption = 'Orders by Season and Vendor';
                ToolTip = 'View orders with open quantities by season and vendor.';
                Visible = true;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        NoAttention_G := Rec.Status = Rec.Status::Open;
        ExpRecptDateStyle_G := PurchaseHeaderFunctions_LC.SetExpRecptDateStyle_FN(Rec);
    end;

    /// <summary>
    /// BETFNGetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure BETFNGetSelectionFilter(): Text
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(PurchaseHeader);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(PurchaseHeader, PurchaseHeader.FieldNo("No.")));
    end;

    var
        NoAttention_G: Boolean;
        ExpRecptDateStyle_G: Text;
}

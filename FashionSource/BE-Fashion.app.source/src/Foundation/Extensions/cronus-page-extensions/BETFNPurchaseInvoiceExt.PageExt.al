/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079391 "BET FN Purchase Invoice Ext" extends "Purchase Invoice"
{
    layout
    {
        modify("Buy-from Vendor No.")
        {
            Importance = Standard;
        }

        modify(DocAmount)
        {
            Editable = Rec.Status = Rec.Status::Open;
            Visible = ShowDocTotalDiff;
        }

        modify(DocAmountVAT)
        {
            Editable = Rec.Status = Rec.Status::Open;
            Visible = ShowDocTotalDiff;
            Importance = Additional;
        }

        addafter("Responsibility Center")
        {
            field("BET FN Freight Charge"; Rec."BET FN Freight Charge")
            {
                ApplicationArea = All;
                Style = Strong;
                StyleExpr = true;
            }
            field("BET FN Freight Charge Code"; Rec."BET FN Freight Charge Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Check Total Document"; Rec."BET FN Check Total Document")
            {
                ApplicationArea = All;
                Caption = 'Invoice Amount incl. VAT (Document)';
                Style = Strong;
                StyleExpr = true;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#42493 Pending removal - Use Check Doc. Total Amounts in Purch. Payables Setup. Will be removed in version 30.0.';
                ObsoleteTag = '28.0';
            }
            field("BET FN Invoice Amount Diff"; Rec."BET FN Invoice Amount Diff")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#42493 Pending removal - Use Check Doc. Total Amounts in Purch. Payables Setup. Will be removed in version 30.0.';
                ObsoleteTag = '28.0';
            }
        }

        addafter(DocAmountVAT)
        {
            field("BET FN Doc. Amount Incl. VAT D"; Rec."BET FN Doc. Amount Incl. VAT D")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = ShowDocTotalDiff;
            }
            field("BET FN Doc. Amount VAT D"; Rec."BET FN Doc. Amount VAT D")
            {
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
                Visible = ShowDocTotalDiff;
            }
        }

        addafter("Job Queue Status")
        {
            field("BET FN Released User"; Rec."BET FN Released User")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Released Date"; Rec."BET FN Released Date")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Released Time"; Rec."BET FN Released Time")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
            }
            field("BET FN Value Date Days"; Rec."BET FN Value Date Days")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
                ObsoleteTag = '28.4';
            }
            field("BET FN Value Date Date"; Rec."BET FN Value Date Date")
            {
                ApplicationArea = All;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
                ObsoleteTag = '28.4';
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
            }
        }

        addfirst(Control88)
        {
            field("BET FN Pay-to Vendor No."; Rec."Pay-to Vendor No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Pay-to Vendor No.';
                Importance = Promoted;
            }
        }

        addafter(ApprovalFactBox)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "No." = field("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("No."),
                              "Colour Code" = field("BET FN Colour");
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "No." = field("No.");
            }
            part("BET FN Approval FactBox"; "Approval FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Table ID" = const(38),
                              "Document Type" = field("Document Type"),
                              "Document No." = field("No.");
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(DocAttach)
        {
            action("BET FN Consignment &Invoice Entries")
            {
                AccessByPermission = tabledata "BET FN Consignment Invoice Ent" = r;
                ApplicationArea = All;
                Caption = 'Consignment Invoice Entries';
                ToolTip = 'Consignment Invoice Entries';
                Image = EntriesList;
                RunObject = page "BET FN Consignment Invoice Ent";
                RunPageLink = "Document Type" = field("Document Type"),
                                  "Document No." = field("No.");
                RunPageView = sorting("Document Type", "Document No.", "Document Line No.", "Line No.");
            }
        }

        addafter(GetRecurringPurchaseLines)
        {
            action("BET FN CalcOverheadRate")
            {
                AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                ApplicationArea = All;
                Caption = 'Calculate Overhead Rate';
                ToolTip = 'Calculate Overhead Rate';
                Image = CalculateCost;

                trigger OnAction()
                var
                    PurchaseComponentMgt_LC: Codeunit "BET FN Purchase Component Mgt";
                begin
                    Clear(PurchaseComponentMgt_LC);
                    PurchaseComponentMgt_LC.UpdatePurchHeaderComponentCost(Rec, false);
                end;
            }
            action("BET FN Get St&d. Vendor Purchase Codes")
            {
                ApplicationArea = All;
                Caption = 'Get Std. Vend. Purchase Codes';
                ToolTip = 'Get Std. Vend. Purchase Codes';
                Ellipsis = true;
                Image = VendorCode;

                trigger OnAction()
                var
                    StdVendPurchCode_LT: Record "Standard Vendor Purchase Code";
                begin
                    StdVendPurchCode_LT.InsertPurchLines(Rec);
                end;
            }
            action("BET FN Get Receipts")
            {
                ApplicationArea = All;
                Caption = 'Get Receipts';
                ToolTip = 'Get Receipts';
                Image = GetOrder;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47492 Pending removal - Will be removed in 30.0 (Use Function GetReceiptLines on Page 55 "Purch. Invoice Subform" instead. Replaced standard.)';
                ObsoleteTag = '28.0';

                trigger OnAction()
                var
                    PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
                begin
#pragma warning disable AL0432
                    PurchaseHeaderFunctions_LC.GetReceiptHeaders_FN(Rec);
#pragma warning restore AL0432
                    CurrPage.Update(false);
                end;
            }
            action("BET FN &Get Receipt Lines")
            {
                ApplicationArea = All;
                Caption = 'Get Receipt Lines';
                ToolTip = 'Get Receipt Lines';
                Ellipsis = true;
                Image = GetLines;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47492 Pending removal - Will be removed in 30.0 (Use Action GetReceiptLines on Page 55 "Purch. Invoice Subform" instead. Replaced standard.)';
                ObsoleteTag = '28.0';

                trigger OnAction()
                begin
                    CurrPage.PurchLines.Page.GetReceipt();
                end;
            }
            action("BET FN Get OUT SLSRPT Entries")
            {
                AccessByPermission = tabledata "BET FN EDI Export Entry" = r;
                ApplicationArea = All;
                Caption = 'Get OUT SLSRPT Entries';
                ToolTip = 'Get OUT SLSRPT Entries';
                Image = GetEntries;

                trigger OnAction()
                var
                    ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
                begin
                    Clear(ConsignmentMgt_LC);
                    ConsignmentMgt_LC.StartCalcSlsrptEntries(Rec);
                end;
            }
        }
        addfirst("&Invoice")
        {
            action("BET FN Extended Statistics")
            {
                Caption = 'Extended Statistics';
                Image = Statistics;
                ApplicationArea = All;
                ToolTip = 'Extended Statistics.';

                trigger OnAction()
                var
                    ExtendedDocumentStatistic_LP: Page "BET FN Ext. Doc. Statistic";
                begin
                    ExtendedDocumentStatistic_LP.SetSourceDoc(Rec);
                    ExtendedDocumentStatistic_LP.Run();
                end;
            }
            action("BET FN Counter Diff.")
            {
                ApplicationArea = All;
                Caption = 'Enter Difference with Counter Document';
                ToolTip = 'Add the outstanding positive document amount difference using the configured counter-document G/L account.';
                Image = Apply;

                trigger OnAction()
                var
                    PurchaseDocDiffMgt: Codeunit "BET FN Purchase Doc. Diff. Mgt";
                begin
                    PurchaseDocDiffMgt.AddCounterDocumentDifference(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
        addlast(Category_Process)
        {
#pragma warning disable AL0432
            actionref("BET FN Get Receipts_Promoted"; "BET FN Get Receipts")
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47492 Pending removal - Will be removed in 30.0 (Use Function GetReceiptLines on Page 55 "Purch. Invoice Subform" instead. Replaced standard.)';
                ObsoleteTag = '28.0';
                Visible = false;
            }
#pragma warning disable AL0432
            actionref("BET FN &Get Receipt Lines_Promoted"; "BET FN &Get Receipt Lines")
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47492 Pending removal - Will be removed in 30.0 (Use Function GetReceiptLines on Page 55 "Purch. Invoice Subform" instead. Replaced standard.)';
                ObsoleteTag = '28.0';
                Visible = false;
            }
            actionref("BET FN Get OUT SLSRPT Entries_Promoted"; "BET FN Get OUT SLSRPT Entries")
            {
            }
            actionref("BET FN Extended Statistics_Promoted"; "BET FN Extended Statistics")
            {
            }
            actionref("BET FN Counter Diff._Promoted"; "BET FN Counter Diff.")
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        ShowDocTotalDiff := BETFNDocTotalCheckMgt.IsDocTotalDiffVisible(Enum::"Purchase Document Type"::Invoice);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
        ShowDocTotalDiff: Boolean;
}

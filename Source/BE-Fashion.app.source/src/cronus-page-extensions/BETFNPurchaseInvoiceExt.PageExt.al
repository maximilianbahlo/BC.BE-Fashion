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

        addafter("Responsibility Center")
        {
            field("BET FN Freight Charge"; Rec."BET FN Freight Charge")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Freight Charge.';
                Style = Strong;
                StyleExpr = true;
            }
            field("BET FN Freight Charge Code"; Rec."BET FN Freight Charge Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Freight Charge Code.';
            }
            field("BET FN Check Total Document"; Rec."BET FN Check Total Document")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the total amount of the invoice including VAT.';
                Caption = 'Invoice Amount incl. VAT (Document)';
                Style = Strong;
                StyleExpr = true;
            }
            field("BET FN Invoice Amount Diff"; Rec."BET FN Invoice Amount Diff")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the difference of the invoice amount.';
                Editable = false;
            }
        }

        addafter("Job Queue Status")
        {
            field("BET FN Released User"; Rec."BET FN Released User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the user that has released the document.';
                Editable = false;
            }
            field("BET FN Released Date"; Rec."BET FN Released Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Release Date.';
                Editable = false;
            }
            field("BET FN Released Time"; Rec."BET FN Released Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Release Time.';
                Editable = false;
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
            field("BET FN Value Date Days"; Rec."BET FN Value Date Days")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Valuta Days.';
            }
            field("BET FN Value Date Date"; Rec."BET FN Value Date Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Valuta Date.';
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addfirst(Control88)
        {
            field("BET FN Pay-to Vendor No."; Rec."Pay-to Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Pay-to Vendor No.';
                Importance = Promoted;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
        }

        addafter(ApprovalFactBox)
        {
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "No." = FIELD("No.");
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
                ApplicationArea = All;
                Caption = 'Consignment Invoice Entries';
                Tooltip = 'Consignment Invoice Entries';
                Image = EntriesList;
                RunObject = Page "BET FN Consignment Invoice Ent";
                RunPageLink = "Document Type" = field("Document Type"),
                                  "Document No." = field("No.");
                RunPageView = sorting("Document Type", "Document No.", "Document Line No.", "Line No.");
            }
        }

        addafter(GetRecurringPurchaseLines)
        {
            action("BET FN CalcOverheadRate")
            {
                ApplicationArea = All;
                Caption = 'Calculate Overhead Rate';
                Tooltip = 'Calculate Overhead Rate';
                Image = CalculateCost;

                trigger OnAction()
                var
                    PurchaseComponentMgt_LC: Codeunit "BET FN Purchase Component Mgt";
                begin

                    // beterna MTH 25.07.18... KBS
                    Clear(PurchaseComponentMgt_LC);
                    PurchaseComponentMgt_LC.UpdatePurchHeaderComponentCost(Rec, false);
                    // ...beterna MTH 25.07.18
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
                Tooltip = 'Get Receipts';
                Image = GetOrder;

                trigger OnAction()
                var
                    PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
                begin
                    PurchaseHeaderFunctions_LC.GetReceiptHeaders_FN(Rec);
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

                trigger OnAction()
                begin
                    CurrPage.PurchLines.Page.GetReceipt();
                end;
            }
            action("BET FN Get OUT SLSRPT Entries")
            {
                ApplicationArea = All;
                Caption = 'Get OUT SLSRPT Entries';
                Tooltip = 'Get OUT SLSRPT Entries';
                Image = GetEntries;

                trigger OnAction()
                var
                    ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
                begin
                    // BEDAV CZ 26.04.16
                    Clear(ConsignmentMgt_LC);
                    ConsignmentMgt_LC.StartCalcSlsrptEntries(Rec);
                end;
            }
        }
        addafter(Statistics)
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
        }
        addlast(Category_Process)
        {
            actionref("BET FN Get Receipts_Promoted"; "BET FN Get Receipts")
            {
            }
            actionref("BET FN &Get Receipt Lines_Promoted"; "BET FN &Get Receipt Lines")
            {
            }
            actionref("BET FN Get OUT SLSRPT Entries_Promoted"; "BET FN Get OUT SLSRPT Entries")
            {
            }
            actionref("BET FN Extended Statistics_Promoted"; "BET FN Extended Statistics")
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
}

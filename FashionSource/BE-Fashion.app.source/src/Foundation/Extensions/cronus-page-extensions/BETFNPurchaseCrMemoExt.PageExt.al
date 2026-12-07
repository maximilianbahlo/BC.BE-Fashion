/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407872 "BET FN Purchase Cr Memo Ext" extends "Purchase Credit Memo"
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

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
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

        addafter(Application)
        {
            group("BET FN Item")
            {
                Caption = 'Item';
                field("BET FN ScanField"; Barcode_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scanfield.';
                    Caption = 'Scan';

                    trigger OnValidate()
                    var
                        PurchLine_LT: Record "Purchase Line";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                    begin
                        Clear(PurchLine_LT);
                        Rec.Modify(true);
                        BarcodeScanMgt_LC.InsertPurchLineFromScanfield(Barcode_G, Rec, Cancel_G, '');

                        Clear(Barcode_G);
                        Cancel_G := false;

                        CurrPage.Update(false);
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the scanned item will be cancelled.';
                    Caption = 'Cancel';
                }
            }
        }

        addfirst(factboxes)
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
        }
    }

    actions
    {
        addafter(ApplyEntries)
        {
            action("BET FN Get Return Shipments")
            {
                ApplicationArea = All;
                Caption = 'Get Return Shipments';
                ToolTip = 'Get Return Shipments';
                Image = GetOrder;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#51015 Pending removal - Will be removed in 32.0 (Use Function GetReceiptLines on Page 98 "Purch. Cr. Memo Subform" instead. Replaced standard.)';
                ObsoleteTag = '30.0';


                trigger OnAction()
                var
                    PurchaseCreditMemoFunctions_LC: Codeunit "BET FN Purchase Cr Memo Funcs";
                begin
#pragma warning disable AL0432
                    PurchaseCreditMemoFunctions_LC.GetReturnShipmentHeaders(Rec);
#pragma warning restore AL0432
                    CurrPage.Update(false);
                end;
            }
            action("BET FN Get OUT SLSRPT Entries")
            {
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
        addfirst("&Credit Memo")
        {
            action("BET FN Extended Statistics")
            {
                Caption = 'Extended Statistics';
                Image = Statistics;
                ToolTip = 'Extended Statistics.';
                ApplicationArea = All;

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
#pragma warning disable AL0432
            actionref("BET FN Get Return Shipments_Promoted"; "BET FN Get Return Shipments")
#pragma warning restore AL0432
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

    trigger OnAfterGetRecord()
    begin
        if Rec."No." <> xRec."No." then
            Cancel_G := false;
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        ShowDocTotalDiff := BETFNDocTotalCheckMgt.IsDocTotalDiffVisible(Enum::"Purchase Document Type"::"Credit Memo");
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Cancel_G: Boolean;
        UseAssignedColours: Boolean;
        ShowDocTotalDiff: Boolean;
        Barcode_G: Code[20];
}

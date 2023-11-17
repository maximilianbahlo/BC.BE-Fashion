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

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Description.';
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

                trigger OnAction()
                var
                    PurchaseCreditMemoFunctions_LC: Codeunit "BET FN Purchase Cr Memo Funcs";
                begin
                    // Fashion BEDAV USC 28.01.15...
                    PurchaseCreditMemoFunctions_LC.GetReturnShipmentHeaders(Rec);
                    CurrPage.Update(false);
                    // ...Fashion BEDAV USC 28.01.15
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
                    // Fashion BEDAV CZ 26.04.16...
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
            actionref("BET FN Get Return Shipments_Promoted"; "BET FN Get Return Shipments")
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
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Cancel_G: Boolean;
        UseAssignedColours: Boolean;
        Barcode_G: Code[20];
}

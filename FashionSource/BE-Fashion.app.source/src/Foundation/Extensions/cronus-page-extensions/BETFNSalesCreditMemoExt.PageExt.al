/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407894 "BET FN Sales Credit Memo Ext" extends "Sales Credit Memo"
{
    layout
    {
        modify("Sell-to Customer Name")
        {
            trigger OnAssistEdit()
            var
                CustomerSearch_LP: Page "BET FN Cust Search";
            begin
                CustomerSearch_LP.LookupMode(true);
                if CustomerSearch_LP.RunModal() = Action::LookupOK then
                    Rec.Validate("Sell-to Customer No.", CustomerSearch_LP.GetSelectedCustomerNo());
                CurrPage.Update(true);
            end;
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

        addafter("Foreign Trade")
        {
            group("BET FN Item")
            {
                Caption = 'Item';
                field("BET FN ScanField"; Barcode_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scanfield.';
                    Caption = 'Scannen';

                    trigger OnValidate()
                    var
                        SalesLine_LT: Record "Sales Line";
                        TempSalesScanBuffer: Record "BET FN Scan Document Buffer";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                        LookupBarcode: Code[50];
                    begin
                        Rec.Modify(true);
                        LookupBarcode := Barcode_G;
                        TempSalesScanBuffer := TempSalesScanBufferG;
                        TempSalesScanBuffer."Scan Input" := LookupBarcode;
                        TempSalesScanBuffer.Barcode := CopyStr(LookupBarcode, 1, MaxStrLen(TempSalesScanBuffer.Barcode));
                        TempSalesScanBuffer.Cancel := Cancel_G;
                        Clear(TempSalesScanBuffer."Return Reason Code");
                        TempSalesScanBuffer."Open Matrix" := false;

                        BarcodeScanMgt_LC.ProcessSalesScan(Rec, TempSalesScanBuffer, SalesLine_LT);
                        SalesHeaderFunctions_LC.GetLastScanInformation(Rec, LookupBarcode, TempSalesScanBuffer);
                        TempSalesScanBufferG := TempSalesScanBuffer;

                        Clear(Barcode_G);
                        Cancel_G := false;

                        CurrPage.Update(false);
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item will be cancelled.';
                    Caption = 'Cancel';
                }
                group("BET FN Information")
                {
                    Caption = 'Information';
                    Editable = false;
                    field("BET FN LastScanItemNo"; TempSalesScanBufferG."Last Item No.")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("BET FN LastScanItemDescription"; TempSalesScanBufferG."Last Item Description")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the item description of the scanned item.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("BET FN LastScanColour"; TempSalesScanBufferG."Last Colour" + '  ' + TempSalesScanBufferG."Last Colour Text")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the colour of the scanned item.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("BET FN LastScanSize"; TempSalesScanBufferG."Last Size")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the size of the scanned item.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field("BET FN LastEAN"; TempSalesScanBufferG."Last Barcode")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the EAN of the scanned item.';
                        Caption = 'EAN';
                        Editable = false;
                    }
                    field("BET FN QtyScannedLastSKU"; TempSalesScanBufferG."Last Variant Quantity")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the quantity of the scanned item.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("BET FN QtyTotalScanned"; TempSalesScanBufferG."Total Quantity")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the total scanned quantity.';
                        BlankZero = true;
                        Caption = 'Total Qty. scanned';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
            }
        }
    }

    actions
    {
        addfirst("&Credit Memo")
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
            actionref("BET FN Extended Statistics_Promoted"; "BET FN Extended Statistics")
            {
            }
        }
    }

    // trigger OnAfterGetRecord()
    // begin
    //     SetControlAppearance;
    //     if "No." <> xRec."No." then
    //         Cancel_G := false;
    //     WorkDescription := GetWorkDescription;
    // end;

    trigger OnAfterGetCurrRecord()
    begin
        if ScanDocumentId <> Rec.RecordId() then begin
            Clear(TempSalesScanBufferG);
            ScanDocumentId := Rec.RecordId();
        end;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Clear(TempSalesScanBufferG);
        ScanDocumentId := Rec.RecordId();
    end;

    var
        TempSalesScanBufferG: Record "BET FN Scan Document Buffer";

    var
        ScanDocumentId: RecordId;
        Cancel_G: Boolean;
        Barcode_G: Code[50];
}

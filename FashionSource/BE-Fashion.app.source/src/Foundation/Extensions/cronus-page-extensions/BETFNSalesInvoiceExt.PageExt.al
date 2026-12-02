/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407897 "BET FN Sales Invoice Ext" extends "Sales Invoice"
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
        addafter(Status)
        {
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
                Editable = true;
            }
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
                Editable = true;
            }
        }
        addfirst("Sell-to")
        {
            field("BET FN Customer Comment"; Rec."BET FN Customer Comment")
            {
                ApplicationArea = All;
                Editable = false;
            }

        }

        addafter("Work Description")
        {
            group("BET FN Freight Costs")
            {
                Caption = 'Freight Costs';
                field("BET FN Need Freight Cost Check"; Rec."BET FN Need Freight Cost Check")
                {
                    ApplicationArea = All;
                }
                field("BET FN Freight Cost Checked"; Rec."BET FN Freight Cost Checked")
                {
                    ApplicationArea = All;
                }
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

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Foreign Trade")
        {
            group("BET FN BeFashion")
            {
                Caption = 'BE-terna Fashion';
                field("BET FN Agent No"; Rec."BET FN Agent No")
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
                        SalesLine_LT: Record "Sales Line";
                        TempSalesScanBuffer: Record "BET FN Scan Document Buffer";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                    begin
                        Rec.Modify(true);
                        TempSalesScanBuffer := TempSalesScanBufferG;
                        TempSalesScanBuffer."Scan Input" := Barcode_G;
                        TempSalesScanBuffer.Barcode := CopyStr(Barcode_G, 1, MaxStrLen(TempSalesScanBuffer.Barcode));
                        TempSalesScanBuffer.Cancel := Cancel_G;
                        Clear(TempSalesScanBuffer."Return Reason Code");
                        TempSalesScanBuffer."Open Matrix" := false;

                        BarcodeScanMgt_LC.ProcessSalesScan(Rec, TempSalesScanBuffer, SalesLine_LT);
                        SalesHeaderFunctions_LC.GetLastScanInformation(Rec, TempSalesScanBuffer.Barcode, TempSalesScanBuffer);
                        TempSalesScanBufferG := TempSalesScanBuffer;

                        Clear(Barcode_G);
                        Cancel_G := false;
                        UpdateScannedLinePosition(SalesLine_LT);
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the scanned item will be cancelled.';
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
                    field("BET FN QtyTotalScanned_G"; TempSalesScanBufferG."Total Quantity")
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
        addafter(GetRecurringSalesLines)
        {
            action("BET FN Get Sales Shipments")
            {
                ApplicationArea = All;
                Caption = 'Get Sales Shipments';
                ToolTip = 'Get Sales Shipments';
                Image = GetSourceDoc;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47492 Pending removal - Will be removed in 30.0 (Use Action GetShipmentLines on Page 47 "Sales Invoice Subform" instead. Replaced standard.)';
                ObsoleteTag = '28.0';

                trigger OnAction()
                var
                    SalesGetShipmentFunctions_LC: Codeunit "BET FN Sales Get Shpt Funcs";
                begin
                    CurrPage.SaveRecord();
#pragma warning disable AL0432
                    SalesGetShipmentFunctions_LC.GetShipmentsByHeaders_FN(Rec);
#pragma warning restore AL0432
                    CurrPage.Update(false);
                end;
            }
        }
        addfirst("&Invoice")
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
            actionref("BET FN Get Sales Shipments_Promoted"; "BET FN Get Sales Shipments")
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47492 Pending removal - Will be removed in 30.0 (Use Function GetShipmentLines on Page 47 "Sales Invoice Subform" instead. Replaced standard.)';
                ObsoleteTag = '28.0';
                Visible = false;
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

    local procedure UpdateScannedLinePosition(SalesLine: Record "Sales Line")
    var
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        CurrPage.Update(false);
        if BETFNSalesHeaderFunctions.GetScannedSalesLineToFocus(Rec, SalesLine) then
            CurrPage.SalesLines.Page.BETFNShowScannedLine(SalesLine)
        else
            CurrPage.SalesLines.Page.BETFNFindLastRecord();
    end;
}

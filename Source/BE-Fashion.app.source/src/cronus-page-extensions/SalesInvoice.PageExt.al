pageextension 5407897 "Sales Invoice Ext" extends "Sales Invoice"
{
    layout
    {
        modify("Sell-to Customer Name")
        {
            trigger OnAssistEdit()
            var
                CustomerSearch_LP: Page "Customer Search";
            begin
                CustomerSearch_LP.LookupMode(true);
                if CustomerSearch_LP.RunModal() = Action::LookupOK then
                    Validate("Sell-to Customer No.", CustomerSearch_LP.GetSelectedCustomerNo());
                CurrPage.Update(true);
            end;
        }

        addfirst("Sell-to")
        {
            field("Cust. Comment"; "Cust. Comment")
            {
                Editable = false;
            }
        }

        addafter("Work Description")
        {
            group("Freight Costs")
            {
                Caption = 'Freight Costs';
                field("Need Freight Cost Check"; "Need Freight Cost Check")
                {
                }
                field("Freight Cost Checked"; "Freight Cost Checked")
                {
                }
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
        }

        addafter("Foreign Trade")
        {
            group(Fashion)
            {
                Caption = 'Fashion';
                field("Agent No."; "Agent No.")
                {
                }
                field("Valuta Days"; "Valuta Days")
                {
                }
                field("Valuta Date"; "Valuta Date")
                {
                }
            }
            group(Item)
            {
                Caption = 'Item';
                field(ScanField; Barcode_G)
                {
                    Caption = 'Scan';

                    trigger OnValidate()
                    var
                        SalesLine_LT: Record "Sales Line";
                        BarcodeScanMgt_LC: Codeunit "Barcode Scan Mgt.";
                        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                        Barcode_L: Code[20];
                    begin
                        Clear(SalesLine_LT);

                        Modify(true);
                        Barcode_L := Barcode_G;

                        BarcodeScanMgt_LC.InsertSalesLineFromScanfield(Barcode_G, Rec, Cancel_G, '');

                        SalesHeaderFunctions_LC.GetLastScanInformation_FN(Rec, Barcode_L,
                                                  LastScanItemNo_G,
                                                  LastScanItemDescription_G,
                                                  LastScanSize_G,
                                                  LastScanColour_G,
                                                  LastScanColourText_G,
                                                  LastEAN_G,
                                                  QtyScannedLastSKU_G,
                                                  QtyTotalScanned_G);


                        Clear(Barcode_G);
                        Cancel_G := false;

                        CurrPage.Update(false);
                        CurrPage.SalesLines.Page.FindLastRecord_FN();
                    end;
                }
                field(Cancel_G; Cancel_G)
                {
                    Caption = 'Cancel';
                }
                group(Information)
                {
                    Caption = 'Information';
                    Editable = false;
                    field(LastScanItemNo_G; LastScanItemNo_G)
                    {
                        Caption = 'Itemno.';
                        Editable = false;
                    }
                    field(LastScanItemDescription_G; LastScanItemDescription_G)
                    {
                        Caption = 'Itemdescription';
                        Editable = false;
                    }
                    field("LastScanColour_G + '  ' + LastScanColourText_G"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field(LastScanSize_G; LastScanSize_G)
                    {
                        Caption = 'Size';
                        Editable = false;
                    }
                    field(LastEAN_G; LastEAN_G)
                    {
                        Caption = 'EAN';
                        Editable = false;
                    }
                    field(QtyScannedLastSKU_G; QtyScannedLastSKU_G)
                    {
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(QtyTotalScanned_G; QtyTotalScanned_G)
                    {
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
            action("Get Sales Shipments")
            {
                Caption = 'Get Sales Shipments';
                Image = GetSourceDoc;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Liste der Verkaufslieferungen öffnen und in den Beleg übernehmen.';

                trigger OnAction()
                var
                    SalesGetShipmentFunctions_LC: Codeunit "Sales-Get Shipment Functions";
                begin
                    CurrPage.SaveRecord();
                    SalesGetShipmentFunctions_LC.GetShipmentsByHeaders_FN(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if "No." <> xRec."No." then
            Cancel_G := false;
    end;

    var
        Barcode_G: Code[20];
        LastScanItemNo_G: Code[20];
        LastScanItemDescription_G: Text[50];
        LastScanSize_G: Code[10];
        LastScanColour_G: Code[35];
        LastScanColourText_G: Text[50];
        LastEAN_G: Code[20];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        Cancel_G: Boolean;
}

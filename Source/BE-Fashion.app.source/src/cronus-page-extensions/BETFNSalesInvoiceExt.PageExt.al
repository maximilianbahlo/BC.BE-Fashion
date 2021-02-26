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
                CustomerSearch_LP: Page "BET FN Customer Search";
            begin
                CustomerSearch_LP.LookupMode(true);
                if CustomerSearch_LP.RunModal() = Action::LookupOK then
                    Rec.Validate("Sell-to Customer No.", CustomerSearch_LP.GetSelectedCustomerNo());
                CurrPage.Update(true);
            end;
        }

        addfirst("Sell-to")
        {
            field("Cust. Comment"; Rec."BET FN Customer Comment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Comment.';
                Editable = false;
            }
        }

        addafter("Work Description")
        {
            group("Freight Costs")
            {
                Caption = 'Freight Costs';
                field("Need Freight Cost Check"; Rec."BET FN Need Freight Cost Check")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the freight costs need to be checked.';
                }
                field("Freight Cost Checked"; Rec."BET FN Freight Cost Checked")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the freight costs were checked.';
                }
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addafter("Foreign Trade")
        {
            group(Fashion)
            {
                Caption = 'Fashion';
                field("Agent No."; Rec."BET FN Agent No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Valuta Days"; Rec."BET FN Value Date Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("Valuta Date"; Rec."BET FN Value Date Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                }
            }
            group(Item)
            {
                Caption = 'Item';
                field(ScanField; Barcode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scanfield.';
                    Caption = 'Scan';

                    trigger OnValidate()
                    var
                        SalesLine_LT: Record "Sales Line";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                        Barcode_L: Code[20];
                    begin
                        Clear(SalesLine_LT);

                        Rec.Modify(true);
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the scanned item will be cancelled.';
                    Caption = 'Cancel';
                }
                group(Information)
                {
                    Caption = 'Information';
                    Editable = false;
                    field(LastScanItemNo_G; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field(LastScanItemDescription_G; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the item description of the scanned item.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("LastScanColour_G + '  ' + LastScanColourText_G"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the colour of the scanned item.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field(LastScanSize_G; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the size of the scanned item.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field(LastEAN_G; LastEAN_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the EAN of the scanned item.';
                        Caption = 'EAN';
                        Editable = false;
                    }
                    field(QtyScannedLastSKU_G; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of the scanned item.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(QtyTotalScanned_G; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the total scanned quantity.';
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
                Tooltip = 'Get Sales Shipments';
                Image = GetSourceDoc;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SalesGetShipmentFunctions_LC: Codeunit "BET FN Sales Get Shpt Funcs";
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
        if Rec."No." <> xRec."No." then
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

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
        addafter(Status)
        {
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Type.';
                Editable = true;
            }
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Season.';
                Editable = true;
            }
        }
        addfirst("Sell-to")
        {
            field("BET FN Customer Comment"; Rec."BET FN Customer Comment")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Customer Comment.';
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
                    ToolTip = 'Specifies if the freight costs need to be checked.';
                }
                field("BET FN Freight Cost Checked"; Rec."BET FN Freight Cost Checked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the freight costs were checked.';
                }
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Description.';
            }

        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Description.';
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
                    ToolTip = 'Specifies the Agent No.';
                }
                field("BET FN Value Date Days"; Rec."BET FN Value Date Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Valuta Days.';
                }
                field("BET FN Value Date Date"; Rec."BET FN Value Date Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Valuta Date.';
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
                        CurrPage.SalesLines.Page.BETFNFindLastRecord();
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
                    field("BET FN LastScanItemNo"; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("BET FN LastScanItemDescription"; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the item description of the scanned item.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("BET FN LastScanColour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the colour of the scanned item.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("BET FN LastScanSize"; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the size of the scanned item.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field("BET FN LastEAN"; LastEAN_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the EAN of the scanned item.';
                        Caption = 'EAN';
                        Editable = false;
                    }
                    field("BET FN QtyScannedLastSKU"; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the quantity of the scanned item.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("BET FN QtyTotalScanned_G"; QtyTotalScanned_G)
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
            actionref("BET FN Get Sales Shipments_Promoted"; "BET FN Get Sales Shipments")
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

    var
        Cancel_G: Boolean;
        LastScanSize_G: Code[10];
        Barcode_G: Code[20];
        LastEAN_G: Code[20];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[50];
}

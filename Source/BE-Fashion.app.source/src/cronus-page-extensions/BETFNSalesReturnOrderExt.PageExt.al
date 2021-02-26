/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079207 "BET FN Sales Return Order Ext" extends "Sales Return Order"
{
    layout
    {
        addafter(Status)
        {
            group("Fast Entry")
            {
                Caption = 'Fast Entry';
                field(FastEntry; ItemNo2_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Caption = 'Item No.  (alt. Nr.2)  Fast entry';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            ItemNo2_G := Item_LT."No. 2";

                        Rec.Modify(true);
                        SalesHeaderFunctions_LC.InsertSalesLineFromItemNo2_FN(ItemNo2_G, Rec, true);
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;

                    trigger OnValidate()
                    var
                        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
                    begin
                        Rec.Modify(true);
                        SalesHeaderFunctions_LC.InsertSalesLineFromItemNo2_FN(ItemNo2_G, Rec, true);
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        addafter("Shipment Date")
        {
            field("Last Tracking ID"; Rec."BET FN Last Tracking ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Last Tracking ID.';
                Editable = false;
            }
        }

        modify("Package Tracking No.")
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

        addafter("Foreign Trade")
        {
            group(Item)
            {
                Caption = 'Item';
                field(ScanField; Barcode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scanfield.';
                    Caption = 'Scannfeld';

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

                        BarcodeScanMgt_LC.InsertSalesLineFromScanfield(Barcode_G, Rec, Cancel_G, ReturnReason_G);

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
                field(ReturnReason_G; ReturnReason_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Reason.';
                    Caption = 'Returnreason';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ReturnReason_LT: Record "Return Reason";
                    begin
                        ReturnReason_G := '';
                        ReturnReasonText_G := '';
                        ReturnReason_LT.Reset();
                        if Page.RunModal(0, ReturnReason_LT) = Action::LookupOK then begin
                            ReturnReason_G := ReturnReason_LT.Code;
                            ReturnReasonText_G := ReturnReason_LT.Description;
                        end;
                    end;

                    trigger OnValidate()
                    var
                        ReturnReason_LT: Record "Return Reason";
                    begin
                        ReturnReasonText_G := '';
                        if ReturnReason_G <> '' then begin
                            ReturnReason_LT.Get(ReturnReason_G);
                            ReturnReasonText_G := ReturnReason_LT.Description;
                        end;
                    end;
                }
                field(ReturnReasonText_G; ReturnReasonText_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Reason Description.';
                    Caption = 'Return Reason Description';
                    Editable = false;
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

        addfirst(factboxes)
        {
            part(Control5079217; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = false;
            }
            part(Control5079218; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = true;
            }
        }
    }

    actions
    {
        modify("Cred&it Memos")
        {
            Visible = false;
        }

        addafter("Cred&it Memos")
        {
            action("BET FN Cred&it Memos")
            {
                ApplicationArea = All;
                Caption = 'Cred&it Memos';
                Tooltip = 'Cred&it Memos';
                Image = CreditMemo;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    Clear(AvailabilityCalcMgt_LC);
                    AvailabilityCalcMgt_LC.ShowSalesCrMemoFromReturnOrder(Rec."No.");
                end;
            }
        }

        addafter("F&unctions")
        {
            group(Print)
            {
                Caption = 'Print';
                action("BET FN Create Shipping Label")
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                    begin
                        SalMgt_LC.CreateShipment_SalesHeader(Rec, true);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."No." <> xRec."No." then begin
            ReturnReason_G := '';
            ReturnReasonText_G := '';
            Cancel_G := false;
        end;
    end;

    var
        Barcode_G: Code[20];
        ReturnReason_G: Code[10];
        LastScanItemNo_G: Code[20];
        LastScanItemDescription_G: Text[50];
        LastScanSize_G: Code[10];
        LastScanColour_G: Code[35];
        LastScanColourText_G: Text[50];
        LastEAN_G: Code[20];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        Cancel_G: Boolean;
        ReturnReasonText_G: Text[80];
        ItemNo2_G: Code[20];
}

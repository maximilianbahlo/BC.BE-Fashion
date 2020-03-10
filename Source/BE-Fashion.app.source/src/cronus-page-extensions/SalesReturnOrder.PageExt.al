pageextension 5079207 "Sales Return Order Ext" extends "Sales Return Order"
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
                    Caption = 'Item No.  (alt. Nr.2)  Fast entry';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            ItemNo2_G := Item_LT."No. 2";

                        Modify(true);
                        SalesHeaderFunctions_LC.InsertSalesLineFromItemNo2_FN(ItemNo2_G, Rec, true);
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;

                    trigger OnValidate()
                    var
                        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
                    begin
                        Modify(true);
                        SalesHeaderFunctions_LC.InsertSalesLineFromItemNo2_FN(ItemNo2_G, Rec, true);
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        addafter("Shipment Date")
        {
            field("Last Tracking ID"; "Last Tracking ID")
            {
                Editable = false;
            }
        }

        modify("Package Tracking No.")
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

        addafter("Foreign Trade")
        {
            group(Item)
            {
                Caption = 'Item';
                field(ScanField; Barcode_G)
                {
                    Caption = 'Scannfeld';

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
                    Caption = 'Cancel';
                }
                field(ReturnReason_G; ReturnReason_G)
                {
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
                    Editable = false;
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

        addfirst(factboxes)
        {
            part(Control5079217; "Item Picture Part")
            {
                Provider = SalesLines;
                SubPageLink = "No." = FIELD("No.");
                Visible = false;
            }
            part(Control5079218; "Item Replenishment FactBox")
            {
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
            action(Action5079221)
            {
                Caption = 'Cred&it Memos';
                Image = CreditMemo;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
                begin
                    Clear(AvailabilityCalcMgt_LC);
                    AvailabilityCalcMgt_LC.ShowSalesCrMemoFromReturnOrder("No.");
                end;
            }
        }

        addafter("F&unctions")
        {
            group(Print)
            {
                Caption = 'Print';
                action("Create Shipping Label")
                {
                    Caption = 'Create Shipping Label';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
                    begin
                        SalMgt_LC.CreateShipment_SalesHeader(Rec, true);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if "No." <> xRec."No." then begin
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

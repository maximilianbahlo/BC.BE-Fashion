pageextension 5079218 "Transfer Order Ext" extends "Transfer Order"
{
    layout
    {
        addafter("In-Transit Code")
        {
            field("Return Reason Code"; "Return Reason Code")
            {
            }
        }

        addafter(Status)
        {
            field("Source Type"; "Source Type")
            {
                Editable = false;
            }
            field("Source No."; "Source No.")
            {
                Editable = false;
            }
            group("Fast Entry")
            {
                Caption = 'Fast Entry';
                field(FastEntry; ItemNo2_G)
                {
                    Caption = 'Item No.  (alt. Nr.2)  Fast entry';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Item_LT: Record Item;
                        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
                    begin
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then
                            ItemNo2_G := Item_LT."No. 2";

                        Modify(true);
                        TransferHeaderFunctions_LC.InsertTransferLineFromItemNo2_FN(ItemNo2_G, Rec, true);
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;

                    trigger OnValidate()
                    var
                        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
                    begin
                        Modify(true);
                        TransferHeaderFunctions_LC.InsertTransferLineFromItemNo2_FN(ItemNo2_G, Rec, true);
                        Clear(ItemNo2_G);
                        CurrPage.Update(false);
                    end;
                }
            }
        }

        addafter("Foreign Trade")
        {
            group(Item)
            {
                Caption = 'Item';
                field(ScanField; Barcode_G)
                {
                    Caption = 'Scan';

                    trigger OnValidate()
                    var
                        TransferLine_LT: Record "Transfer Line";
                        BarcodeScanMgt_LC: Codeunit "Barcode Scan Mgt.";
                        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
                        Barcode_L: Code[20];
                    begin
                        if Barcode_G = '' then
                            exit;
                        Clear(TransferLine_LT);

                        Modify(true);
                        Barcode_L := Barcode_G;

                        BarcodeScanMgt_LC.InsertTransLineFromScanfield(Barcode_G, Rec, Cancel_G);

                        TransferHeaderFunctions_LC.GetLastScannInformation_FN(Rec, Barcode_L,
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
                        CurrPage.TransferLines.Page.FindLastRecord_FN();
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
                        Caption = 'Barcode';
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
                Provider = TransferLines;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Control5079218; "Item Replenishment FactBox")
            {
                Provider = TransferLines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
        }
    }

    actions
    {
        addafter("Get Bin Content")
        {
            action("Copy Document")
            {
                Caption = 'Copy Document';
                Image = Copy;
                Promoted = true;

                trigger OnAction()
                var
                    CopyTransferDocument_LR: Report "Copy Document Transfer";
                begin
                    Clear(CopyTransferDocument_LR);

                    CopyTransferDocument_LR.SetTransferHeader(Rec);
                    CopyTransferDocument_LR.RunModal();
                end;
            }
            action("Get completly Inventory")
            {
                Caption = 'Get completly Inventory';
                Image = Info;

                trigger OnAction()
                var
                    TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
                begin
                    TransferHeaderFunctions_LC.GetCompletlyInventory_FN(Rec, true);
                end;
            }
            action("Get completly Availaible Quantities")
            {
                Caption = 'Get completly Availaible Quantities';
                Image = Info;

                trigger OnAction()
                var
                    TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
                begin
                    TransferHeaderFunctions_LC.GetAvailableQuantityWithItemFilter_FN(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetRange("No.");
        if "No." <> xRec."No." then
            Cancel_G := false;
    end;

    var
        Barcode_G: Code[20];
        Cancel_G: Boolean;
        LastScanItemNo_G: Code[20];
        LastScanItemDescription_G: Text[50];
        LastScanSize_G: Code[10];
        LastScanColour_G: Code[35];
        LastScanColourText_G: Text[50];
        LastEAN_G: Code[20];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        ItemNo2_G: Code[20];
}

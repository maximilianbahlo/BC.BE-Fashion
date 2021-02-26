/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407723 "BET FN Physical Invt Rcdg Ext" extends "Phys. Inventory Recording"
{
    layout
    {
        modify("Order No.")
        {
            QuickEntry = false;
        }

        modify("Recording No.")
        {
            QuickEntry = false;
        }

        modify(Description)
        {
            QuickEntry = false;
        }

        modify("Location Code")
        {
            QuickEntry = false;
        }

        modify("Person Responsible")
        {
            QuickEntry = false;
        }

        modify(Status)
        {
            QuickEntry = false;
        }

        modify("Person Recorded")
        {
            QuickEntry = false;
        }

        modify("Date Recorded")
        {
            QuickEntry = false;
        }

        modify("Time Recorded")
        {
            QuickEntry = false;
        }

        modify("Allow Recording Without Order")
        {
            QuickEntry = false;
        }

        addlast(General)
        {
            field("Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Type.';
                Editable = false;
                QuickEntry = false;
                Visible = false;
            }
            field("Source No."; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source No.';
                Editable = false;
                QuickEntry = false;
            }
            field("Inventory Zone"; Rec."BET FN Inventory Zone")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Inventory Zone.';
                QuickEntry = false;
            }
            field("MDE Recording Completed"; Rec."BET FN MDE Recording Completed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the MDE Recording is completed.';
                Editable = false;
                QuickEntry = false;
            }
            field("User Recorded"; Rec."BET FN User Recorded")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the User.';
                Editable = false;
                Importance = Additional;
                QuickEntry = false;
            }
            field(IsCancelRecording; Rec."BET FN Is Cancel Recording")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Recording is used for Canceling.';
                Editable = false;
                QuickEntry = false;
            }
            field("Cancelled by Recording No."; Rec."BET FN Canceled By Rcdg No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Recording No. that has cancelled the document.';
                Editable = false;
                QuickEntry = false;
            }
        }

        addafter(General)
        {
            group("Item Scan")
            {
                Caption = 'Item Scan';
                field(ScannField; Barcode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scanfield.';
                    Caption = 'Scanfield';

                    trigger OnValidate()
                    var
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        PhysInvtRecordHeaderFunc_LC: Codeunit "BET FN Phys Invt Rec Hdr Func";
                        Barcode_L: Code[20];
                    begin
                        Clear(LastScanItemNo_G);
                        Clear(LastScanItemDescription_G);
                        Clear(LastScanSize_G);
                        Clear(LastScanColour_G);
                        Clear(LastScanColourText_G);
                        Clear(LastEAN_G);

                        //EAN_LT.Get(Barcode_G);  //beterna DAN 07.11.17

                        Rec.Modify(true);

                        Barcode_L := Barcode_G;// Fashion beterna SFI 06.07.18
                        BarcodeScanMgt_LC.InsertEANFromBarcodeToINVRecording(Barcode_G, Rec, Cancel_G, '', Factor_G);
                        Barcode_G := Barcode_L;// Fashion beterna SFI 06.07.18
                        PhysInvtRecordHeaderFunc_LC.GetLastScannInformation_FN(Rec, Barcode_G,  //beterna CLI 01.08.19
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

                        Rec.Modify();
                        CurrPage.Update(false);
                    end;
                }
                field(Cancel_G; Cancel_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item should be canceled.';
                    Caption = 'Cancel';
                    QuickEntry = false;
                }
                field(Factor_G; Factor_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scan Factor.';
                    Caption = 'Scan Factor';
                    Enabled = EnabledScanFactor_G;
                    QuickEntry = false;
                }
                group(Information)
                {
                    Caption = 'Information';
                    field(LastScanItemNo_G; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field(LastScanItemDescription_G; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Description.';
                        Caption = 'Item Description';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field("LastScanColour_G + '  ' + LastScanColourText_G"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour.';
                        Caption = 'Colour';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field(LastScanSize_G; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size.';
                        Caption = 'Size';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field(LastEAN_G; LastEAN_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Barcode.';
                        Caption = 'Barcode';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field(QtyScannedLastSKU_G; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quantity.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        QuickEntry = false;
                    }
                    field(QtyTotalScanned_G; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the total scanned Quantity.';
                        BlankZero = true;
                        Caption = 'Total Qty. scanned';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        QuickEntry = false;
                    }
                }
            }
        }

        addfirst(factboxes)
        {
            part(Control5079207; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = Lines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control5079206; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = Lines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
        }
    }

    actions
    {
        addafter("E&xport Recording Lines")
        {
            action("BET FN I&mport Recording Lines_FN")
            {
                ApplicationArea = Warehouse;
                Caption = 'I&mport Recording Lines';
                Ellipsis = true;
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Import a list of counted inventory items from a file.';

                trigger OnAction()
                var
                    // PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
                    PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
                    // ImportPhysInvtRecording: XMLport "Import Phys. Invt. Recording";
                    PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
                begin
                    PhysInventoryOrderHeader_LT.Get(Rec."Order No.");
                    PhysInventoryMgt_LC.ImportPhysInventoryFile('', false, false, false, false, PhysInventoryOrderHeader_LT, Rec);
                    exit;

                    // PhysInvtRecordHeader.Copy(Rec);

                    // ImportPhysInvtRecording.Set(PhysInvtRecordHeader);
                    // ImportPhysInvtRecording.Run();
                    // Clear(ImportPhysInvtRecording);
                end;
            }
            action("Beleg prüfen")
            {
                ApplicationArea = All;
                Caption = 'Check Document';
                Tooltip = 'Check Document';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                var
                    PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
                begin
                    PhysInventoryMgt_LC.CheckInventoryRecordingHeader(Rec);
                    CurrPage.Update(false);
                end;
            }
        }

        addlast("F&unctions")
        {
            action("BET FN Record Physical Inventory")
            {
                ApplicationArea = All;
                Caption = 'Record Phys. Inventory';
                Tooltip = 'Record Phys. Inventory';
                Image = PhysicalInventory;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                var
                    PhysInvRecordingScanform_LP: Page "BET FN Phys Invt Rcdg Barc";
                begin
                    PhysInvRecordingScanform_LP.SetFormParameters('', '', false, Rec."Order No.", Rec."Recording No.", true, '', false);
                    PhysInvRecordingScanform_LP.Run();
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        UserSetup_LT: Record "User Setup";
        PhysInvtRecordHeaderFunc_LC: Codeunit "BET FN Phys Invt Rec Hdr Func";
    begin
        EnabledScanFactor_G := UserSetup_LT.Get(UserId()); //AND UserSetup_LT."Inv. Change Scan Qty. allowed";
        Factor_G := 1;

        // beterna CLI 01.08.19...
        PhysInvtRecordHeaderFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 01.08.19
    end;

    var
        Barcode_G: Code[20];
        Cancel_G: Boolean;
        Factor_G: Integer;
        [InDataSet]
        EnabledScanFactor_G: Boolean;
        LastScanItemNo_G: Code[20];
        LastScanItemDescription_G: Text[50];
        LastScanSize_G: Code[10];
        LastScanColour_G: Code[35];
        LastScanColourText_G: Text[50];
        LastEAN_G: Code[20];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
}

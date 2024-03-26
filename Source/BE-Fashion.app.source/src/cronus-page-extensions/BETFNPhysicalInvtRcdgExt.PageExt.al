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
            field("BET FN Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source Type.';
                Editable = false;
                QuickEntry = false;
                Visible = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source No.';
                Editable = false;
                QuickEntry = false;
            }
            field("BET FN Inventory Zone"; Rec."BET FN Inventory Zone")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Inventory Zone.';
                QuickEntry = false;
            }
            field("BET FN MDE Recording Completed"; Rec."BET FN MDE Recording Completed")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the MDE Recording is completed.';
                Editable = false;
                QuickEntry = false;
            }
            field("BET FN User Recorded"; Rec."BET FN User Recorded")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the User.';
                Editable = false;
                Importance = Additional;
                QuickEntry = false;
            }
            field("BET FN Is Cancel Recording"; Rec."BET FN Is Cancel Recording")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the Recording is used for Canceling.';
                Editable = false;
                QuickEntry = false;
            }
            field("BET FN Canceled By Rcdg No"; Rec."BET FN Canceled By Rcdg No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Recording No. that has cancelled the document.';
                Editable = false;
                QuickEntry = false;
            }
        }

        addafter(General)
        {
            group("BET FN Item Scan")
            {
                Caption = 'Item Scan';
                field("BET FN ScannField"; Barcode_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scanfield.';
                    Caption = 'Scanfield';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by field "BET ADD ScanField"';
                    ObsoleteTag = '23.5';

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
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    var
                        BarcodeScanCapLbl: Label 'Scan';
                    begin
                        CurrPage.BETFNScanField.Caption(BarcodeScanCapLbl);
                        CurrPage.BETFNScanField.Focus();
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        PhysInvtRecordHeaderFunc_LC: Codeunit "BET FN Phys Invt Rec Hdr Func";
                        Barcode_L: Code[20];
                    begin
                        if Value = '' then
                            exit;

                        Clear(LastScanItemNo_G);
                        Clear(LastScanItemDescription_G);
                        Clear(LastScanSize_G);
                        Clear(LastScanColour_G);
                        Clear(LastScanColourText_G);
                        Clear(LastEAN_G);

                        //EAN_LT.Get(Barcode_G);  //beterna DAN 07.11.17

                        Rec.Modify(true);

                        Barcode_L := CopyStr(Value, 1, 20);// Fashion beterna SFI 06.07.18
                        BarcodeScanMgt_LC.InsertEANFromBarcodeToINVRecording(Barcode_L, Rec, Cancel_G, '', Factor_G);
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
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the item should be canceled.';
                    Caption = 'Cancel';
                    QuickEntry = false;
                }
                field("BET FN Factor"; Factor_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Factor.';
                    Caption = 'Scan Factor';
                    Enabled = EnabledScanFactor_G;
                    QuickEntry = false;
                }
                group("BET FN Information")
                {
                    Caption = 'Information';
                    field("BET FN LastScanItemNo"; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field("BET FN LastScanItemDescription"; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item Description.';
                        Caption = 'Item Description';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field("BET FN LastScanColour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Colour.';
                        Caption = 'Colour';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field("BET FN LastScanSize"; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Size.';
                        Caption = 'Size';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field("BET FN LastEAN"; LastEAN_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Barcode.';
                        Caption = 'Barcode';
                        Editable = false;
                        QuickEntry = false;
                    }
                    field("BET FN QtyScannedLastSKU"; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Quantity.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        QuickEntry = false;
                    }
                    field("BET FN QtyTotalScanned"; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the total scanned Quantity.';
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
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = Lines;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = Lines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("BET FN Colour");
            }
            part("BET FN Item Replenishment FactBox"; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = Lines;
                SubPageLink = "No." = field("Item No.");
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
                Caption = 'Import Recording Lines (Fashion)';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Import a list of counted inventory items from a file.';

                trigger OnAction()
                var
                    // PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
                    PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
                    // ImportPhysInvtRecording: XMLport "Import Phys. Invt. Recording";
                    PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
                begin
                    Rec.TestField("Order No.");
                    PhysInventoryOrderHeader_LT.Get(Rec."Order No.");
                    PhysInventoryMgt_LC.ImportPhysInventoryFile('', false, false, false, false, PhysInventoryOrderHeader_LT, Rec);
                    exit;

                    // PhysInvtRecordHeader.Copy(Rec);

                    // ImportPhysInvtRecording.Set(PhysInvtRecordHeader);
                    // ImportPhysInvtRecording.Run();
                    // Clear(ImportPhysInvtRecording);
                end;
            }
            action("BET FN Check Document")
            {
                ApplicationArea = All;
                Caption = 'Check Document';
                ToolTip = 'Check Document';
                Image = CheckList;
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
                ToolTip = 'Record Phys. Inventory';
                Image = PhysicalInventory;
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
        addfirst(Category_Process)
        {
            actionref("BET FN Check Document_Promoted"; "BET FN Check Document")
            {
            }
            actionref("BET FN Record Physical Inventory_Promoted"; "BET FN Record Physical Inventory")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN I&mport Recording Lines_FN_Promoted"; "BET FN I&mport Recording Lines_FN")
            {
            }
        }
    }

    trigger OnOpenPage()
    var
        UserSetup_LT: Record "User Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        PhysInvtRecordHeaderFunc_LC: Codeunit "BET FN Phys Invt Rec Hdr Func";
    begin
        EnabledScanFactor_G := UserSetup_LT.Get(UserId()); //AND UserSetup_LT."Inv. Change Scan Qty. allowed";
        Factor_G := 1;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;

        // beterna CLI 01.08.19...
        PhysInvtRecordHeaderFunc_LC.ErrorIfUserIsNotWhseEmployee_FN();
        // ...beterna CLI 01.08.19
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Cancel_G: Boolean;
        EnabledScanFactor_G: Boolean;
        UseAssignedColours: Boolean;
        LastScanSize_G: Code[10];
        Barcode_G: Code[20];
        LastEAN_G: Code[20];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        Factor_G: Integer;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[50];
}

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
                Editable = false;
                QuickEntry = false;
                Visible = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Editable = false;
                QuickEntry = false;
            }
            field("BET FN Inventory Zone"; Rec."BET FN Inventory Zone")
            {
                ApplicationArea = All;
                QuickEntry = false;
            }
            field("BET FN MDE Recording Completed"; Rec."BET FN MDE Recording Completed")
            {
                ApplicationArea = All;
                Editable = false;
                QuickEntry = false;
            }
            field("BET FN User Recorded"; Rec."BET FN User Recorded")
            {
                ApplicationArea = All;
                Editable = false;
                QuickEntry = false;
            }
            field("BET FN User Recorded At"; Rec."SystemCreatedAt")
            {
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
                QuickEntry = false;
                ToolTip = 'Specifies the date and time when the record was created.';
            }
            field("BET FN Is Cancel Recording"; Rec."BET FN Is Cancel Recording")
            {
                ApplicationArea = All;
                Editable = false;
                QuickEntry = false;
            }
            field("BET FN Canceled By Rcdg No"; Rec."BET FN Canceled By Rcdg No")
            {
                ApplicationArea = All;
                Editable = false;
                QuickEntry = false;
            }
        }

        addafter(General)
        {
            group("BET FN Item Scan")
            {
                Caption = 'Item Scan';
                usercontrol(BETFNSoundHandler; "BET ADD SoundHandler")
                {
                    ApplicationArea = All;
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
                    begin
                        ValidateScanField(Value);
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
                ToolTip = 'Import a list of counted inventory items from a file. You will need following values: Location Code, GTIN, Quantity, Date, Time, Responsible Employee, Shelf Bin Code';

                trigger OnAction()
                var
                    // PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
                    PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
                    // ImportPhysInvtRecording: XMLport "Import Phys. Invt. Recording";
                    PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
                begin
                    Rec.TestField("Order No.");
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
                    PhysInventoryOrderHeader_LT.Get(Rec."Order No.");
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension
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
    begin
#pragma warning disable LC0068 // TODO: - refactor Code in PageExtension
        EnabledScanFactor_G := UserSetup_LT.Get(UserId()); //AND UserSetup_LT."Inv. Change Scan Qty. allowed";
#pragma warning restore LC0068 // TODO: - refactor Code in PageExtension
        Factor_G := 1;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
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

    /// <summary>
    /// Validates the ScanField controladdin.
    /// </summary>
    /// <param name="Value">The new value of the ScanField.</param>
    local procedure ValidateScanField(Value: Text)
    var
        BETFNInsertPhysInvtRecLineRunner: Codeunit "BET FN Insert PhysInvt Runner";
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

        Barcode_L := CopyStr(Value, 1, 20);
        Barcode_G := Barcode_L;

        BETFNInsertPhysInvtRecLineRunner.SetParameters(Barcode_L, Rec, Cancel_G, '', Factor_G);
        if not BETFNInsertPhysInvtRecLineRunner.Run() then
            PlaySound(Enum::"BET ADD AudioType"::ErrorScan, GetLastErrorText())
        else
            PlaySound(Enum::"BET ADD AudioType"::Success, '');

        PhysInvtRecordHeaderFunc_LC.GetLastScannInformation_FN(Rec, Barcode_G,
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
        CurrPage.BETFNScanField.Focus();
    end;

    /// <summary>
    /// Play sound and show user message on Physical Inventory Recording Page
    /// </summary>
    /// <param name="BETADDAudioType">Audio Type</param>
    /// <param name="Message">Message Text</param>
    local procedure PlaySound(BETADDAudioType: Enum "BET ADD AudioType"; Message: Text)
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETFNSoundHandler.Play(BETADDAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message <> '' then
            BETFNMDEGeneralMgt.ShowErrorText(Message);
    end;
}

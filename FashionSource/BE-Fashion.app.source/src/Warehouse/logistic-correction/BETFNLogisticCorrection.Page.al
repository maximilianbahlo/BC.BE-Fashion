/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407658 "BET FN Logistic Correction"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Logistic Correction';
    PageType = Card;
    SourceTable = "BET FN Logistic Correction Hdr";
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                Editable = IsEditable;
                field("No."; Rec."No.")
                {
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    Importance = Promoted;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Importance = Promoted;
                }
                field("Document Date"; Rec."Document Date")
                {
                    Importance = Additional;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Importance = Promoted;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    Importance = Promoted;
                }
                field("Reason Code"; Rec."Reason Code")
                {
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Importance = Additional;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Importance = Additional;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Qty. Positive Adjustment"; Rec."Qty. Positive Adjustment")
                {
                    Importance = Additional;
                    Editable = false;
                }
                field("Qty. Negative Adjustment"; Rec."Qty. Negative Adjustment")
                {
                    Importance = Additional;
                    Editable = false;
                }
            }
            part(Lines; "BET FN Logistic Cor Subp")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
                Editable = IsEditable;
            }
            group(Item)
            {
                Caption = 'Item';
                Editable = IsEditable;
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {

                    trigger OnReady()
                    begin
                        CurrPage.BETFNScanField.Caption('Scannen');
                        CurrPage.BETFNScanField.Create();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        LogisticCorrectionMgt_LC: Codeunit "BET FN Logistic Correction Mgt";
                        Barcode_L: Code[20];
                    begin
                        Clear(LastScanItemNo_G);
                        Clear(LastScanItemDescription_G);
                        Clear(LastScanSize_G);
                        Clear(LastScanColour_G);
                        Clear(LastScanColourText_G);
                        Clear(LastEAN_G);

                        if Value = '' then
                            exit;

                        Rec.Modify(true);
                        Barcode_L := CopyStr(Value, 1, 20);

                        Clear(LogisticCorrectionMgt_LC);
                        LogisticCorrectionMgt_LC.InsertEANFromBarcodeToLogisticCorrDocumentline(Barcode_L, Cancel_G, Rec);
                        Barcode_L := CopyStr(Value, 1, 20);
                        LogisticCorrectionMgt_LC.GetLastScanInfo(
                            Rec,
                            Barcode_L,
                            LastScanItemNo_G,
#pragma warning disable AA0139
                            LastScanItemDescription_G,
#pragma warning restore AA0139
                            LastScanSize_G,
                            LastScanColour_G,
                            LastScanColourText_G,
                            LastEAN_G,
                            QtyScannedLastSKU_G,
                            QtyTotalScanned_G
                        );
                        Cancel_G := false;
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
                field(Cancel; Cancel_G)
                {
                    ToolTip = 'Specifies if the item should be canceled.';
                    Caption = 'Cancel';
                }
                group(Information)
                {
                    Caption = 'Information';
                    field("Last Scan Item No."; LastScanItemNo_G)
                    {
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("Last Scan Item Description"; LastScanItemDescription_G)
                    {
                        ToolTip = 'Specifies the Item Description.';
                        Caption = 'Item Description';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Last Scan Colour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ToolTip = 'Specifies the Colour.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("Last Scan Size"; LastScanSize_G)
                    {
                        ToolTip = 'Specifies the Size.';
                        Caption = 'Size Code';
                        Editable = false;
                    }
                    field("Last EAN"; LastEAN_G)
                    {
                        ToolTip = 'Specifies the EAN.';
                        Caption = 'EAN';
                        Editable = false;
                    }
                    field("Qty. Scanned Last SKU"; QtyScannedLastSKU_G)
                    {
                        ToolTip = 'Specifies the quantity of the scanned SKU.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Qty. Total Scanned"; QtyTotalScanned_G)
                    {
                        ToolTip = 'Specifies the total scanned quantity.';
                        BlankZero = true;
                        Caption = 'Total Qty. scanned';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                        Importance = Additional;
                    }
                }
            }

            group(Informationen)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#37900 - Pending removal -  Group is removed (Refactoring)';
                ObsoleteTag = '26.2';
            }
            group(Values)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#37900 - Pending removal -  Group is removed (Refactoring)';
                ObsoleteTag = '26.2';
            }
        }
        area(FactBoxes)
        {
            part(Control63016; "BET FN Item Picture Part")
            {
                Provider = Lines;
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Provider = Lines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field(Colour);
            }
            systempart(Control63015; Links)
            {
                Visible = false;
            }
            systempart(Control63014; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Dimensions)
            {
                AccessByPermission = tabledata Dimension = R;
                Caption = 'Dimensions';
                ToolTip = 'Dimensions';
                Image = Dimensions;
                ShortcutKey = 'Shift+Ctrl+D';

                trigger OnAction()
                begin
                    Rec.ShowDocDim();
                    CurrPage.SaveRecord();
                end;
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("Get completly Inventory")
                {
                    Caption = 'Get completly Inventory';
                    ToolTip = 'Get completly Inventory';
                    Image = GetEntries;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37900 - Pending removal -  Action is replaced by Get Inventory (Refactoring)';
                    ObsoleteTag = '26.2';

                    trigger OnAction()
                    var
                        LogisticCorrectionMgt_LC: Codeunit "BET FN Logistic Correction Mgt";

                    begin
                        Clear(LogisticCorrectionMgt_LC);
#pragma warning disable AL0432 //Req #37900
                        LogisticCorrectionMgt_LC.GetCompletlyInventory(Rec, true);
#pragma warning restore AL0432 //Req #37900
                    end;
                }

                action("Get Inventory")
                {
                    Caption = 'Get Inventory';
                    ToolTip = 'Calculates the inventory of the selected items.';
                    Image = GetEntries;

                    trigger OnAction()
                    var
                        Item: Record Item;
                        BETFNLogisticCorrection: Report "BET FN Logistic Correction";
                    begin
                        Item.Reset();
                        Item.SetFilter("Location Filter", Rec."Location Code");
                        Clear(BETFNLogisticCorrection);
                        BETFNLogisticCorrection.SetBETFNLogisticCorrectionHdr(Rec);
                        BETFNLogisticCorrection.SetTableView(Item);
                        BETFNLogisticCorrection.RunModal();
                    end;
                }

            }
            group(Release)
            {
                Caption = 'Release';
                action(Reopen)
                {
                    Caption = 'Reopen';
                    Image = ReOpen;
                    ToolTip = 'Reopen';
                    Enabled = Rec.Status = Rec.Status::Released;

                    trigger OnAction()
                    var
                        PostLogisticCorrection_LC: Codeunit "BET FN Posting Logistic Cor";
                    begin
                        PostLogisticCorrection_LC.SetStatus(Rec, Rec.Status::Open);
                    end;
                }
                action(Release2)
                {
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    ToolTip = 'Release';
                    Enabled = Rec.Status = Rec.Status::Open;

                    trigger OnAction()
                    var
                        PostLogisticCorrection_LC: Codeunit "BET FN Posting Logistic Cor";
                    begin
                        PostLogisticCorrection_LC.SetStatus(Rec, Rec.Status::Released);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'Posting';
                Image = Post;
                action(Post)
                {
                    Caption = 'Post';
                    ToolTip = 'Post';
                    Image = Post;
                    ShortcutKey = 'F9';

                    trigger OnAction()
                    var
                        PostLogisticCorrection_LC: Codeunit "BET FN Posting Logistic Cor";
                    begin
                        Clear(PostLogisticCorrection_LC);
                        PostLogisticCorrection_LC.PostCorrectionDoc(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
#pragma warning disable AL0432 //Req #37900
                actionref("Get completly Inventory_Promoted"; "Get completly Inventory")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37900 - Pending removal -  Action is replaced by Get Inventory (Refactoring)';
                    ObsoleteTag = '26.2';
                }
#pragma warning restore AL0432 //Req #37900
                actionref("Get Inventory_Promoted"; "Get Inventory")
                {
                }
                actionref(Reopen_Promoted; Reopen)
                {
                }
                actionref(Release2_Promoted; Release2)
                {
                }
                actionref(Post_Promoted; Post)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    trigger OnAfterGetRecord()
    begin
        IsEditable := Rec.Status = Rec.Status::Open;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Cancel_G: Boolean;
        UseAssignedColours: Boolean;
        LastScanSize_G: Code[10];
        LastEAN_G: Code[20];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[100];
        IsEditable: Boolean;
}


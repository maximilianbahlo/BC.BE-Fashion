/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
page 5407658 "BET FN Logistic Correction"
{
    // BEDAV FD 29.04.16  LastScanColour_G Code10 -> Code35

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Logistic Correction';
    PageType = Card;
    SourceTable = "BET FN Logistic Correction Hdr";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Importance = Promoted;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                    Importance = Additional;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Importance = Promoted;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                    Importance = Promoted;
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reason Code.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 1 Code.';
                    Importance = Additional;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 2 Code.';
                    Importance = Additional;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the General Business Posting Group.';
                    Editable = false;
                    Importance = Additional;
                }
            }
            part(Lines; "BET FN Logistic Cor Subp")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Item)
            {
                Caption = 'Item';
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    ApplicationArea = All;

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
                        Barcode_L := Value;

                        Clear(LogisticCorrectionMgt_LC);
                        LogisticCorrectionMgt_LC.InsertEANFromBarcodeToLogisticCorrDocumentline(Barcode_L, Cancel_G, Rec);
                        Barcode_L := Value;
                        LogisticCorrectionMgt_LC.GetLastScanInfo(Rec, Barcode_L,
                                                                        LastScanItemNo_G,
                                                                        LastScanItemDescription_G,
                                                                        LastScanSize_G,
                                                                        LastScanColour_G,
                                                                        LastScanColourText_G,
                                                                        LastEAN_G,
                                                                        QtyScannedLastSKU_G,
                                                                        QtyTotalScanned_G);
                        Cancel_G := false;
                        CurrPage.BETFNScanField.Focus();
                    end;
                }
                field(Cancel; Cancel_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the item should be canceled.';
                    Caption = 'Cancel';
                }
                group(Information)
                {
                    Caption = 'Information';
                    field("Last Scan Item No."; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("Last Scan Item Description"; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Description.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("Last Scan Colour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("Last Scan Size"; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size.';
                        Caption = 'Size Code';
                        Editable = false;
                    }
                    field("Last EAN"; LastEAN_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the EAN.';
                        Caption = 'EAN';
                        Editable = false;
                    }
                    field("Qty. Scanned Last SKU"; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of the scanned SKU.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("Qty. Total Scanned"; QtyTotalScanned_G)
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
            group(Informationen)
            {
                Editable = false;
                group(Values)
                {
                    Caption = 'Values';
                    field("Qty. Positive Adjustment"; Rec."Qty. Positive Adjustment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the positive adjustment quantity.';
                        Importance = Promoted;
                    }
                    field("Qty. Negative Adjustment"; Rec."Qty. Negative Adjustment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the negative adjustment quantity .';
                        Importance = Promoted;
                    }
                }
                group(Created)
                {
                    Caption = 'Created';
                    field("Created by User"; Rec."Created by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creating User.';
                        Editable = false;
                    }
                    field("Creation Date"; Rec."Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Date.';
                        Editable = false;
                    }
                    field("Creation Time"; Rec."Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                        Editable = false;
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control63016; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = Lines;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = Lines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field("Colour");
            }
            systempart(Control63015; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control63014; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Dimensions)
            {
                ApplicationArea = All;
                AccessByPermission = TableData Dimension = R;
                Caption = 'Dimensions';
                Tooltip = 'Dimensions';
                Image = Dimensions;
                ShortCutKey = 'Shift+Ctrl+D';

                trigger OnAction()
                begin
                    Rec.ShowDocDim();
                    CurrPage.SaveRecord();
                end;
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("Get completly Inventory")
                {
                    ApplicationArea = All;
                    Caption = 'Get completly Inventory';
                    Tooltip = 'Get completly Inventory';
                    Image = GetEntries;

                    trigger OnAction()
                    var
                        LogisticCorrectionMgt_LC: Codeunit "BET FN Logistic Correction Mgt";
                    begin
                        Clear(LogisticCorrectionMgt_LC);
                        LogisticCorrectionMgt_LC.GetCompletlyInventory(Rec, true);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'Posting';
                Image = Post;
                action(Post)
                {
                    ApplicationArea = All;
                    Caption = 'Post';
                    Tooltip = 'Post';
                    Image = Post;
                    ShortCutKey = 'F9';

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

                actionref("Get completly Inventory_Promoted"; "Get completly Inventory")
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

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Cancel_G: Boolean;
        LastScanItemNo_G: Code[20];
        LastScanItemDescription_G: Text[50];
        LastScanSize_G: Code[10];
        LastScanColour_G: Code[35];
        LastScanColourText_G: Text[50];
        LastEAN_G: Code[20];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        UseAssignedColours: Boolean;

}


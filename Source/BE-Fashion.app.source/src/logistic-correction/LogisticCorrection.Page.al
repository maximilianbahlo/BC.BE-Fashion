page 5407658 "Logistic Correction"
{
    // BEDAV FD 29.04.16  LastScanColour_G Code10 -> Code35

    Caption = 'Logistic Correction';
    PageType = Card;
    SourceTable = "Logistic Correction Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                    Importance = Promoted;
                }
                field("Location Code"; "Location Code")
                {
                    Importance = Promoted;
                }
                field("Document Date"; "Document Date")
                {
                    Importance = Additional;
                }
                field("Posting Date"; "Posting Date")
                {
                    Importance = Promoted;
                }
                field("Entry Type"; "Entry Type")
                {
                    Importance = Promoted;
                }
                field("Reason Code"; "Reason Code")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Importance = Additional;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Importance = Additional;
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Editable = false;
                    Importance = Additional;
                }
            }
            part(Lines; "Logistic Correction Subpage")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Item)
            {
                Caption = 'Item';
                field(ScanField; Barcode_G)
                {
                    Caption = 'Scannen';

                    trigger OnValidate()
                    begin
                        CallEANScan();
                    end;
                }
                field(Cancel; Cancel_G)
                {
                    Caption = 'Cancel';
                }
                usercontrol(PingPong; "Microsoft.Dynamics.Nav.Client.PingPong")
                {

                    trigger AddInReady()
                    begin
                    end;

                    trigger Pong()
                    begin
                    end;
                }
                group(Information)
                {
                    Caption = 'Information';
                    field("Last Scan Item No."; LastScanItemNo_G)
                    {
                        Caption = 'Itemno.';
                        Editable = false;
                    }
                    field("Last Scan Item Description"; LastScanItemDescription_G)
                    {
                        Caption = 'Itemdescription';
                        Editable = false;
                    }
                    field("Last Scan Colour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("Last Scan Size"; LastScanSize_G)
                    {
                        Caption = 'Size';
                        Editable = false;
                    }
                    field("Last EAN"; LastEAN_G)
                    {
                        Caption = 'EAN';
                        Editable = false;
                    }
                    field("Qty. Scanned Last SKU"; QtyScannedLastSKU_G)
                    {
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("Qty. Total Scanned"; QtyTotalScanned_G)
                    {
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
                    field("Qty. Positive Adjustment"; "Qty. Positive Adjustment")
                    {
                        Importance = Promoted;
                    }
                    field("Qty. Negative Adjustment"; "Qty. Negative Adjustment")
                    {
                        Importance = Promoted;
                    }
                }
                group(Created)
                {
                    Caption = 'Created';
                    field("Created by User"; "Created by User")
                    {
                        Editable = false;
                    }
                    field("Creation Date"; "Creation Date")
                    {
                        Editable = false;
                    }
                    field("Creation Time"; "Creation Time")
                    {
                        Editable = false;
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control63016; "Item Picture Part")
            {
                Provider = Lines;
                SubPageLink = "No." = FIELD("Item No.");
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
        area(navigation)
        {
            action(Dimensions)
            {
                AccessByPermission = TableData Dimension = R;
                Caption = 'Dimensions';
                Image = Dimensions;
                ShortCutKey = 'Shift+Ctrl+D';

                trigger OnAction()
                begin
                    ShowDocDim();
                    CurrPage.SaveRecord();
                end;
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Get completly Inventory")
                {
                    Caption = 'Get completly Inventory';
                    Image = GetEntries;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        LogisticCorrectionMgt_LC: Codeunit "Logistic Correction Mgt.";
                    begin
                        Clear(LogisticCorrectionMgt_LC);
                        LogisticCorrectionMgt_LC.GetCompletlyInventory(Rec, true);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'P&osting';
                Image = Post;
                action(Post)
                {
                    Caption = 'Post';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'F9';

                    trigger OnAction()
                    var
                        PostLogisticCorrection_LC: Codeunit "Post Logistic Correction";
                    begin
                        Clear(PostLogisticCorrection_LC);
                        PostLogisticCorrection_LC.PostCorrectionDoc(Rec);
                    end;
                }
            }
        }
    }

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

    local procedure CallEANScan()
    var
        LogisticCorrectionMgt_LC: Codeunit "Logistic Correction Mgt.";
        Barcode_L: Code[20];
    begin
        Clear(LastScanItemNo_G);
        Clear(LastScanItemDescription_G);
        Clear(LastScanSize_G);
        Clear(LastScanColour_G);
        Clear(LastScanColourText_G);
        Clear(LastEAN_G);

        if Barcode_G = '' then
            exit;

        Modify(true);
        Barcode_L := Barcode_G;

        Clear(LogisticCorrectionMgt_LC);
        LogisticCorrectionMgt_LC.InsertEANFromBarcodeToLogisticCorrDocumentline(Barcode_G, Cancel_G, Rec);
        LogisticCorrectionMgt_LC.GetLastScanInformation(Rec, Barcode_L,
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
        CurrPage.PingPong.Ping(0);
    end;
}


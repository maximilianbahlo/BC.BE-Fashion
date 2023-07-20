/// <summary>
/// [store-manager]
/// </summary>
page 5407572 "BET FN Mob Return Order Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Purchase Header";
    ObsoleteState = Pending;
    ObsoleteTag = '22.1';
    ObsoleteReason = '#26273 Pending removal - page will be replaced by Scan Check Page.';

    layout
    {
        area(Content)
        {
            group(Scan)
            {
                usercontrol(BETFNScanField; "BET ADD ScanField")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    begin
                        InitializeScanField();
                    end;

                    trigger OnValidate(Value: Text)
                    var
                        BETFNReturnOrderScanMgt: Codeunit "BET FN Return Order Scan Mgt";
                    begin
                        if DeactivateScan then
                            PlaySound(Enum::"BET ADD AudioType"::Error, '')

                        else begin
                            DeactivateScan := true;
                            ClearLastError();

                            BETFNReturnOrderScanMgt.SetParameters(Value, Rec, Cancel);

                            if BETFNReturnOrderScanMgt.Run() then
                                PlaySound(Enum::"BET ADD AudioType"::Success, '')
                            else
                                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, GetLastErrorText());
                        end;

                        DeactivateScan := false;
                        Cancel := false;

                        CurrPage.Update(false);

                        CurrPage.BETFNScanField.Focus();
                        ClearPutBox();
                    end;
                }

                field(Cancel; Cancel)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel';
                    trigger OnValidate()
                    begin
                        CurrPage.BETFNScanField.Focus();
                    end;
                }

                usercontrol(PrintShippingLabel; "BET ADD Button")
                {
                    ApplicationArea = All;
                    Visible = AllowPrintShippingLabel;

                    trigger OnReady()
                    var
                        PrintShippingLabelButtonTextLbl: Label 'Print Shipping Label';
                    begin
                        CurrPage.PrintShippingLabel.Text(PrintShippingLabelButtonTextLbl);
                        CurrPage.PrintShippingLabel.Color(Enum::"BET ADD Controladdin Color"::Green);
                        CurrPage.PrintShippingLabel.Width('100%');
                    end;

                    trigger OnValidate()
                    var
                        BETSALShipLabelPrintMgt: Codeunit "BET SAL Ship. Label Print Mgt.";
                        RecordVariant: Variant;
                    begin
                        if DeactivateScan then
                            exit;

                        RecordVariant := Rec;
                        BETSALShipLabelPrintMgt.PrintShippingLabelFromSourceTable(RecordVariant, true);
                        Rec := RecordVariant;
                    end;
                }

                usercontrol(PostAndPrint; "BET ADD Button")
                {
                    ApplicationArea = All;

                    trigger OnReady()
                    var
                        PostAndPrintButtonTextLbl: Label 'Post And Print';
                    begin
                        CurrPage.PostAndPrint.Text(PostAndPrintButtonTextLbl);
                        CurrPage.PostAndPrint.Color(Enum::"BET ADD Controladdin Color"::Blue);
                        CurrPage.PostAndPrint.Width('100%');
                    end;

                    trigger OnValidate()
                    begin
                        if DeactivateScan then
                            exit;

                        Codeunit.Run(Codeunit::"Purch.-Post + Print", Rec);
                        CurrPage.Close();
                    end;
                }

                usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
                {
                    ApplicationArea = All;
                }
            }
            group(Information)
            {
                Editable = false;

                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies a code for the location where you want the items to be placed when they are received.';
                }
                field("BET FN Total Outstd Qty Items"; Rec."BET FN Total Outstd Qty Items")
                {
                    ToolTip = 'Specifies the Total Outstanding Quantity of Items.';
                }
                field("BET FN Total Quantity Items"; Rec."BET FN Total Quantity Items")
                {
                    ToolTip = 'Specifies the total quantity of items in the purchase order.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the sum of amounts on all the lines in the document. This will include invoice discounts.';
                    Visible = false;
                }
                field("BET FN Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code.';
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    ToolTip = 'Specifies the reason code, a supplementary source code that enables you to trace the document.';
                }
                field("BET FN Source Type"; Rec."BET FN Source Type")
                {
                    ToolTip = 'Specifies the value of the Source Type field.';
                }
                field("BET FN Source No"; Rec."BET FN Source No")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("BET FN Source Subtype"; Rec."BET FN Source Subtype")
                {
                    ToolTip = 'Specifies the value of the Source Subtype field.';
                    Visible = false;
                }

            }
            part(Lines; "BET FN Mob Return Order Sub")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No."), "Document Type" = field("Document Type");
                Caption = 'Lines';
                UpdatePropagation = Both;
            }
        }
    }

    var
        AllowPrintShippingLabel: Boolean;
        DeactivateScan: Boolean;
        Cancel: Boolean;
        ReturnReason: Code[10];

    trigger OnOpenPage()
    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
    begin
        // BETFNMobStoremanagerSetup.Get();
        //AllowPrintShippingLabel := BETFNMobStoremanagerSetup."Allow Pr. Ship. Lbl Pb./Rest.";
    end;

    local procedure InitializeScanField()
    var
        ItemLbl: Label 'Scan field Item';
    begin
        CurrPage.BETFNScanField.Caption(ItemLbl);
        CurrPage.BETFNScanField.Focus();
        CurrPage.BETFNScanField.Create();
    end;


    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message: Text)
    var
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
    begin
        if BETFNMDEGeneralMgt.PlaySound() then begin
            CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
            Sleep(50); // Sound vollständig abspielen
        end;

        if Message <> '' then begin
            DeactivateScan := true;
            DeactivateScan := not BETFNMDEGeneralMgt.ShowErrorText(Message);
        end;
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
    end;


}
/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5407543 "BET FN Mob Transf Order Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Transfer Header";
    ObsoleteState = Pending;
    ObsoleteTag = '22.1';
    ObsoleteReason = 'Replaced by Scan Check';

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
                        BETFNTrOrderScanMgt: Codeunit "BET FN Tr. Order Scan Mgt.";
                        InvalidSourceDocumentNoErr: Label 'The source document no. %1 is invalid.';
                    begin
                        if DeactivateScan then
                            PlaySound(Enum::"BET ADD AudioType"::Error, '')
                        else begin
                            DeactivateScan := true;

                            Clear(BETFNTrOrderScanMgt);
                            ClearLastError();

                            BETFNTrOrderScanMgt.SetParameters(Value, Rec, Cancel);

                            if BETFNTrOrderScanMgt.Run() then
                                PlaySound(Enum::"BET ADD AudioType"::Success, '')
                            else
                                PlaySound(Enum::"BET ADD AudioType"::ErrorScan, GetLastErrorText());
                        end;

                        DeactivateScan := false;
                        Cancel := false;

                        CurrPage.Update(false);

                        CurrPage.BETFNScanField.Focus();
                        ClearPutBox();

                        //CurrPage.BETFNFocusHandler.Focus(UpperCase('betadd-scanfield'));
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

                        Codeunit.Run(Codeunit::"TransferOrder-Post + Print", Rec);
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

                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ToolTip = 'Specifies the code of the location that items are transferred from.';
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    ToolTip = 'Specifies the code of the location that the items are transferred to.';
                }
                field("BET FN Quantity"; Rec."BET FN Quantity")
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ToolTip = 'Specifies the code for the shipping agent who is transporting the items.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ToolTip = 'Specifies the code for the service, such as a one-day delivery, that is offered by the shipping agent.';
                }
                field("BET FN Creation Date"; Rec."BET FN Creation Date")
                {
                    ToolTip = 'Specifies the value of the Creation Date field.';
                }
                field("BET FN Creation Time"; Rec."BET FN Creation Time")
                {
                    ToolTip = 'Specifies the value of the Creation Time field.';
                }
                field("BET FN Creation From User"; Rec."BET FN Creation From User")
                {
                    ToolTip = 'Specifies the value of the Created From User field.';
                }
                field("BET FN Source Type"; Rec."BET FN Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("BET FN Source Subtype"; Rec."BET FN Source Subtype")
                {
                    ToolTip = 'Specifies the value of the Source Subtype field.';
                }
                field("BET FN Source No"; Rec."BET FN Source No")
                {
                    ToolTip = 'Specifies the Source No.';
                }
            }

            part(Lines; "BET FN Mob. Transf. Order Sub")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No.");
                Caption = 'Lines';
                UpdatePropagation = Both;
            }
        }
    }

    var
        AllowPrintShippingLabel: Boolean;
        DeactivateScan: Boolean;
        Cancel: Boolean;

    trigger OnOpenPage()
    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        TransferOrder: Page "Transfer Order";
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
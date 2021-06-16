/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407721 "BET FN MDE Bin Information"
{
    Caption = 'MDE Bin Information';
    Editable = false;
    SourceTable = Bin;
    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
            {
                ApplicationArea = All;
            }
            usercontrol(BETADDButton; "BET ADD Button")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    InitializeButton();
                end;

                trigger OnValidate()
                begin
                    ValidateButton();
                end;
            }
            usercontrol(BETADDScanField; "BET ADD ScanField")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    InitializeScanField();
                end;

                trigger OnValidate(Value: Text)
                begin
                    ValidateScanField(Value);
                end;
            }
            field("Bin_GT.Code"; Bin_GT.Code)
            {
                ApplicationArea = All;
                Caption = 'Bin';
                Style = Strong;
                StyleExpr = TRUE;
                ToolTip = 'Specifies the Bin.';
            }
            field(LocationCode; Bin_GT."Location Code")
            {
                ApplicationArea = All;
                Caption = 'Location Code';
                ToolTip = 'Specifies the Location from the bin.';
            }
            field(ZoneCode; Bin_GT."Zone Code")
            {
                ApplicationArea = All;
                Caption = 'Zone Code';
                ToolTip = 'Specifies the Zone from the Bin.';
            }
            field("Bin_GT.Empty"; Bin_GT.Empty)
            {
                ApplicationArea = All;
                Caption = 'Is Empty';
                ToolTip = 'Specifies whether the bin is empty.';
            }
            field(NoOfSKUs; Bin_GT."BET FN No Of Bin Contents")
            {
                ApplicationArea = All;
                Caption = 'No. of SKUs';
                ToolTip = 'Specifies no. of variants on this bin.';
            }
            field(LastPhysInvDate; Bin_GT."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
                Caption = 'Last Phys. Inv. Date';
                ToolTip = 'Specifies the last inventory date on this bin.';
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Bins';
                Image = Bins;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Specifies the Bins.';

                trigger OnAction()
                begin
                    Clear(MDEGeneralMgt_GC);
                    if not MDEGeneralMgt_GC.BinInformationShowSkusFromBin(Bin_GT."Location Code", Bin_GT.Code) then
                        MDEGeneralMgt_GC.ShowErrorText(GetLastErrorText);
                end;
            }
        }
    }

    var
        Employee_GT: Record Employee;
        Bin_GT: Record Bin;
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEInformationMgt_GC: Codeunit "BET FN MDE Information Mgt";
        DeactivateScan_G: Boolean;
        LocationCode_G: Code[10];
        ValueIsNotValidErr: Label '%1 %2 is not valid.', Comment = '%1, %2';
        BinContentLbl: Label 'Bin';


    /// <summary>
    /// Initializes the Button controladdin.
    /// </summary>
    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Create();
        CurrPage.BETADDButton.Text('Stellplatz');
        CurrPage.BETADDButton.Width('100%');
        CurrPage.BETADDButton.Color(Enum::"BET ADD Controladdin Color"::Blue);
        //   Format(NodeID_G::GuidingButtonID)
    end;

    /// <summary>
    /// Validates the Button controladdin.
    /// </summary>
    local procedure ValidateButton()
    begin
        MDEGeneralMgt_GC.LookUpBin(LocationCode_G, Bin_GT, '');
        ClearPutBox();
    end;

    /// <summary>
    /// Initializes the ScanField controladdin.
    /// </summary>
    local procedure InitializeScanField()
    begin
        CurrPage.BETADDScanField.Create();
        CurrPage.BETADDScanField.Title(MDEInformationMgt_GC.GetMDEScanTitle());
        //   'value:,title:' +  + ',icon:keyboard,theme:default,keypressevent:true,disabled:false,scanActive:true0');
        //   Format(NodeID_G::PutBoxID)
    end;

    /// <summary>
    /// Validates the ScanField controladdin.
    /// </summary>
    /// <param name="Value_P">The new value of the ScanField.</param>
    local procedure ValidateScanField(Value_P: Text)
    begin
        if (not DeactivateScan_G)/* and (EventName_P in ['change', 'keypress'])*/ then begin
            if Value_P <> '' then begin
                if not MDEGeneralMgt_GC.LookUpBin(LocationCode_G, Bin_GT, Value_P) then
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ValueIsNotValidErr, BinContentLbl, Value_P));
                Bin_GT.CalcFields("BET FN No Of Bin Contents");
            end;
        end else begin
            PlaySound(Enum::"BET ADD AudioType"::Error, '');
        end;
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETADDScanField.Text('');
    end;

    local procedure PlaySound(BETFNAudioType: Enum "BET ADD AudioType"; Message_P: Text)
    begin
        CurrPage.BETADDSoundHandler.Play(BETFNAudioType);
        Sleep(50); // Sound vollständig abspielen

        if Message_P <> '' then begin
            DeactivateScan_G := true;
            DeactivateScan_G := not MDEGeneralMgt_GC.ShowErrorText(Message_P);
        end;
    end;

    local procedure ActivateScan(Activate_P: Boolean)
    begin
        // if Activate_P then begin
        //     DeactivateScan_G := not Activate_P;
        //     CurrPage.Xpansion.UpdateElement(
        //       Format(NodeID_G::PutBoxID),
        //       'keypressevent',
        //       'false')
        // end else begin
        //     DeactivateScan_G := Activate_P;
        //     CurrPage.Xpansion.UpdateElement(
        //       Format(NodeID_G::PutBoxID),
        //       'keypressevent',
        //       'true');
        // end;
    end;
}


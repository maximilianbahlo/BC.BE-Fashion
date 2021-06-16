/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407725 "BET FN MDE Picking Carrg Info"
{
    Caption = 'MDE Bin Information';
    DeleteAllowed = false;
    Editable = false;
    ModifyAllowed = false;
    SourceTable = "BET FN Picking Carriage Header";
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
            field("No."; Rec."No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies then Document No for this Document.';
            }
            field(Description; Rec.Description)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the description for this Document.';
            }
            field(Type; Rec.Type)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Typ of Picking Carriage.';
            }
            field("Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the picking carriage belongs to the location.';
            }
            field("User-ID Picking"; Rec."User-ID Picking")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the User, who create this document.';
            }
            field(Status; Rec.Status)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Status of this Document. The Status is changing by the process.';
            }
            field("No. Of Container"; Rec."No. Of Container")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the no. of Container to a picking carriage.';
            }
            field("No. Of Container in Used"; Rec."No. Of Container in Used")
            {
                ApplicationArea = All;
                ColumnSpan = 3;
                Editable = false;
                RowSpan = 3;
                ToolTip = 'Specifies the no. of Container to a picking carriage which are in use.';
                Width = 100;
            }
            field("Warehouse Activity Header Type"; Rec."Warehouse Activity Header Type")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
            }
            field("Warehouse Activity Header No."; Rec."Warehouse Activity Header No.")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
            }
        }
    }

    actions
    {
        area(navigation)
        {
        }
    }

    trigger OnOpenPage()
    begin
        Clear(Rec);
    end;

    var
        PickingCarriageHeader_GT: Record "BET FN Picking Carriage Header";
        MDEGeneralMgt_GC: Codeunit "BET FN MDE General Mgt";
        MDEInformationMgt_GC: Codeunit "BET FN MDE Information Mgt";
        MDEMultiPickWhseMgt_GC: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        DeactivateScan_G: Boolean;
        LocationCode_G: Code[10];
        ValueIsNotValidErr: Label '%1 %2 is not valid.', Comment = '%1 %2';


    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Create();
        CurrPage.BETADDButton.Text('Kommissionierwagen');
        CurrPage.BETADDButton.Width('100%');
        // Format(NodeID_G::GuidingButtonID)
    end;

    local procedure ValidateButton()
    begin
        Clear(Rec);
        MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_GT, '', 6);
        InsertPickingCarriageToShow();
        ClearPutBox();
    end;

    local procedure InitializeScanField()
    begin
        CurrPage.BETADDScanField.Create();
        CurrPage.BETADDScanField.Title(MDEInformationMgt_GC.GetPickingCarriageCaption());
        // Format(NodeID_G::PutBoxID)icon:keyboard,theme:default,keypressevent:true,disabled:false,scanActive:true0');
    end;

    local procedure ValidateScanField(Value: Text)
    begin
        if (not DeactivateScan_G)/* and (EventName_P in ['change', 'keypress'])*/ then begin
            Clear(Rec);
            if Value <> '' then begin
                if not MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_GT, Value, 6) then begin
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ValueIsNotValidErr, MDEInformationMgt_GC.GetPickingCarriageCaption(), Value));
                end else begin
                    InsertPickingCarriageToShow();
                end;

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

    local procedure InsertPickingCarriageToShow()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        if PickingCarriageHeader_GT."No." <> '' then begin
            Rec.Init();
            Rec.TransferFields(PickingCarriageHeader_GT);
            Rec.Insert();
            Rec.Get(PickingCarriageHeader_GT."No.");
            CurrPage.Update();
        end;
    end;
}


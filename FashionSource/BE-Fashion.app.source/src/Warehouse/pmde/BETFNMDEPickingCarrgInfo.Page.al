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
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Picking Carriage Header" = r;

    layout
    {
        area(Content)
        {
            usercontrol(BETADDSoundHandler; "BET ADD SoundHandler")
            {
            }
            usercontrol(BETADDButton; "BET ADD Button")
            {

                trigger OnReady()
                begin
                    InitializeButton();
                end;

                trigger OnValidate()
                begin
                    ValidateButton();
                end;
            }
            usercontrol(BETFNScanField; "BET ADD ScanField")
            {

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
            }
            field(Description; Rec.Description)
            {
            }
            field(Type; Rec.Type)
            {
            }
            field("Location Code"; Rec."Location Code")
            {
            }
            field("User-ID Picking"; Rec."User-ID Picking")
            {
            }
            field(Status; Rec.Status)
            {
            }
            field("No. Of Container"; Rec."No. Of Container")
            {
            }
            field("No. Of Container in Used"; Rec."No. Of Container in Used")
            {
                ColumnSpan = 3;
                Editable = false;
                RowSpan = 3;
                Width = 100;
            }
            field("Warehouse Activity Header Type"; Rec."Warehouse Activity Header Type")
            {
                Editable = false;
            }
            field("Warehouse Activity Header No."; Rec."Warehouse Activity Header No.")
            {
                Editable = false;
            }
        }
    }

    actions
    {
        area(Navigation)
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
        ValueIsNotValidErr: Label '%1 %2 is not valid.', Comment = '%1 %2';


    local procedure InitializeButton()
    begin
        CurrPage.BETADDButton.Text('Kommissionierwagen');
        CurrPage.BETADDButton.Width('100%');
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
        CurrPage.BETFNScanField.Caption(MDEInformationMgt_GC.GetPickingCarriageCaption());
        CurrPage.BETFNScanField.Create();
        CurrPage.BETFNScanField.Focus();
    end;

    local procedure ValidateScanField(Value: Text)
    begin
        if (not DeactivateScan_G) then begin
            Clear(Rec);
            if Value <> '' then
                if not MDEMultiPickWhseMgt_GC.LookupPickingCarriage(PickingCarriageHeader_GT, Value, 6) then
                    PlaySound(Enum::"BET ADD AudioType"::ErrorScan, StrSubstNo(ValueIsNotValidErr, MDEInformationMgt_GC.GetPickingCarriageCaption(), Value))
                else
                    InsertPickingCarriageToShow();
        end else
            PlaySound(Enum::"BET ADD AudioType"::Error, '');
        ClearPutBox();
    end;

    local procedure ClearPutBox()
    begin
        CurrPage.BETFNScanField.Value('');
        CurrPage.BETFNScanField.Focus();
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

    local procedure InsertPickingCarriageToShow()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        if PickingCarriageHeader_GT."No." <> '' then begin
            Rec.Init();
            Rec.TransferFields(PickingCarriageHeader_GT);
            Rec.Insert();
            Rec.Get(PickingCarriageHeader_GT."No.");
            CurrPage.Update(false);
        end;
    end;
}


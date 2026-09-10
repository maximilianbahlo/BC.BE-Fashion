codeunit 5407781 "BET FN MDE FreeTake Pro Def" implements BETFNScanProcessDefinition
{
    Permissions = tabledata "Item" = r;
    Access = Public;

    var
        BETFNMDEFreeMovementMgt: Codeunit "BET FN MDE Free Movement Mgt";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        LocationTargetBinCaptionLbl: Label 'Location | Target Bin';
        LocationSourceBinCaptionLbl: Label 'Location | Source Bin';
        LastScanCaptionLbl: Label 'Last Scan (Bin | Quantity | GTIN)';
        LastItemCaptionLbl: Label 'Last Item';
        ProcessInitialized: Boolean;
        ScanFieldCaptionRequestedOnce: Boolean;

    procedure Process(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; ScanValue: Text; var ErrorText: Text): Boolean
    var
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if ScanValue = '' then begin
            if BETFNMDEGeneralMgt.LookupWarehouseEmployee(WarehouseEmployee, '') then begin
                TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
                BETFNMDEFreeMovementMgt.InitMDEProcessForFreeTake(TempBETFNMDEProcess);
            end;
            exit(true);
        end;
        exit(BETFNMDEFreeMovementMgt.HandleScanFieldValidateFreeTake(TempBETFNMDEProcess, ScanValue, ErrorText));
    end;

    procedure GetButtonCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        exit(BETFNMDEFreeMovementMgt.GetFreeTakeCaption());
    end;

    procedure IsButtonRelevant(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    begin
        exit(true);
    end;

    procedure GetScanFieldCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if not ScanFieldCaptionRequestedOnce then begin
            ScanFieldCaptionRequestedOnce := true;
            exit(BETFNMDEGeneralMgt.GetScanTargetBinLabel());
        end;
        exit(BETFNMDEFreeMovementMgt.GetPutBoxLabelFreeTake(TempBETFNMDEProcess));
    end;

    procedure IsFieldRelevant(FieldNo: Integer): Boolean
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        exit(FieldNo = TempBETFNMDEProcess.FieldNo(Quantity));
    end;

    procedure IsDisplayFieldRelevant(SlotNo: Integer): Boolean
    begin
        exit(SlotNo in [1, 2, 3, 4]);
    end;

    procedure GetDisplayFieldCaption(SlotNo: Integer): Text
    begin
        case SlotNo of
            1:
                exit(LocationTargetBinCaptionLbl);
            2:
                exit(LocationSourceBinCaptionLbl);
            3:
                exit(LastScanCaptionLbl);
            4:
                exit(LastItemCaptionLbl);
        end;
    end;

    procedure GetDisplayFieldValue(SlotNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if SlotNo = 1 then
            InitializeProcessOnce(TempBETFNMDEProcess);

        case SlotNo of
            1:
                exit(Format(TempBETFNMDEProcess."Location Code") + ' | ' + Format(TempBETFNMDEProcess."Transfer Bin Scanned Descr."));
            2:
                exit(Format(TempBETFNMDEProcess."Location Code") + ' | ' + Format(TempBETFNMDEProcess."Bin Scanned Descr."));
            3:
                exit(Format(TempBETFNMDEProcess."Last Scan Text"));
            4:
                exit(Format(TempBETFNMDEProcess."Last Item Description Scanned"));
        end;
    end;

    procedure IsActionRelevant(ActionNo: Integer): Boolean
    begin
        exit(ActionNo in [1, 2]);
    end;

    procedure ExecuteAction(ActionNo: Integer; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        case ActionNo of
            1:
                ShowBinContent(TempBETFNMDEProcess);
            2:
                ShowPicture(TempBETFNMDEProcess);
        end;
    end;

    local procedure ShowBinContent(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Last Item No. Scanned", TempBETFNMDEProcess."Last Item Variant Scanned") then
            BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText());
    end;

    local procedure ShowPicture(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        Item: Record Item;
        BETFNMDEPicturePreview: Page "BET FN MDE Picture Preview";
    begin
        if TempBETFNMDEProcess."Last Item No. Scanned" = '' then
            exit;
        Item.Get(TempBETFNMDEProcess."Last Item No. Scanned");
        BETFNMDEPicturePreview.SetItem(Item);
        BETFNMDEPicturePreview.RunModal();
    end;

    local procedure InitializeProcessOnce(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        if ProcessInitialized then
            exit;
        ProcessInitialized := true;

        TempBETFNMDEProcess."Location Code" := BETFNMDEGeneralMgt.GetUserLocation();
        BETFNMDEFreeMovementMgt.InitMDEProcessForFreeTake(TempBETFNMDEProcess);
    end;
}

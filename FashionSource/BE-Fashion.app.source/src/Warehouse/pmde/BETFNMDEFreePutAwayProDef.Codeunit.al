codeunit 5407780 "BET FN MDE FreePutAway Pro Def" implements BETFNScanProcessDefinition
{
    Permissions = tabledata "Item" = r;
    Access = Public;

    var
        BETFNMDEFreeMovementMgt: Codeunit "BET FN MDE Free Movement Mgt";
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        LocationTargetBinCaptionLbl: Label 'Location | Source Bin';
        BarcodeCaptionLbl: Label 'Barcode';
        ItemDescCaptionLbl: Label 'Item Desc.';
        BinProposalCaptionLbl: Label 'Bin Proposal';
        LastScanCaptionLbl: Label 'Last Scan (GTIN | Quantity | Bin)';
        LastItemCaptionLbl: Label 'Last Item';
        ProcessInitialized: Boolean;

    procedure Process(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; ScanValue: Text; var ErrorText: Text): Boolean
    var
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if ScanValue = '' then begin
            if BETFNMDEGeneralMgt.LookupWarehouseEmployee(WarehouseEmployee, '') then begin
                TempBETFNMDEProcess."Location Code" := WarehouseEmployee."Location Code";
                BETFNMDEFreeMovementMgt.InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
            end;
            exit(true);
        end;
        exit(BETFNMDEFreeMovementMgt.HandleScanFieldValidateFreePutAway(TempBETFNMDEProcess, ScanValue, ErrorText));
    end;

    procedure GetButtonCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        if TempBETFNMDEProcess."Location Code" = '' then
            exit(BETFNMDEFreeMovementMgt.GetChooseLocationCaption());
        exit(BETFNMDEFreeMovementMgt.GetFreePutAwayCaption());
    end;

    procedure IsButtonRelevant(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Boolean
    begin
        exit(true);
    end;

    procedure GetScanFieldCaption(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary): Text
    begin
        InitializeProcessOnce(TempBETFNMDEProcess);
        exit(BETFNMDEFreeMovementMgt.GetPutBoxLabelFreePutAway(TempBETFNMDEProcess));
    end;

    procedure IsFieldRelevant(FieldNo: Integer): Boolean
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        exit(FieldNo = TempBETFNMDEProcess.FieldNo(Quantity));
    end;

    procedure IsDisplayFieldRelevant(SlotNo: Integer): Boolean
    begin
        exit(SlotNo in [1, 2, 3, 4, 5, 6]);
    end;

    procedure GetDisplayFieldCaption(SlotNo: Integer): Text
    begin
        case SlotNo of
            1:
                exit(LocationTargetBinCaptionLbl);
            2:
                exit(BarcodeCaptionLbl);
            3:
                exit(ItemDescCaptionLbl);
            4:
                exit(BinProposalCaptionLbl);
            5:
                exit(LastScanCaptionLbl);
            6:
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
                exit(Format(TempBETFNMDEProcess.Barcode));
            3:
                exit(TempBETFNMDEProcess."Item Descr." + ' ' + TempBETFNMDEProcess."Colour Description" + ' ' + TempBETFNMDEProcess.Size);
            4:
                exit(Format(TempBETFNMDEProcess."First Bin Text"));
            5:
                exit(Format(TempBETFNMDEProcess."Last Scan Text"));
            6:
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
        if not BETFNMDEGeneralMgt.SKUInformationShowBinsFromItemVariant(TempBETFNMDEProcess."Item No.", TempBETFNMDEProcess."Variant Code") then
            BETFNMDEGeneralMgt.ShowErrorText(GetLastErrorText());
    end;

    local procedure ShowPicture(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        Item: Record Item;
        BETFNMDEPicturePreview: Page "BET FN MDE Picture Preview";
    begin
        if TempBETFNMDEProcess."Item No." = '' then
            exit;
        Item.Get(TempBETFNMDEProcess."Item No.");
        BETFNMDEPicturePreview.SetItem(Item);
        BETFNMDEPicturePreview.RunModal();
    end;

    local procedure InitializeProcessOnce(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        if ProcessInitialized then
            exit;
        ProcessInitialized := true;

        if TempBETFNMDEProcess."Location Code" = '' then
            BETFNMDEGeneralMgt.SetMDEProcessLocation(TempBETFNMDEProcess);
        if TempBETFNMDEProcess."Process Type" <> TempBETFNMDEProcess."Process Type"::"Free Put-away" then
            BETFNMDEFreeMovementMgt.InitMDEProcessForFreePutAway(TempBETFNMDEProcess);
    end;
}
